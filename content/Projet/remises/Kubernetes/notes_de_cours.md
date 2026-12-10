+++
title = "Notes de cours"
weight = 2
+++

> [!info] Objectifs d'apprentissage
> - Comprendre pourquoi Docker et Docker Compose ne sont plus suffisant plus quand une application conteneurisée doit passer à l'échelle de production sur plusieurs serveurs.
> - Identifier ce qui compose un cluster Kubernetes (*Control Plane* et *Worker Nodes*) en plus de  leurs flux de communication autour de l'*API Server*.
> - Comprendre la déclaration YAML et le fonctionnement de la boucle de réconciliation (soit les reconciliation loop).
> - Savoir reconnaitre et écrire les objets de base de Kubernetes : `Pod`, `ReplicaSet`, `Deployment`, `Service`, `Ingress` / `Gateway API`, `ConfigMap` et `Secret`.
> - Savoir dans quel cas utiliser Kubernetes est pertinent et quand c'est mieux de rester sur une solution plus simple.

Dans nos cours précédents, on a appris à isoler une application et ses dépendances dans un conteneur avec Docker. Sur notre machine en local c'est très pratique, mais dès qu'on arrive en entreprise avec une application utilisée par des milliers de personnes, une question se pose très vite : comment est ce qu'on gère des dizaines de conteneurs répartis sur plusieurs serveurs en même temps, sans coupure et sans devoir tout surveiller à la main ?

C'est justement pour répondre à ce besoin que **Kubernetes** a été créé. Le projet a été développé au départ chez Google en s'inspirant de leur outil interne *Borg*, avant d'être mis en open source avec la *Cloud Native Computing Foundation*. Aujourd'hui, c'est clairement devenu la référence principale dès qu'on parle de gestion globale de conteneurs.

---

## 1. Pourquoi Kubernetes ?

### 1.1 Docker et Docker Compose

Pour bien comprendre à quoi sert Kubernetes, il faut d'abord revenir sur ce que font **Docker** et **Docker Compose**. Avec un `Dockerfile`, on met notre code, ses librairies et sa configuration dans une image qui va tourner de la même manière partout. Ça règle le problème de code qui marche juste sur l'ordinateur du développeur.

Quand le projet grossit et qu'on a besoin de plusieurs conteneurs en même temps (par exemple un front-end web, une API et une bdd PostgreSQL), **Docker Compose** permet de tout mettre dans un seul fichier `docker-compose.yml` et de lancer le tout, d'un coup avec `docker compose up`. En local ou pour faire des tests ca marche bien. Par contre, Docker et Docker Compose ont une grosse limite : ils sont fait pour gérer des conteneurs sur **un seul serveur**.

### 1.2 Les limites en production sur un serveur unique

Faire tourner un petit projet sur une seule machine ne pose pas trop de soucis au début, mais pour une vraie application en production, on tombe vite sur plusieurs problèmes :

- **Pas de haute disponibilité** : si toute l'application tourne sur un seul serveur, cette machine devient un point de défaillance unique (*Single Point of Failure*). Une panne réseau, un disque plein ou un redémarrage système suffit à faire tomber tout le site d'un coup.
- **Aucun redémarrage sur une autre machine en cas de panne matérielle** : l'option `restart: always` de Docker relance bien un conteneur qui plante, mais seulement tant que le serveur hôte fonctionne encore. Si la machine physique lâche en pleine nuit, Docker ne peut pas déplacer les conteneurs tout seul vers un autre serveur de secours.
- **Mise à l'échelle (*scaling*) manuelle** : quand il y a un gros pic de trafic, un serveur seul finit par manquer de RAM ou de CPU. Ajouter d'autres serveurs oblige à les configurer à la main, copier les conteneurs dessus et ajuster un *load balancer* ( il répartit le trafic réseau pour d'éviter la surcharge d'un seul serveur) externe, ce qui est long et on fait facilement des erreurs.
- **Mises à jour avec coupure de service** : remplacer une version avec `docker compose` entraine souvent une petite coupure le temps d'arrêter l'ancien conteneur et de démarrer le nouveau, sans retour en arrière automatique si la nouvelle version plante au démarrage.

### 1.3 Vers l'orchestration multi-serveurs

Pour dépasser la limite d'un serveur seul, on passe à l'**orchestration de conteneurs**. Le concepte est de regrouper plusieurs machines (qui peuvent être physiques ou virtuelles) pour former un **cluster** géré comme un seul gros bloc de ressources (CPU et RAM). On ne choisit aussi plus manuellement sur quelle machine tourne chaque conteneur : c'est Kubernetes qui place les conteneurs automatiquement, surveille leur état et recrée ailleurs ceux qui étaient sur un serveur tombé en panne.

| Critère | Docker / Docker Compose (1 serveur) | Kubernetes (multi-serveurs) |
| :--- | :--- | :--- |
| **Portée** | Une seule machine hote | Un cluster de plusieurs serveurs |
| **Panne d'un serveur** | Tout tombe jusqu'à intervention manuelle | Les conteneurs sont refait sur les serveurs restants |
| **Mise à l'échelle** | Manuelle et limitée au matériel de l'hôte | Horizontale (ajouter plus de machines dédiée) et automatique sur le cluster |
| **Mises à jour** | Risque de courte coupure au redémarrage | Progressives (*Rolling Updates*) et aussi sans coupure |

---

## 2. Architecture d'un cluster

Un cluster Kubernetes est composé de plusieurs machines appelées **noeuds** (*nodes*), séparées en deux rôles bien différents : le **Control Plane** (qui prend les décisions) et les **Worker Nodes** (qui exécutent réellement les conteneurs de nos applications).

### 2.1 Vue d'ensemble et flux de communication



<!-- pour ce qui est du schéma j'ai utilisé l'aide d'une ia -->

```mermaid
flowchart TB
    ADMIN["Développeur / CI-CD (kubectl)"] -->|"HTTPS (YAML)"| API

    subgraph CP["Control Plane (Plan de contrôle)"]
        API["kube-apiserver"]
        ETCD[("etcd")]
        SCHED["kube-scheduler"]
        CM["kube-controller-manager"]

        API <--> ETCD
        API <--> SCHED
        API <--> CM
    end

    subgraph N1["Worker Node 1"]
        KL1["kubelet"]
        KP1["kube-proxy"]
        CR1["Container Runtime (containerd)"]
        CNI1["Plugin réseau (CNI)"]

        KL1 -->|"CRI"| CR1
        KL1 --> CNI1
    end

    N2["Worker Node 2, 3... (même structure)"]

    API <-->|"Pods"| KL1
    API -->|"Services"| KP1
    API <-->|"Pods & Services"| N2
```

En regardant ce schéma, on remarque vite que tout tourne autour d'un seul point central : l'**API Server** (`kube-apiserver`). Aucun autre composant n'a le droit de parler directement à la base de données `etcd`, et les *Worker Nodes* ne se donnent pas d'ordres entre eux. Que ce soit un développeur qui tape une commande avec `kubectl` ou un noeud qui envoie son statut, toute les communications passent par l'API Server en HTTPS. Ça permet de garder un contrôle de sécurité centralisé et d'éviter des conflits dans l'état du cluster.

### 2.2 Le Control Plane

En production, le *Control Plane* est souvent copié sur plusieurs machines pour éviter que le cerveau du cluster devienne lui-même un point faible. Il regroupe quatre élément principaux :

- **API Server (`kube-apiserver`)** : c'est vraiment l'introduction à l'API du cluster. Il regarde qui envoie la requête, regarde les permissions, valide les fichier YAML reçus et sauvegarde les changements dans `etcd`.
- **etcd** : c'est base de données qui garde en mémoire tout l'état et la configuration du cluster (quels noeuds existent, quels objets sont déployés, etc...). Donc faire des sauvegardes est critique en production.
- **Scheduler (`kube-scheduler`)** : c'est lui qui choisit sur quel *Worker Node* placer chaque nouveau *Pod*. Pour prendre cette décision, il regarde les ressources libres (CPU, RAM) et les contraintes demandées avant d'envoyer sa décision à l'API Server.
- **Controller Manager (`kube-controller-manager`)** : il fait tourner en arrière-plan plusieurs boucles de contrôle qui vérifient tout le temps via l'API Server que ce qui tourne en vrai correspond bien à ce qui a été demandé.

> [!info] Boucle de contrôle
> Une boucle de contrôle se trouve être une boucle qui a la particularité d'être infini et qui va
> vérifier un chose en particulier en boucle pour la corriger ou ne rien faire si ce n'est pas nécessaire.
> **EX :** j'ai un kube-controller-manager regarde j'ai combien de pods qui roulent en même temps.
> J'en ai besoin de 3 comme dit dans mon fichier YAML. S'il en voit 4, il en supprimera 1, s'il en voit 2 il en rajoutera 1 et s'il en voit 3 il ne fera rien.


### 2.3 Les Worker Nodes

Les *Worker Nodes* donnent la puissance de calcul pour faire tourner nos applications. Sur chacun d'eux, on retrouve quatre éléments :

- **Kubelet** : c'est l'agent installé sur chaque serveur de travail. Il parle avec l'API Server pour savoir quels sont les *Pods* qui doivent tourner sur sa machine, demande au moteur de conteneurs de les lancer et vérifie régulièrement s'ils répondent toujours bien.
- **Kube-proxy** : c'est l'agent qui est responsable du réseau présent sur chaque noeud. Il écoute l'API Server et met à jour les règles réseau pour acheminer le trafic d'un service vers les bons conteneurs actifs, même s'ils sont sur un autre serveur.
- **Container Runtime** : le moteur qui télécharge les images et lance les conteneurs. Aujourd'hui, Kubernetes ne passe plus par le gros deamon Docker complet, mais communique via l'interface **CRI** (*Container Runtime Interface*) avec des moteurs plus légers comme **`containerd`**.
- **Plugins réseau (CNI)** : Kubernetes demande à ce que chaque *Pod* ait sa propre ip interne et puisse parler aux *Pods* des autres serveurs. C'est géré par un plugin réseau CNI ( ex : **Cilium**).

---

## 3. L'approche déclarative (YAML)

### 3.1 Comparaison avec Docker Compose

Lancer un conteneur avec `docker run -d -p 8080:80 nginx`, c'est une approche **impérative** : on dicte à la machine *quelle action exécuter maintenant*. Dans Kubernetes, on utilise plutôt une approche **déclarative** : on écrit dans le fichier YAML *l'état final qu'on aimerait avoir* (ex : « je veux 3 copies de `catalogue-web` en version `1.27` en permanence »), et c'est le cluster qui s'occupe d'y arriver.

On a déjà touché à `docker-compose.yml` donc vous allez vite remaruqer que la syntaxe YAML reste proche, mais Kubernetes découpe beaucoup plus les rôles. Docker Compose met l'image, le redémarrage et les ports publics dans le même bloc `services`, Kubernetes va séparer la gestion des conteneurs et le réseau en objets différents reliés par des label :

{{< tabs >}}
{{% tab title="docker-compose.yml" %}}
```yaml
services:
  catalogue-web:
    image: nginx:1.27
    ports:
      - "8080:80"
    restart: always
```
{{% /tab %}}

{{% tab title="Kubernetes (deployment.yaml)" %}}
```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: catalogue-deployment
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
          image: nginx:1.27
          ports:
            - containerPort: 80
```
{{% /tab %}}
{{< /tabs >}}

Même si le fichier YAML de Kubernetes est un peu plus long à écrire, on peut l'envoyer avec `kubectl apply -f deployment.yaml` et l'envoyer dans Git exactement comme le code source.

### 3.2 Anatomie d'un manifeste Kubernetes

Presque tous les fichiers YAML qu'on écrit pour Kubernetes reposent sur les **quatre mêmes parties obligatoires** à la racine :

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: catalogue-deployment
  namespace: production
  labels:
    equipe: ecommerce
spec:
  replicas: 3
```

| Champ racine | À quoi il sert |
| :--- | :--- |
| `apiVersion` | La version et le groupe de l'API utilisés pour lire l'objet (ex: `v1` pour un `Pod` ou `Service`, `apps/v1` pour un `Deployment`). |
| `kind` | Le type d'objet qu'on veut créer (`Pod`, `Deployment`, `Service`, `ConfigMap`, etc...) |
| `metadata` | Les infos d'identification : le nom (`name`), le `namespace` et les `labels` pour relier les objets entre eux. |
| `spec` | La description de l'**état finale désiré** (nombre de copies, image à utiliser, ports...). Son contenu change selon le `kind`. |

Une fois l'objet envoyé dans le cluster, Kubernetes ajoute et met à jour tout seul une section `status` en interne pour noter l'**état réel** observé sur les machines.

### 3.3 La boucle de réconciliation

C'est grâce à la **boucle de réconciliation** que Kubernetes est capable de se réparer tout seul soit le concept de **self-healing**. Les contrôleurs du *Control Plane* tournent en continu en répétant trois étapes simples : **observer**, **comparer** et **corriger**.

En permanence, le contrôleur compare le champ `spec` (l'état désiré enregistré dans `etcd`) avec le champ `status` (l'état réel remonté par les `kubelet`). S'il n'y a pas d'écart, rien ne bouge. Dès que ça ne correspond plus à ce qui est demandé dans le YAML, il déclenche les actions pour corriger la différence.

> [!info] Exemple concret lors d'une panne
> Mettons que notre fichier YAML demande `replicas: 3` et qu'on a une copie sur chacun de nos 3 serveurs. Si le serveur 2 s'éteint d'un coup à cause d'une panne matérielle, son `kubelet` arrête de donner signe de vie. L'**état réel** descend alors à 2 copies actives alors que l'**état désiré** dans `etcd` est toujours à 3. Le contrôleur voit tout de suite que `2 != 3` et crée un nouveau *Pod*, que le `kube-scheduler` place tout seul sur le serveur 1 ou 3 sans que personne ait besoin d'intervenir.

---

## 4. Les objets fondamentaux

On a pas forcément besoin de connaitre des dizaines d'objets compliqués pour utiliser Kubernetes au quotidien. Cinq ou six objets couvrent l'essentiel. On va reprendre notre petit exemple `catalogue-web`.

### 4.1 Pod

Dans Kubernetes, on ne déploie jamais un conteneur tout seul, la plus petite unité qu'on peut créer c'est un **Pod**. On peut imaginer le Pod comme une petite enveloppe qui contient généralement **un seul conteneur principal**.

Les conteneurs placés dans un même Pod tournent toujours sur le même *Worker Node* et partagent deux éléments :
1. **Le même réseau** : le Pod reçoit une seule adresse ip. Ses conteneurs peuvent alors se parler directement avec `localhost`.
2. **Le même stockage** : ils peuvent monter et partager un même dossier/volume pour s'échanger des fichiers.

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: catalogue-pod
  labels:
    app: catalogue-web
spec:
  containers:
    - name: serveur-http
      image: nginx:1.27
      ports:
        - containerPort: 80
```

Un point essentiel qui faut retenir, c'est qu'un Pod est **éphémère et jetable**. Quand un Pod crash ou change de machine, il n'est pas réparé sur place, il est détruit et remplacé par un nouveau Pod neuf avec **une nouvelle adresse ip**.

### 4.2 ReplicaSet et Deployment

Pour garder plusieurs copies d'un Pod en vie, il existe le **ReplicaSet**. Son rôle est de surveiller les Pods ayant un certain label (comme `app: catalogue-web`) et de s'assurer qu'il y en a toujours le bon nombre qui tournent. S'il en manque un, il en refait un nouveau.

En pratique par contre, on écrit presque toujours un **Deployment** plutôt qu'un `ReplicaSet` directement. Le `Deployment` est un objet juste au-dessus qui gère les `ReplicaSets` pour nous en plus d'ajouter la fonctionnalité des **mises à jour sans coupure** (*Rolling Updates*) et la possibilité de revenir en arrière (*Rollbacks*).

Quand on met a jour l'image de `nginx:1.26` à `nginx:1.27` dans un `Deployment`, il fait un deuxième `ReplicaSet` pour la nouvelle version. Il allume un nouveau Pod, attend qu'il soit prêt, puis éteint un ancien Pod, et fait ça un par un jusqu'à la fin de la mise à jour. Si jamais la nouvelle version crash au démarrage, la mise à jour s'arrête tout seul avant d'avoir coupé les anciens Pods. Donc le site reste en ligne et on peut revenir en arrière facilement avec `kubectl rollout undo`.

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: catalogue-deployment
spec:
  replicas: 3
  strategy:
    type: RollingUpdate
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
          image: nginx:1.27
          ports:
            - containerPort: 80
```

### 4.3 Service

Comme les Pods changent d'adresse ip à chaque redémarrage ou mise à jour, les autres services ne peuvent pas utiliser l'ip d'un Pod directement pour lui parler. C'est l'objet **Service** qui met fin à ce problème en plaçant une sorte de routeur devant un groupe de Pods.

Grâce à son `selector` basé sur les labels, le `Service` trouve automatiquement tous les Pods qui correspondent. Il leur fournit **une adresse ip virtuelle fixe** en plus d'**un nom DNS interne permanent** (par ex: `catalogue-svc`), puis distribue le trafic entre les différentes copies. Il existe trois grands types de `Service` :

| Type de Service | Fonctionnement | Cas d'utilisation |
| :--- | :--- | :--- |
| `ClusterIP` *(par défaut)* | Donne une ip virtuelle accessible **uniquement à l'intérieur** du cluster. | Faire communiquer nos services entre eux (ex: l'api qui parle à sa bdd). |
| `NodePort` | Ouvre un port statique sur l'ip de **chaque serveur** du cluster vers le `ClusterIP`. | utile pour tester en local, en atelier ou hors cloud. |
| `LoadBalancer` | Demande au fournisseur cloud (AWS, GCP, Azure etc..) de créer un **load balancer externe** avec une ip publique. | Exposer directement un service sur Internet. |

```yaml
apiVersion: v1
kind: Service
metadata:
  name: catalogue-svc
spec:
  type: ClusterIP
  selector:
    app: catalogue-web
  ports:
    - protocol: TCP
      port: 80
      targetPort: 80
```

### 4.4 Gateway API

Un `Service` de type `LoadBalancer` fonctionne au niveau TCP/UDP,  il ne comprend pas le protocole HTTP, ni les noms de domaine, ni les chemins d'URL (`/api` ou `/catalogue`). En plus, payer un *load balancer* cloud public séparé pour chacun de nos 20 microservices couterait beaucoup trop cher.

Aujourd'hui, Kubernetes pousse le **Gateway API**. Il sépare bien les rôles. L'équipe qui gère l'infrastructure configure l'entrée réseau et le HTTPS dans un objet `Gateway`, pendant que les développeurs y connectent leur routes `HTTPRoute` vers leur service pour qu'ils n'interfèrent pas avec la configuration réseau de l'équipe qui gère l'infrastructure.

> [!info] Trafic externe mais aussi interne
> Comme on l'avait remarqué dans notre veille technologique en allant lire la documentation officiel, la **Gateway API** ne gère pas juste le trafic qui vient d'Internet vers le cluster (*nord-sud*). Elle sert aussi à gérer et sécuriser le routage interne entre les services à l'intérieur du cluster (*est-ouest*), sans avoir besoin d'annotations propres à un outil précis.

{{< tabs >}}
{{% tab title="Gateway API (HTTPRoute - moderne)" %}}
```yaml
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata:
  name: catalogue-route
spec:
  parentRefs:
    - name: passerelle-principale
  hostnames:
    - "boutique.exemple.ca"
  rules:
    - matches:
        - path:
            type: PathPrefix
            value: /catalogue
      backendRefs:
        - name: catalogue-svc
          port: 80
```
{{% /tab %}}


{{< /tabs >}}

### 4.5 ConfigMap et Secret

En règle générale, il faut toujours éviter de mettre ses mots de passes ou clé directement dans l'image Docker. Par contre, il faut facilement les introduires afin que le déploiement ou la configuration générale se fasse le plus facilement possible. Kubernetes propose deux objets pour gérer ça proprement :

- **ConfigMap** : garde les paramètres **non sensibles** sous forme de clés-valeurs ou de fichiers de configuration ( par ex: `APP_ENV=production`, `ITEMS_PAR_PAGE=24`, fichier `nginx.conf`).
- **Secret** : conçu pour isoler les données **sensibles** (mots de passe de base de données, clés d'API...).

On peut ensuite injecter ces deux objets dans un Pod soit comme variables d'environnement, soit comme fichiers montés dans un dossier.

{{< tabs >}}
{{% tab title="ConfigMap" %}}
```yaml
apiVersion: v1
kind: ConfigMap
metadata:
  name: catalogue-config
data:
  APP_ENV: "production"
  ITEMS_PAR_PAGE: "24"
```
{{% /tab %}}

{{% tab title="Secret" %}}
```yaml
apiVersion: v1
kind: Secret
metadata:
  name: catalogue-db-secret
type: Opaque
stringData:
  DB_USER: "catalogue_app"
  DB_PASSWORD: "howslMovingCastleMeilleurGhibli!!!!!"
```
{{% /tab %}}
{{< /tabs >}}

> [!info] Attention avec les Secrets
> Par défaut, un `Secret` Kubernetes n'est pas chiffré, ses valeurs dans `data` sont simplement **encodées en Base64**, ce que n'importe qui ayant accès en lecture à l'objet ou à `etcd` peut décoder instantanément . En production, il faut donc activer le chiffrement au repo d'`etcd`, restreindre les droits avec `RBAC` et éviter de pousser un `secret.yaml` en clair sur Git.

---

## 5. Cas d'utilisation et limites

### 5.1 Exemples concrets en production

Kubernetes devient vraiment pertinent quand la taille d'un projet ou le besoin de rester en ligne 24/7 justifient d'avoir un cluster :

- **Architectures microservices** : quand une grosse application est séparée en plusieurs petits services indépendants (authentification, panier, paiement, catalogue) codés parfois dans différents langages par plusieurs équipes, Kubernetes met tout sur la même base avec un DNS interne commun et l'isolation des ressources grâce aux *Namespaces*.
- **Déploiement continu (CI/CD)** : comme que toute la configuration est en YAML, Kubernetes marche super bien avec des tests automatisés (GitHub Actions, GitLab CI...). Dès qu'un changement passe les tests, la nouvelle image est poussée de manière progressive en production par *Rolling Update* sans coupure.
- **Auto-scaling horizontal** : pour les sites qui ont de gros pics de visiteurs (boutique en ligne au Black Friday, vente de billets), le *Horizontal Pod Autoscaler* (`HPA`) regarde l'utilisation du CPU ou le nombre de requêtes et ajuste tout seul le nombre de Pods (par exemple en passant de 2 à 20 copies), avant de redescendre quand ca redevient calme.

### 5.2 Quand ne pas utiliser Kubernetes ?

Même si Kubernetes est très à la mode, vouloir l'installer partout sans réfléchir est souvent un piège de **overengineering** :

- **Petits projets et applications simples** : pour un simple petit site internet ou un petit outil interne, une simple VM Linux avec Docker Compose (et de bonnes sauvegardes) reste beaucoup plus simple et rapide à gérer.
- **Équipes réduites** : s'occuper d'un cluster demande pas mal de connaissances. dans une petite équipe de 2 ou 3 dev, on finit vite par perdre trop de temps sur l'infratruscture au lieu d'avancer sur le code.
- **Coût et lourdeur au quotidien** : Juste en faisant tourner le *Control Plane* et les agents sur deux ou trois machines, le cluster peut manger déjà plusieurs giga de RAM et coute plus cher chaque mois sur le cloud avant même de lancer notre premier conteneur qui contient réellement une application.

| Quand adopter Kubernetes | Quand rester sur un serveur simple / Docker Compose |
| :--- | :--- |
| Architecture composée de nombreux petits services | petit projet avec 2 ou 3 conteneurs |
| Aucune coupure tolérée | Petite maintenance occasionnelle acceptable |
| Trafic très variable ayant besoin d'auto-scaling (`HPA`) | Trafic stable qui rentre largement sur une seule machine |
| Équipe qui a de l'expérience DevOps | Petite équipe qui veut garder 100 % de son temps pour le code |

---

## 6. Références

Ces notes de cours reprennent les trois sources primaires choisies et vérifiées dans le corpus de notre [veille technologique](/Projet/remises/Kubernetes/veille_techno) :

1. **Documentation officielle de Kubernetes** ([Concepts](https://kubernetes.io/docs/concepts/) et [Kubernetes Components](https://kubernetes.io/docs/concepts/overview/components/)) : source pivot utilisée pour détailler le fonctionnement du *Control Plane*, des *Worker Nodes* (`kubelet`, `kube-proxy`, `etcd`), la boucle de réconciliation et les objets fondamentaux.
2. **Documentation officielle de la Gateway API** ([gateway-api.sigs.k8s.io](https://gateway-api.sigs.k8s.io/)) et le [blog officiel de Kubernetes](https://kubernetes.io/blog/) : consultés pour présenterles objets modernes `Gateway` et `HTTPRoute`.
