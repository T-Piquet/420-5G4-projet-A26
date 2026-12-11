+++
title = "Atelier pratique"
weight = 3
+++

> [!info] Ce qu'on va apprendre à faire
> - Créer un petit cluster Kubernetes sur notre ordi avec `kind` et `kubectl` (en utilisant Docker Desktop).
> - Lancer une appli avec **deux conteneurs** qui communiquent ensemble : un site web en Node.js (`catalogue-web`) et une base de données PostgreSQL (`catalogue-db`).
> - Utiliser des fichiers **YAML** pour tout configurer proprement avec les 4 blocs de base (`apiVersion`, `kind`, `metadata`, `spec`).
> - Voir en vrai comment Kubernetes répare un bug tout seul (*self-healing*), ajoute des copies du site (*scaling*), partage le trafic avec `kube-proxy`, et fait des mises à jour sans couper le site (*Rolling Updates* et *Rollback*).

## Mise en situation

Imaginons qu'on travaille dans l'équipe **e-commerce** (`equipe: ecommerce`) d'une boutique en ligne. Jusqu'à maintenant, notre site de catalogue (**`catalogue-web`**) et sa base de données PostgreSQL (**`catalogue-db`**) tournaient sur un seul serveur avec Docker Compose.

Le problème, c'est que les soldes arrivent bientôt. Il va y avoir beaucoup plus de monde sur le site, et on ne peut pas se permettre que ça plante ou que le site coupe pendant une mise à jour. Notre but ici est de passer ces deux conteneurs sur **Kubernetes** en local (avec **`kind`**) pour tester tout ce qu'on a vu dans les [notes de cours](../notes_de_cours) : la réparation automatique, l'ajout de réplicas, le partage de charge et les mises à jour sans coupure.

**Ce qu'il faut avant de commencer :** Docker Desktop installé et lancé.  
**Temps estimé :** environ 1 h 30.

---

## 0. Préparation

### 0.1 Installer `kubectl` et `kind`

Pour rappel, **`kubectl`** c'est l'outil qui envoie nos fichiers YAML au serveur principal (`kube-apiserver`), et **`kind`** (*Kubernetes in Docker*) nous permet de faire tourner un cluster directement dans Docker Desktop, sans avoir besoin de payer un serveur dans le cloud.

{{< tabs >}}
{{% tab title="Windows (PowerShell)" %}}
```powershell
winget install -e --id Kubernetes.kubectl
winget install -e --id Kubernetes.kind
```
*Note : sur Windows, ferme et rouvre PowerShell après l'installation pour que les commandes soient reconnues.*
{{% /tab %}}

{{% tab title="macOS (Homebrew)" %}}
```bash
brew install kubectl kind
```
{{% /tab %}}

{{% tab title="Linux" %}}
```bash
# kubectl
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
chmod +x kubectl && sudo mv kubectl /usr/local/bin/

# kind
curl -Lo ./kind https://kind.sigs.k8s.io/dl/v0.24.0/kind-linux-amd64
chmod +x ./kind && sudo mv ./kind /usr/local/bin/kind
```
{{% /tab %}}
{{< /tabs >}}

On vérifie que tout est bien installé :

```bash
kubectl version --client
kind version
```

### 0.2 Préparer le site `catalogue-web` (Conteneur 1)

Crée un dossier `atelier-k8s` avec un sous-dossier `app/` dedans, puis ajoute ces trois fichiers. Ce petit site en Node.js va simplement afficher le nom du Pod qui répond (`HOSTNAME`), un message qui vient d'un `ConfigMap`, et il va compter chaque visite dans la base de données PostgreSQL (Conteneur 2).

**`app/package.json`**
```json
{
  "name": "catalogue-web",
  "version": "1.0.0",
  "main": "server.js",
  "dependencies": {
    "express": "^4.18.2",
    "pg": "^8.11.3"
  }
}
```

**`app/server.js`**
```javascript
const express = require('express');
const os = require('os');
const { Pool } = require('pg');

const app = express();
const PORT = 3000;

// Pool de connexion configure via le ConfigMap Kubernetes
const pool = new Pool({
  host: process.env.DB_HOST || 'localhost',
  user: process.env.DB_USER || 'admin',
  password: process.env.DB_PASSWORD || 'secret',
  database: process.env.DB_NAME || 'cataloguedb',
  port: 5432,
});

app.get('/', async (req, res) => {
  const podName = os.hostname();
  const bannerMessage = process.env.APP_MESSAGE || 'Catalogue v1.0';

  try {
    await pool.query(
      'CREATE TABLE IF NOT EXISTS visits (id SERIAL PRIMARY KEY, pod VARCHAR(100), created_at TIMESTAMP DEFAULT NOW())'
    );
    await pool.query('INSERT INTO visits (pod) VALUES ($1)', [podName]);
    const result = await pool.query('SELECT COUNT(*) FROM visits');
    const totalVisits = result.rows[0].count;

    res.send(`
      <h1>Boutique E-Commerce - Catalogue</h1>
      <p><strong>Banniere :</strong> ${bannerMessage}</p>
      <p><strong>Pod (HOSTNAME) :</strong> ${podName}</p>
      <p><strong>Consultations enregistrees (PostgreSQL) :</strong> ${totalVisits}</p>
    `);
  } catch (err) {
    res.status(500).send(`
      <h1>Erreur de connexion a la base de donnees</h1>
      <p><strong>Pod :</strong> ${podName}</p>
      <p><strong>Details :</strong> ${err.message}</p>
    `);
  }
});

app.listen(PORT, () => {
  console.log(`Catalogue server listening on port ${PORT}`);
});
```

**`app/Dockerfile`**
```dockerfile
FROM node:20-alpine
WORKDIR /usr/src/app
COPY package.json ./
RUN npm install --omit=dev
COPY server.js ./
EXPOSE 3000
CMD ["node", "server.js"]
```

Depuis le dossier `atelier-k8s/`, on construit l'image Docker sur notre machine :

```bash
docker build -t catalogue-web:v1 ./app
```

---

## 1. Exercice 1 : Créer le cluster, la base de données et un premier Pod (15 min)

Ici, on va créer notre cluster local, lancer la base de données `catalogue-db`, et démarrer un premier Pod tout seul en ligne de commande (méthode **impérative**) pour voir comment Kubernetes gère tout ça en coulisses.

### Étapes

1. **Configurer et créer le cluster :**  
   Dans le dossier `atelier-k8s/`, crée le fichier `kind-config.yaml`. Ce petit fichier permet d'ouvrir le port `30080` entre le cluster `kind` et notre ordi pour qu'on puisse visiter notre site plus tard :

   **`kind-config.yaml`**
   ```yaml
   kind: Cluster
   apiVersion: kind.x-k8s.io/v1alpha4
   nodes:
     - role: control-plane
       extraPortMappings:
         - containerPort: 30080
           hostPort: 30080
           protocol: TCP
   ```

   On crée ensuite le cluster avec cette configuration :
   ```bash
   kind create cluster --name atelier-k8s --config kind-config.yaml
   ```

2. **Vérifier que le nœud fonctionne :**
   ```bash
   kubectl get nodes
   ```
   > [!info] Ce qui se passe en arrière-plan
   > Cette commande demande au **`kube-apiserver`** l'état du cluster (qui est sauvegardé dans **`etcd`**). Le statut doit afficher `Ready`.

3. **Envoyer notre image Docker dans `kind` :**  
   Comme le cluster `kind` est séparé de notre Docker normal, il ne voit pas encore notre image. On doit lui importer manuellement :
   ```bash
   kind load docker-image catalogue-web:v1 --name atelier-k8s
   ```

4. **Lancer la base de données PostgreSQL (Conteneur 2) :**  
   Dans le dossier `atelier-k8s/`, crée le fichier `postgres.yaml`. Il contient le `Deployment` (`catalogue-db`) et un `Service` interne de type `ClusterIP` (`catalogue-db-service`) pour que notre site web puisse trouver la base de données facilement grâce à son nom.

   **`postgres.yaml`**
   ```yaml
   apiVersion: apps/v1
   kind: Deployment
   metadata:
     name: catalogue-db
     labels:
       equipe: ecommerce
   spec:
     replicas: 1
     selector:
       matchLabels:
         app: catalogue-db
     template:
       metadata:
         labels:
           app: catalogue-db
       spec:
         containers:
           - name: postgres
             image: postgres:15-alpine
             ports:
               - containerPort: 5432
             env:
               - name: POSTGRES_USER
                 value: "admin"
               - name: POSTGRES_PASSWORD
                 value: "secret"
               - name: POSTGRES_DB
                 value: "cataloguedb"
   ---
   apiVersion: v1
   kind: Service
   metadata:
     name: catalogue-db-service
   spec:
     type: ClusterIP
     selector:
       app: catalogue-db
     ports:
       - port: 5432
         targetPort: 5432
   ```

   On envoie le fichier dans Kubernetes :
   ```bash
   kubectl apply -f postgres.yaml
   ```

5. **Lancer un premier Pod tout seul (en ligne de commande) :**
   ```bash
   kubectl run premier-pod --image=catalogue-web:v1 --image-pull-policy=Never --port=3000
   ```

6. **Regarder ce qui se passe dans le Pod :**
   ```bash
   kubectl get pods
   kubectl describe pod premier-pod
   kubectl logs premier-pod
   ```
   Si on regarde tout en bas dans **`Events`** avec la commande `describe`, on voit l'ordre exact : d'abord `default-scheduler` choisit où mettre le Pod, ensuite `kubelet` lance le conteneur avec `containerd`.

7. **Supprimer ce Pod de test** avant de passer à la suite :
   ```bash
   kubectl delete pod premier-pod
   ```

---

## 2. Exercice 2 : Déploiement en YAML, auto-réparation et scaling (25 min)

Le souci avec un Pod lancé tout seul, c'est que s'il plante, personne ne le relance. On va donc passer à la méthode **déclarative (avec des fichiers YAML)** en utilisant un `Deployment` (`catalogue-deployment`) et un `ConfigMap` pour la configuration.

### Étapes

1. **Créer `configmap.yaml`** pour mettre notre message de bannière `APP_MESSAGE` et les infos de connexion vers `catalogue-db-service` :

   **`configmap.yaml`**
   ```yaml
   apiVersion: v1
   kind: ConfigMap
   metadata:
     name: catalogue-config
   data:
     APP_MESSAGE: "Catalogue en ligne - Version 1.0"
     DB_HOST: "catalogue-db-service"
     DB_USER: "admin"
     DB_PASSWORD: "secret"
     DB_NAME: "cataloguedb"
   ```
   *(Petite parenthèse : dans un vrai projet en production, on mettrait le mot de passe `DB_PASSWORD` dans un objet `Secret` plutôt que dans un `ConfigMap`, mais ici on garde tout au même endroit pour simplifier.)*

2. **Créer `deployment.yaml`** avec les **4 champs de base obligatoires** (`apiVersion`, `kind`, `metadata`, `spec`). On demande 3 copies (réplicas) avec l'étiquette `app: catalogue-web` :

   **`deployment.yaml`**
   ```yaml
   apiVersion: apps/v1
   kind: Deployment
   metadata:
     name: catalogue-deployment
     labels:
       equipe: ecommerce
   spec:
     replicas: 3
     selector:
       matchLabels:
         app: catalogue-web
     template:
       metadata:
         labels:
           app: catalogue-web
       spec:
         containers:
           - name: serveur-http
             image: catalogue-web:v1
             imagePullPolicy: Never
             ports:
               - containerPort: 3000
             envFrom:
               - configMapRef:
                   name: catalogue-config
   ```

3. **Appliquer nos deux fichiers :**
   ```bash
   kubectl apply -f configmap.yaml
   kubectl apply -f deployment.yaml
   ```

4. **Vérifier ce que Kubernetes a créé (`Deployment` -> `ReplicaSet` -> `Pod`) :**
   ```bash
   kubectl get deployments
   kubectl get replicasets
   kubectl get pods
   ```

5. **Tester l'auto-réparation (*self-healing*) :**
   - On va supprimer un des 3 Pods `catalogue-deployment-...` à la main pour faire comme s'il avait planté :
     ```bash
     kubectl delete pod <nom-du-pod>
     ```
   - On vérifie juste après :
     ```bash
     kubectl get pods
     ```
   > [!info] Pourquoi il est revenu tout seul ?
   > Le `kube-controller-manager` a vu qu'on voulait 3 Pods (`spec.replicas: 3` dans `etcd`), mais qu'il n'y en avait plus que 2 en vrai. Comme `2 != 3`, il en a tout de suite recréé un nouveau pour corriger ça.

6. **Tester le *scaling* (changer le nombre de copies) :**
   - Pour simuler un gros pic de visites pendant les soldes, on passe à 5 Pods :
     ```bash
     kubectl scale deployment catalogue-deployment --replicas=5
     kubectl get pods
     ```
   - Puis on redescend à 3 Pods :
     ```bash
     kubectl scale deployment catalogue-deployment --replicas=3
     ```

---

## 3. Exercice 3 : Rendre le site accessible avec un Service (25 min)

Dans Kubernetes, le `Deployment` gère les conteneurs et le `Service` gère le réseau. Les deux se reconnaissent grâce à l'étiquette **`app: catalogue-web`**.

### Étapes

1. **Créer `service.yaml`** de type `NodePort` qui pointe vers `app: catalogue-web` sur le port `30080` (celui qu'on a ouvert dans `kind-config.yaml`) :

   **`service.yaml`**
   ```yaml
   apiVersion: v1
   kind: Service
   metadata:
     name: catalogue-service
   spec:
     type: NodePort
     selector:
       app: catalogue-web
     ports:
       - port: 80
         targetPort: 3000
         nodePort: 30080
   ```

2. **Lancer le Service :**
   ```bash
   kubectl apply -f service.yaml
   kubectl get svc
   ```

3. **Tester le site et vérifier la base de données :**
   - Ouvre `http://localhost:30080` dans ton navigateur pour voir le site.
   - Pour bien voir le partage de charge, lance plusieurs fois cette commande dans ton terminal (les navigateurs gardent souvent la même connexion ouverte quelques secondes, donc le terminal montre le changement tout de suite) :
     ```bash
     curl.exe http://localhost:30080
     ```
     *(Sur macOS ou Linux, utilise simplement `curl http://localhost:30080`.)*
   - **Ce qu'on remarque 1 (*Load Balancing*) :** Le nom du Pod (`HOSTNAME`) change entre nos 3 Pods. C'est **`kube-proxy`** qui partage les visites automatiquement.
   - **Ce qu'on remarque 2 (Lien avec PostgreSQL) :** Le compteur de visites augmente tout le temps (`1, 2, 3, 4...`). Même si on change de Pod, ils sont tous connectés à la même base de données via `catalogue-db-service`.

---

## 4. Exercice 4 : Mise à jour sans coupure et retour en arrière (25 min)

### Partie A : Mettre à jour le message sans couper le site

1. Change le texte de `APP_MESSAGE` dans `configmap.yaml` (par exemple : `"Soldes d'hiver -20% (v2.0)"`).
2. Applique le fichier et redémarre les Pods petit à petit :
   ```bash
   kubectl apply -f configmap.yaml
   kubectl rollout restart deployment/catalogue-deployment
   kubectl rollout status deployment/catalogue-deployment
   ```
3. Actualise `http://localhost:30080` : le nouveau message s'affiche et le site n'a jamais coupé.

### Partie B : Faire une erreur exprès et annuler (Rollback)

1. On va essayer de mettre une image qui n'existe pas sur le conteneur `serveur-http` :
   ```bash
   kubectl set image deployment/catalogue-deployment serveur-http=catalogue-web:v99-erreur
   ```
2. Regarde l'état des Pods :
   ```bash
   kubectl get pods
   ```
   **Ce qu'on remarque :** Le nouveau Pod bloque avec une erreur (`ImagePullBackOff` ou `ErrImageNeverPull`), mais **Kubernetes arrête la mise à jour** et laisse les anciens Pods tourner pour ne pas casser le site. Tu peux même actualiser `http://localhost:30080` pour vérifier qu'il répond encore.
3. **Revenir en arrière (*Rollback*) :**
   ```bash
   kubectl rollout undo deployment/catalogue-deployment
   kubectl rollout status deployment/catalogue-deployment
   kubectl get pods
   ```

---

## 5. Nettoyage

Quand on a fini, on supprime le cluster `kind` pour ne pas laisser tourner des trucs pour rien sur Docker Desktop :

```bash
kind delete cluster --name atelier-k8s
```