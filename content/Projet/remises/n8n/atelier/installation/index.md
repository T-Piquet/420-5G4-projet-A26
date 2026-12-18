+++
title = "Partie 1 : Installation"
weight = 1
+++

## 1.1 n8n avec Docker

Pour commencer, il faut avoir Docker installé et démarré sur notre machine. Nous allons ensuite créer un volume pour conserver nos données et démarrer le conteneur n8n sur le port 5678.

**Sur Windows :**

```powershell
docker volume create n8n_data
docker run -it --name n8n -p 5678:5678 -v n8n_data:/home/node/.n8n n8nio/n8n
```

**Sur Linux :**

```bash
docker volume create n8n_data
docker run -it --add-host host.docker.internal:host-gateway --name n8n -p 5678:5678 -v n8n_data:/home/node/.n8n n8nio/n8n
```

Une fois le conteneur démarré, nous pouvons accéder à n8n depuis `http://localhost:5678`.

Si le terminal est fermé ou si on appuie sur Ctrl+C, n8n s’arrête. Pour le relancer :

```bash
docker start n8n
```

## 1.2 Installer Ollama

Nous allons maintenant installer Ollama directement sur notre machine afin de pouvoir télécharger et exécuter des modèles de langage localement.

**Sur Windows :** télécharger et exécuter [OllamaSetup.exe](https://ollama.com/download/windows).

**Sur Linux :** exécuter la commande suivante dans le terminal.

```bash
curl -fsSL https://ollama.com/install.sh | sh
```

## 1.3 Télécharger le modèle

Dans le cadre de notre atelier, nous utiliserons le modèle Llama 3.2. La première commande permet de télécharger le modèle et la deuxième permet de l’exécuter afin de vérifier son bon fonctionnement.

```bash
ollama pull llama3.2
ollama run llama3.2
```
