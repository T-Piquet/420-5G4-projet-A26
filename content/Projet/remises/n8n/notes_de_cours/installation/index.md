+++
title = "Installation avec Docker"
weight = 3
+++

## 5.1 n8n avec Docker (volume et port)

Docker permet d’exécuter n8n dans un conteneur sans avoir à installer manuellement ses dépendances. Le port 5678 permet d’accéder à n8n depuis le navigateur à l’adresse `http://localhost:5678`. Le volume `n8n_data` permet de conserver les workflows, les identifiants et l’historique des exécutions même après la suppression du conteneur.

**Commandes à exécuter :**

```bash
docker volume create n8n_data
docker run -it --name n8n -p 5678:5678 -v n8n_data:/home/node/.n8n n8nio/n8n
```

**Sur Linux :**

```bash
docker volume create n8n_data
docker run -it --add-host host.docker.internal:host-gateway --name n8n -p 5678:5678 -v n8n_data:/home/node/.n8n n8nio/n8n
```

{{% expand title="**Explication des commandes**" %}}

| Morceau | Ce que ça fait |
|---|---|
| `docker volume create n8n_data` | Crée un « disque » Docker pour conserver les données |
| `docker run` | Démarre un conteneur à partir d'une image |
| `-it` | Affiche les logs dans le terminal (Ctrl+C pour arrêter) |
| `--name n8n` | Donne le nom « n8n » au conteneur |
| `-p 5678:5678` | L’adresse `localhost:5678` mène au n8n du conteneur |
| `-v n8n_data:/home/node/.n8n` | Branche le volume là où n8n sauvegarde ses données |
| `n8nio/n8n` | L'image à utiliser (téléchargée de Docker Hub) |

{{% /expand %}}

## 5.2 Ajouter Ollama

Ollama peut être installé directement sur notre machine ou exécuté dans un conteneur Docker, avec ou sans carte graphique. Dans notre atelier, nous privilégierons une installation directement sur Windows. Pour permettre la communication entre n8n et Ollama, nous utiliserons l’adresse `http://host.docker.internal:11434` dans les paramètres de connexion de n8n.

**Avec Docker (CPU) :**

```bash
docker run -d -v ollama:/root/.ollama -p 11434:11434 --name ollama ollama/ollama
```

**Avec Docker (GPU NVIDIA) :**

```bash
docker run -d --gpus=all -v ollama:/root/.ollama -p 11434:11434 --name ollama ollama/ollama
```

**Avec Ollama installé sur Windows :**

1. Télécharger et installer [OllamaSetup.exe](https://ollama.com/download/windows).
2. Télécharger le modèle et le tester dans PowerShell :

```powershell
ollama pull llama3.2
ollama run llama3.2
```

**Avec Ollama installé sur Linux :**

```bash
curl -fsSL https://ollama.com/install.sh | sh
ollama pull llama3.2
ollama run llama3.2
```

{{% expand title="**Différence entre les 4 options**" %}}

| Option | Où roule Ollama | Carte graphique | Adresse dans n8n | Quand l'utiliser |
|---|---|---|---|---|
| Docker (CPU) | Dans un conteneur | Non, seulement le processeur (plus lent) | `http://host.docker.internal:11434` | Pas de carte NVIDIA, ou pour tout garder dans Docker |
| Docker (GPU NVIDIA) | Dans un conteneur | Oui, avec `--gpus=all` | `http://host.docker.internal:11434` | Carte NVIDIA. Linux : NVIDIA Container Toolkit. Windows : Docker Desktop avec WSL 2 |
| Installé sur Windows | Directement sur la machine | Oui, utilisée automatiquement | `http://host.docker.internal:11434` | Le plus simple sur Windows (choix de l'atelier) |
| Installé sur Linux | Directement sur la machine (service) | Oui, si les pilotes sont installés | `http://host.docker.internal:11434` + `--add-host` au lancement de n8n | Le plus simple sur Linux |

Sur Linux, quand Ollama est installé directement sur la machine et que n8n est dans Docker, Ollama doit écouter sur `0.0.0.0` et pas seulement sur `localhost`, sinon le conteneur de n8n ne peut pas le joindre. Sur Windows, Docker Desktop fait le lien automatiquement avec `host.docker.internal`.

{{% /expand %}}

## 5.3 Quelle base de données : SQLite ou PostgreSQL

Par défaut, n8n utilise SQLite pour sauvegarder les workflows, les identifiants et l’historique des exécutions. Dans notre atelier, SQLite est suffisant puisque la base de données est directement conservée dans le volume `n8n_data` et ne nécessite aucune installation supplémentaire. PostgreSQL est recommandé pour les environnements de production plus importants, notamment pour le mode file d’attente.

## 5.4 Redis et le mode file d'attente

Lorsqu’une seule instance de n8n ne suffit plus à gérer le nombre d’exécutions, il est possible d’utiliser le Queue Mode. Redis permet de mettre les exécutions en file d’attente, tandis que les workers se chargent de les exécuter. Cette architecture permet d’ajouter ou de retirer des workers selon la charge de travail. Dans notre atelier, une seule instance sera suffisante.

## 5.5 Les fichiers et les images (binary data)

Dans n8n, les fichiers, les images et les documents sont transmis dans une clé `binary`, séparément des données JSON. Par défaut, ces fichiers sont sauvegardés sur le disque avec la configuration suivante :

```bash
N8N_DEFAULT_BINARY_DATA_MODE=filesystem
```

En mode file d’attente, les fichiers sont sauvegardés par défaut dans la base de données. Il est également possible d’utiliser un service de stockage externe comme Amazon S3.

## Sources

- [Install with Docker](https://docs.n8n.io/deploy/host-n8n/install-options/install-with-docker)
- [Install using Docker Compose](https://docs.n8n.io/deploy/host-n8n/install-options/install-using-docker-compose)
- [Choose n8n's database](https://docs.n8n.io/deploy/host-n8n/configure-n8n/choose-n8ns-database)
- [Enable queue mode](https://docs.n8n.io/deploy/host-n8n/configure-n8n/scaling/enable-queue-mode)
- [Handle binary data](https://docs.n8n.io/deploy/host-n8n/configure-n8n/scaling/handle-binary-data)
- [Documentation d'Ollama](https://docs.ollama.com/)
- [Ollama avec Docker](https://docs.ollama.com/docker)
- [GPU avec Docker Desktop pour Windows](https://docs.docker.com/desktop/features/gpu/)
- [Credential Ollama dans n8n](https://docs.n8n.io/integrations/builtin/credentials/ollama)
- [Télécharger Ollama pour Windows](https://ollama.com/download/windows)
- [Installer Ollama sur Linux](https://docs.ollama.com/linux)
- [Ollama Chat Model : problèmes fréquents](https://docs.n8n.io/integrations/builtin/cluster-nodes/sub-nodes/n8n-nodes-langchain.lmchatollama/common-issues)
