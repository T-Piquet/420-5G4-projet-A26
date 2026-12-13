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

## Corriger

{{% expand title="**add_user**"%}}
```
@mcp.tool()
def add_user(name: str) -> str:
    result = get_user(name)
    if(result == "None"):
        utilisateur.insert_one({"nom": name, "emprunt": []})
        return "Utilisateur ajouter avec succes"
    else:
        return f"L'utilisateur {name} existe deja"
```
{{% /expand %}}

{{% expand title="**borrow_book**"%}}
```
@mcp.tool()
def borrow_book(user_name: str, book: str) -> str:
    result = get_book(book)
    if(result == "None"):
        return "Le livre n'a pas ete trouver"
    result = json.loads(result)
    if(result["dispo"]):
        utilisateur.update_one({"nom": user_name}, {"$push": {"emprunt": book}})
        livre.update_one({"nom": book}, {"$set": {"dispo": False}})
        return f"{book} ajouter a {user_name}"
    else:
        return "Le livre n'a pas ete ajoute"
```
{{% /expand %}}

{{% expand title="**return_book**"%}}
```
@mcp.tool()
def return_book(name: str, book: str) -> str:
    result = get_book(book)
    if(result == "None"):
        return "Le livre n'a pas ete trouver"
    else:
        utilisateur.update_one({"nom": name, "emprunt": book}, {"$pull": {"emprunt": book}})
        livre.update_one({"nom": book}, {"$set": {"dispo": True}})
        return f"{book} retourne par {name}
```
{{% /expand %}}

{{% expand title="**delete_user**"%}}
```
@mcp.tool()
def delete_user(name: str) -> str:
    result = get_user(name)
    result = json.loads(result)
    if(result == "None"):
        return f"L'utilisateur {name} n'a pas ete trouver"
    elif(len(result["emprunt"]) > 0):
        return "Vous devez retournez tous les livres avant de supprimez l'utilisateur"
    else:
        utilisateur.find_one_and_delete({"nom": name})
        return f"L'utilisateur {name} a ete supprimer avec succes"
```
{{% /expand %}}

{{% expand title="**delete_book**"%}}
```
@mcp.tool()
def delete_book(book: str) -> str:
    result = get_book(book)
    if(result == "None"):
        return f"Le livre {book} n'a pas ete trouver"
    else:
        livre.find_one_and_delete({"nom": book})
        return f"Le livre {book} a ete supprimer avec succes"
```
{{% /expand %}}

{{% expand title="**get_book**"%}}
```
@mcp.tool()
def get_book(name: str) -> str:
    result = livre.find_one({"nom": name}, {"_id": 0})
    if(result is None):
        return "None"
    else:
        return json.dumps(result, ensure_ascii = False)
```
{{% /expand %}}

{{% expand title="**get_user**"%}}
```
@mcp.tool()
def get_user(name: str) -> str:
    result = utilisateur.find_one({"nom": name}, {"_id": 0})
    if(result is None):
        return "None"
    else:
        return json.dumps(result, ensure_ascii = False)
```
{{% /expand %}}

{{% expand title="**get_all_users**"%}}
```
@mcp.tool()
def get_all_users() -> list:
    return list(utilisateur.find({}, {"_id": 0}))
```
{{% /expand %}}

{{% expand title="**get_all_books**"%}}
```
@mcp.tool()
def get_all_books() -> list:
    return list(livre.find({}, {"_id": 0}))
```
{{% /expand %}}