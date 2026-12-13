+++
title = "Atelier"
weight = 3
+++

## Introduction
Le but de cet atelier est de vous faire créer un serveur MCP local en python.

## Installation

### MongoDB Compass
Voici le liens : https://www.mongodb.com/try/download/compass

### Claude Desktop
Voici le liens : https://claude.com/fr/download

### UV
Voici la commande à faire : 
```
powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 | iex"
```
UV simplifie l'installation des dépendances.


## Préparation de l'environnement
Ouvrez VS Code dans un nouveau dossier et faites ces commandes :
```
uv init .
uv add "mcp[cli]"
```
Supprimez le repertoire git créé automatiquement.
Ceci va intialiser un projet python, installer la bibliothèque MCP, ajouter des outils de lignes de commandes pour nous aider et créer un environnement virtuel (.venv).

La prochaine commande doit être exécuter dans l'environnement virtuel. Vous devriez déjà être dedans automatiquement.

```
uv add pymongo
```
Ceci installe la bibliothèque permettant de communiquer avec MongoDB.

## Début du codage

Créez un fichier nommez : serveur.py

Ajoutez ceci dedans :
```
from mcp.server import MCPServer
from pymongo import MongoClient
import os

mcp = MCPServer("Mongo Demo")

MONGO_URI = os.environ.get("MONGO_URI", "mongodb://localhost:27017")
client = MongoClient(MONGO_URI)
db = client["demo_db"]
livre = db["livre"]
utilisateur = db["utilisateur"]


@mcp.tool()
def add_book(name: str, author: str) -> str:
    livre.insert_one({"nom": name, "auteur": author, "dispo": True})
    return "Livre ajouter avec succes"
```

Normalement, la prochaine commande installe automatiquement la connexion entre claude et ton fichier, mais l'installation de claude ne se fait pas au même endroit, donc nous allons écrire la connexion manuellement.

Ne fonctionne pas :
```
uv run mcp install serveur.py
```

Cliquz sur les trois lignes en haut à gauche :
![alt text](http://localhost:1313/420-5G4/projet/remises/mcp/trois_lignes.png)

Puis cliquez sur fichier, paramètres.
Ensuite, aller sur : Application de bereau, puis, en bas dans Extension, cliquez sur Gérer :
![alt text](http://localhost:1313/420-5G4/projet/remises/mcp/gerer.png)

Dans Serveurs MCP locaux, cliquez sur : Modifier la configuration.
Ceci devrait vous avoir amenez dans les fichiers de claude.
Ouvrez le fichier : claude_desktop_config.json

Ajoutez ceci en haut du fichier, juste après le premier ( { ) :
```
"mcpServers": {
    "Mongo Demo": {
      "command": "uv",
      "args": [
        "run",
        "--with",
        "mcp[cli]",
        "--with",
        "pymongo",
        "mcp",
        "run",
        "C:\\VS Code\\Techno_session_8\\Projet_Final\\Test_Atelier\\serveur.py" // changer cette ligne pour pointer vers votre fichier a vous
      ]
    }
  },
```

## À vous

Maintenant vous allez compléter les fonctions manquantes.

Fonctions à faire :
- def add_user(name: str) -> str:
  - Vous devez vérifier si l'utilisateur existe déjà.

- def borrow_book(user_name: str, book: str) -> str:
  - Vous devez vérifier si le livre existe
  - Vous devez vérifier si le livre est disponible
  - L'utilisateur peut emprunter plusieurs livre

- def return_book(name: str, book: str) -> str:
  - Vous devez vérifier si le livre existe

- def delete_user(name: str) -> str:
  - Vous devez vérifier si l'utilisateur existe
  - Vous devez vérifier si l'utilisateur n'a pas de livre emprunter, si oui, vous ne devez pas le supprimer

- def delete_book(book: str) -> str:
  - Vous devez vérifier si le livre existe déjà

- def get_book(name: str) -> str:
- def get_user(name: str) -> str:
- def get_all_users() -> list:
- def get_all_books() -> list: