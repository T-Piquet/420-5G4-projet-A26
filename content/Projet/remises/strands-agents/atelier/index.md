+++
title = "Atelier"
weight = 3
+++

## Objectifs

Dans cet atelier, vous allez construire pas à pas un agent IA avec Strands Agents :

1. un premier agent qui converse ;
2. un agent qui appelle un outil Python que vous avez écrit ;
3. l'observation de la boucle de l'agent ;
4. l'utilisation d'un outil fourni par Strands ;
5. le branchement d'un serveur MCP que vous aurez programmé ;
6. un petit système de deux agents qui collaborent.

**Durée estimée :** de 2 h 30 à 3 h.
**Prérequis :** Python, Docker, et la lecture des [notes de cours](../notes_de_cours/).

> [!info] Aucun compte, aucuns frais
> Le modèle de langage tourne **sur votre ordinateur** grâce à **Ollama**. Aucun compte AWS, aucune clé d'API et aucune carte de crédit ne sont nécessaires. Le code est pourtant le même que celui qu'on écrirait pour Amazon Bedrock : seul l'objet « modèle » changerait.

## 0. Installation (20 min)

### 0.1 Ce qu'il vous faut

- **Docker** avec **Docker Compose**. Sur Windows et macOS, Docker Desktop inclut Compose. Sur Linux (Ubuntu), si la commande `docker compose version` ne fonctionne pas, installez-le :

  ```bash
  sudo apt install docker-compose-v2
  ```

- Environ **5 Go d'espace disque** et **8 Go de mémoire vive**. Aucune carte graphique n'est nécessaire, mais les réponses prendront alors de 5 à 30 secondes.

### 0.2 Récupérer les fichiers

Les fichiers de l'atelier se trouvent dans le dossier `content/Projet/remises/strands-agents/atelier/labo/` du dépôt du cours. Ouvrez un terminal et **placez-vous dans ce dossier** :

```bash
cd content/Projet/remises/strands-agents/atelier/labo
```

> [!warning] Le bon dossier
> Toutes les commandes `docker compose` de l'atelier doivent être lancées **depuis le dossier `labo/`**, là où se trouve `docker-compose.yml`. Ailleurs, vous obtiendrez l'erreur `no configuration file provided: not found`.

Le dossier contient :

| Fichier | Rôle |
|---|---|
| [`docker-compose.yml`](labo/docker-compose.yml) | Démarre deux conteneurs : **ollama** (le serveur du modèle) et **poste** (votre poste de travail Python) |
| [`Dockerfile`](labo/Dockerfile) | Construit le poste de travail : Python 3.12, `strands-agents` 1.69.0 et `mcp` 2.3.0 |
| [`modele.py`](labo/modele.py) | Une petite fonction `modele_local()` qui crée le modèle Ollama, pour ne pas la réécrire à chaque exercice |
| [`premier_agent.py`](labo/premier_agent.py) | Un premier agent, pour vérifier que tout fonctionne |

### 0.3 Démarrer l'environnement

```bash
docker compose up -d --build
docker compose exec ollama ollama pull qwen2.5:3b
docker compose exec poste python premier_agent.py
```

La deuxième commande télécharge le modèle **Qwen 2.5 (3 milliards de paramètres)**, d'environ 2 Go. Après la troisième commande, l'agent devrait vous expliquer en français ce qu'est un agent IA.

> [!tip] Pourquoi `qwen2.5:3b` ?
> Pendant la préparation de cet atelier, le modèle `llama3.2:3b` a été essayé en premier. Il appelait bien les outils, mais il **réinterprétait mal leurs résultats** dans sa réponse finale, en inventant des formules. `qwen2.5:3b`, de même taille, a donné des réponses correctes à chaque essai. C'est une leçon importante : **la qualité de l'appel d'outils varie beaucoup d'un modèle à l'autre**.

Pour tout l'atelier, vous écrirez vos fichiers dans le dossier `labo/` et vous les exécuterez ainsi :

```bash
docker compose exec poste python NOM_DU_FICHIER.py
```

Le dossier est partagé avec le conteneur : un fichier enregistré dans votre éditeur est aussitôt visible dans le poste de travail.

## 1. Premier agent (20 min)

Ouvrez `premier_agent.py` et lisez-le. Il crée un modèle Ollama, un agent avec des instructions (le `system_prompt`), puis lui pose une question.

**À faire :** créez `ex1_premier_agent.py` qui :

1. utilise `modele_local()` du fichier `modele.py` ;
2. donne à l'agent une personnalité de votre choix dans le `system_prompt` (par exemple, un pirate) ;
3. pose **deux questions de suite** : d'abord « Je m'appelle Alex. Qu'est-ce qu'un agent IA ? », puis « Comment je m'appelle ? » ;
4. affiche le nombre de messages dans `agent.messages`.

**Questions :**

- L'agent se souvient-il de votre nom ? Pourquoi ?
- Combien de messages contient l'historique ? Qui les a écrits ?

{{% expand "Corrigé de l'exercice 1" %}}

```python
from strands import Agent

from modele import modele_local

agent = Agent(
    model=modele_local(),
    system_prompt="Tu es un pirate. Tu réponds en français, en deux phrases maximum.",
)

agent("Je m'appelle Alex. Qu'est-ce qu'un agent IA ?")
print()
agent("Comment je m'appelle ?")
print()
print(f"Messages dans l'historique : {len(agent.messages)}")
```

**Résultat typique :**

```text
Je suis pirate, Alex. Une IA est comme un grand cerveau numérique qui apprend et répond aux questions sans être fatigué.
Tu t'appelles Alex. Comment puis-je vous aider ?
Messages dans l'historique : 4
```

**Réponses :** l'agent se souvient du nom parce que `agent.messages` conserve tout l'historique, et que cet historique est renvoyé au modèle à chaque appel. Le modèle lui-même ne « retient » rien. L'historique contient 4 messages : deux de l'utilisateur et deux de l'assistant.

{{% /expand %}}

## 2. Premier outil (30 min)

Un outil est une fonction Python décorée avec `@tool`. Sa **docstring** sert de description pour le modèle.

**À faire :** créez `ex2_premier_outil.py` avec un outil `prime_assurance(age, valeur_vehicule)` qui calcule une prime annuelle fictive :

- 8 % de la valeur du véhicule si le conducteur a moins de 25 ans ;
- 5 % sinon.

Ajoutez un `print` dans l'outil pour voir quand il est appelé. Donnez l'outil à l'agent, puis demandez : « Combien paierait un conducteur de 22 ans pour une voiture de 30 000 $ ? »

**Questions :**

- L'outil a-t-il été appelé ? Avec quels paramètres ?
- Le résultat est-il exact (30 000 × 8 % = 2 400 $) ?
- Remplacez la docstring par `"""Fait un calcul."""`. Que se passe-t-il ?

{{% expand "Corrigé de l'exercice 2" %}}

```python
from strands import Agent, tool

from modele import modele_local


@tool
def prime_assurance(age: int, valeur_vehicule: float) -> float:
    """Calcule la prime annuelle d'assurance auto, en dollars.

    Args:
        age: L'âge du conducteur, en années.
        valeur_vehicule: La valeur du véhicule, en dollars.
    """
    print(f"\n[outil appelé] prime_assurance(age={age}, valeur_vehicule={valeur_vehicule})")
    taux = 0.08 if age < 25 else 0.05
    return round(valeur_vehicule * taux, 2)


agent = Agent(
    model=modele_local(),
    tools=[prime_assurance],
    system_prompt="Tu es un conseiller en assurance. Réponds en français.",
)

agent("Combien paierait un conducteur de 22 ans pour une voiture de 30 000 $ ?")
```

**Résultat typique :**

```text
Tool #1: prime_assurance

[outil appelé] prime_assurance(age=22, valeur_vehicule=30000.0)
Un conducteur de 22 ans pour une voiture de valeur de 30 000 $ pourrait payer une prime annuelle d'assurance auto de 2400 $ selon les calculs.
```

**Réponses :** le modèle a extrait seul l'âge et la valeur de la phrase, puis appelé l'outil. Le montant est exact parce que c'est **Python** qui calcule, pas le modèle. Avec une docstring vague, le modèle ne sait plus à quoi sert l'outil : il risque de l'ignorer et d'inventer un montant.

{{% /expand %}}

## 3. Observer la boucle (25 min)

Une seule question peut déclencher plusieurs tours de boucle. Pour les voir, on va parcourir `agent.messages` après l'exécution.

Chaque message est un dictionnaire avec un `role` (`user` ou `assistant`) et une liste `content` de blocs. Un bloc peut contenir :

- `"text"` : du texte ;
- `"toolUse"` : une **demande d'outil** du modèle (`name` et `input`) ;
- `"toolResult"` : le **résultat** renvoyé par Strands.

**À faire :** créez `ex3_boucle.py`. Reprenez l'outil de l'exercice 2, passez `callback_handler=None` à l'agent pour qu'il n'affiche rien pendant l'exécution, puis demandez :

> « Calcule la prime pour ces deux clients, puis dis-moi lequel paie le plus : Julie, 19 ans, voiture de 20 000 $ ; Marc, 45 ans, voiture de 40 000 $. »

Ensuite, affichez chaque bloc de chaque message en indiquant son type.

**Questions :**

- Combien de fois l'outil a-t-il été appelé ? En un ou plusieurs tours ?
- Dans quel `role` se trouvent les résultats d'outil ? Pourquoi, selon vous ?
- Combien de fois le modèle a-t-il été appelé au total ?

{{% expand "Corrigé de l'exercice 3" %}}

```python
from strands import Agent, tool

from modele import modele_local


@tool
def prime_assurance(age: int, valeur_vehicule: float) -> float:
    """Calcule la prime annuelle d'assurance auto, en dollars.

    Args:
        age: L'âge du conducteur, en années.
        valeur_vehicule: La valeur du véhicule, en dollars.
    """
    taux = 0.08 if age < 25 else 0.05
    return round(valeur_vehicule * taux, 2)


agent = Agent(
    model=modele_local(),
    tools=[prime_assurance],
    system_prompt="Tu es un conseiller en assurance. Réponds en français.",
    callback_handler=None,
)

resultat = agent(
    "Calcule la prime pour ces deux clients, puis dis-moi lequel paie le plus : "
    "Julie, 19 ans, voiture de 20 000 $ ; Marc, 45 ans, voiture de 40 000 $."
)

for numero, message in enumerate(agent.messages, start=1):
    for bloc in message["content"]:
        if "toolUse" in bloc:
            print(f"{numero}. [{message['role']}] demande l'outil {bloc['toolUse']['name']} {bloc['toolUse']['input']}")
        elif "toolResult" in bloc:
            print(f"{numero}. [{message['role']}] résultat de l'outil : {bloc['toolResult']['content']}")
        elif "text" in bloc:
            print(f"{numero}. [{message['role']}] {bloc['text'][:120]}")

print(f"\nRéponse finale : {resultat}")
```

**Résultat typique :**

```text
1. [user] Calcule la prime pour ces deux clients, puis dis-moi lequel paie le plus : Julie, 19 ans, voiture de 20 000 $ ; Marc, 45
2. [assistant] demande l'outil prime_assurance {'age': 19, 'valeur_vehicule': 20000}
2. [assistant] demande l'outil prime_assurance {'age': 45, 'valeur_vehicule': 40000}
3. [user] résultat de l'outil : [{'text': '1600.0'}]
3. [user] résultat de l'outil : [{'text': '2000.0'}]
4. [assistant] Marc, 45 ans, paie la plus grande prime d'assurance auto. Julie paie 1600$, tandis que Marc paie 2000$.

Réponse finale : Marc, 45 ans, paie la plus grande prime d'assurance auto. Julie paie 1600$, tandis que Marc paie 2000$.
```

**Réponses :** l'outil a été appelé deux fois, **dans le même tour** : le modèle a demandé les deux calculs en parallèle (message 2). Les résultats sont placés dans un message `user`, parce que pour le modèle, tout ce qui ne vient pas de lui arrive « de l'extérieur ». Le modèle a été appelé **deux fois** : une fois pour demander les outils, une fois pour rédiger la réponse.

**Remarque :** avec `llama3.2:3b`, les deux appels d'outil étaient corrects, mais la réponse finale inventait des formules et des montants. L'historique permet justement de repérer ce genre d'erreur.

{{% /expand %}}

## 4. Outils fournis (20 min)

Strands fournit des outils prêts à l'emploi dans `strands.vended_tools`. L'outil `http_request` permet à l'agent de lire une page web.

**À faire :** créez `ex4_outils_fournis.py`. Donnez l'outil `http_request` à l'agent, puis demandez-lui :

> « Va lire https://pypi.org/pypi/strands-agents/json et dis-moi quelle est la dernière version de strands-agents. »

Ouvrez vous-même l'adresse dans votre navigateur et cherchez le champ `info.version`.

**Questions :**

- La réponse de l'agent est-elle exacte ? Est-elle claire ?
- La page JSON est très longue. Quel effet cela a-t-il sur un petit modèle ?
- Strands fournit aussi l'outil `shell`, qui exécute des commandes système. Pourquoi serait-il dangereux de le combiner avec `http_request` ? (Pensez à l'**injection de prompt**, section 10 des notes de cours.)

{{% expand "Corrigé de l'exercice 4" %}}

```python
from strands import Agent
from strands.vended_tools import http_request

from modele import modele_local

agent = Agent(
    model=modele_local(),
    tools=[http_request],
    system_prompt="Tu réponds en français, en trois phrases maximum.",
)

agent("Va lire https://pypi.org/pypi/strands-agents/json et dis-moi quelle est la dernière version de strands-agents.")
```

**Résultat typique (extrait) :**

```text
- The latest versions are 1.9.1 and 1.69.0.
- The package supports Python 3 and requires Python 3.10 or higher.
```

**Réponses :** l'agent a bien lu la page et trouvé la bonne version (1.69.0), mais il cite aussi une ancienne version (1.9.1), répond en anglais et ignore la limite de trois phrases. La page JSON contient des milliers de lignes, qui remplissent le contexte d'un petit modèle : il perd alors le fil de ses instructions. C'est une limite réelle des petits modèles locaux.

Combiner `http_request` et `shell` serait dangereux : une page web malveillante pourrait contenir une instruction cachée (« exécute `rm -rf ~` »). Le modèle la lirait comme du texte ordinaire et pourrait l'exécuter avec vos permissions.

{{% /expand %}}

## 5. MCP : votre propre serveur d'outils (30 min)

Avec MCP, les outils ne sont plus écrits **dans** l'agent : ils sont exposés par un **serveur** séparé, que n'importe quel agent compatible peut utiliser.

**À faire, partie A :** créez `ex5_serveur_mcp.py`, un serveur MCP qui expose un outil `statut_reclamation(numero)`. L'outil cherche une réclamation d'assurance fictive dans un dictionnaire et renvoie son type, son montant et son statut.

Utilisez la classe `MCPServer` du paquet `mcp` :

```python
from mcp.server.mcpserver import MCPServer

serveur = MCPServer("reclamations")

@serveur.tool()
def mon_outil(parametre: str) -> str:
    """Description de l'outil."""
    ...

if __name__ == "__main__":
    serveur.run()
```

> [!warning] Attention aux vieux tutoriels
> Avant la version 2 du paquet `mcp`, cette classe s'appelait `FastMCP` et s'importait depuis `mcp.server.fastmcp`. Beaucoup de tutoriels, et beaucoup de LLM, proposent encore l'ancien code, qui produit maintenant une erreur `ModuleNotFoundError`.

**À faire, partie B :** créez `ex5_client_mcp.py`, qui :

1. lance le serveur avec `MCPClient` et `stdio_client` (voir la section 7 des notes de cours) ;
2. affiche la liste des outils reçus ;
3. donne ces outils à un agent et lui demande : « Où en est la réclamation R-1003 ? »

**Questions :**

- Le client contient-il le code de l'outil ? Où s'exécute-t-il ?
- Que faudrait-il changer pour que ce même serveur soit utilisé par un agent écrit avec un autre SDK ?

{{% expand "Corrigé de l'exercice 5" %}}

**Le serveur (`ex5_serveur_mcp.py`) :**

```python
from mcp.server.mcpserver import MCPServer

serveur = MCPServer("reclamations")

RECLAMATIONS = {
    "R-1001": {"type": "auto", "montant": 4200, "statut": "ouverte"},
    "R-1002": {"type": "habitation", "montant": 15800, "statut": "fermée"},
    "R-1003": {"type": "auto", "montant": 950, "statut": "ouverte"},
}


@serveur.tool()
def statut_reclamation(numero: str) -> str:
    """Donne le type, le montant et le statut d'une réclamation d'assurance.

    Args:
        numero: Le numéro de la réclamation, par exemple R-1001.
    """
    reclamation = RECLAMATIONS.get(numero.upper())
    if reclamation is None:
        return f"Aucune réclamation trouvée pour {numero}."
    return f"{numero} : {reclamation['type']}, {reclamation['montant']} $, {reclamation['statut']}."


if __name__ == "__main__":
    serveur.run()
```

**Le client (`ex5_client_mcp.py`) :**

```python
from mcp import StdioServerParameters, stdio_client
from strands import Agent
from strands.tools.mcp import MCPClient

from modele import modele_local

client = MCPClient(
    lambda: stdio_client(StdioServerParameters(command="python", args=["ex5_serveur_mcp.py"]))
)

with client:
    outils = client.list_tools_sync()
    print(f"Outils reçus du serveur MCP : {[outil.tool_name for outil in outils]}\n")

    agent = Agent(
        model=modele_local(),
        tools=outils,
        system_prompt="Tu es un agent du service des réclamations. Réponds en français.",
    )
    agent("Où en est la réclamation R-1003 ?")
```

**Résultat typique :**

```text
Outils reçus du serveur MCP : ['statut_reclamation']

Tool #1: statut_reclamation
La réclamation R-1003 est en cours d'examen (ouverte). Elle concerne un accident de voiture et a un montant de 950 $.
```

**Réponses :** le client ne contient pas le code de l'outil. Il ne connaît que son nom et sa description, reçus du serveur. L'outil s'exécute **dans le processus du serveur**, que le client a lancé. Pour l'utiliser depuis un autre SDK compatible MCP, il n'y a **rien à changer** au serveur : c'est tout l'intérêt du standard.

Remarquez aussi que le modèle a ajouté « un accident de voiture », alors que l'outil disait seulement « auto ». C'est une petite hallucination.

{{% /expand %}}

## 6. Deux agents qui collaborent (25 min)

On applique le patron **Agents as Tools** : un agent **orchestrateur** discute avec le client, et délègue les calculs à un agent **spécialiste**.

**À faire :** créez `ex6_multi_agents.py` :

1. un agent `agent_calcul` qui possède l'outil `prime_assurance` et répond seulement avec le montant ;
2. un outil `specialiste_primes(question)` qui transmet la question à `agent_calcul` et renvoie sa réponse. Affichez ce qui passe entre les deux agents ;
3. un agent `orchestrateur` qui possède seulement l'outil `specialiste_primes`.

Demandez à l'orchestrateur : « Mon fils de 20 ans veut assurer une voiture de 18 000 $. Combien ça coûterait par mois ? »

**Questions :**

- Combien d'agents ont été appelés ? Combien d'appels au modèle au total ?
- L'orchestrateur sait-il qu'un autre agent travaille pour lui ?
- Dans ce cas précis, un seul agent aurait-il suffi ?

{{% expand "Corrigé de l'exercice 6" %}}

```python
from strands import Agent, tool

from modele import modele_local


@tool
def prime_assurance(age: int, valeur_vehicule: float) -> float:
    """Calcule la prime annuelle d'assurance auto, en dollars.

    Args:
        age: L'âge du conducteur, en années.
        valeur_vehicule: La valeur du véhicule, en dollars.
    """
    taux = 0.08 if age < 25 else 0.05
    return round(valeur_vehicule * taux, 2)


agent_calcul = Agent(
    model=modele_local(),
    tools=[prime_assurance],
    system_prompt="Tu calcules des primes d'assurance avec ton outil. Réponds seulement avec le montant.",
    callback_handler=None,
)


@tool
def specialiste_primes(question: str) -> str:
    """Calcule une prime d'assurance auto à partir d'une question en langage naturel.

    Args:
        question: La question complète, avec l'âge du conducteur et la valeur du véhicule.
    """
    print(f"\n[orchestrateur -> spécialiste] {question}")
    reponse = str(agent_calcul(question))
    print(f"[spécialiste -> orchestrateur] {reponse.strip()}\n")
    return reponse


orchestrateur = Agent(
    model=modele_local(),
    tools=[specialiste_primes],
    system_prompt=(
        "Tu es un conseiller en assurance qui répond en français. "
        "Pour tout calcul de prime, utilise l'outil specialiste_primes."
    ),
)

orchestrateur("Mon fils de 20 ans veut assurer une voiture de 18 000 $. Combien ça coûterait par mois ?")
```

**Résultat typique :**

```text
Tool #1: specialiste_primes

[orchestrateur -> spécialiste] Mon fils de 20 ans veut assurer une voiture de 18 000 $.
[spécialiste -> orchestrateur] La prime annuelle pour l'assurance de votre voiture serait de 1440 $.

La prime annuelle pour l'assurance de votre voiture serait de 1440 $. Pour connaître la prime mensuelle, nous devons diviser cette somme par 12.

Prime mensuelle : 1440 $ / 12 = 120 $
```

**Réponses :** deux agents ont travaillé, et le modèle a été appelé **quatre fois** : deux fois par agent (une demande d'outil, puis une réponse). L'orchestrateur ne voit qu'un outil nommé `specialiste_primes` : il ignore qu'un autre agent se cache derrière. Ici, **un seul agent aurait suffi** : il aurait fait le même calcul avec deux fois moins d'appels. Le patron multi-agent devient utile quand chaque spécialiste a ses propres outils et ses propres instructions, qui ne tiendraient pas bien dans un seul agent.

{{% /expand %}}

## 7. Réflexion (10 min)

Répondez en quelques phrases :

1. Dans quels exercices le modèle local s'est-il trompé ou a-t-il inventé une information ?
2. Qu'est-ce qui changerait si vous remplaciez `OllamaModel` par un modèle d'Amazon Bedrock : en qualité, en coût, en confidentialité des données ?
3. Une compagnie d'assurance veut un agent qui consulte les réclamations de ses clients. Quels outils lui donneriez-vous, et lesquels lui refuseriez-vous ?

{{% expand "Pistes de réponse" %}}

1. À l'exercice 4 (réponse en anglais, version inutile, consignes ignorées), à l'exercice 5 (« accident de voiture » inventé) et, avec `llama3.2:3b`, à l'exercice 3.
2. Un modèle de Bedrock appellerait les outils de façon plus fiable et suivrait mieux les consignes. Chaque appel serait facturé selon le nombre de jetons, et les données des clients quitteraient l'ordinateur pour les serveurs d'AWS. Le code de l'agent, lui, ne changerait presque pas.
3. Des outils **étroits** et en **lecture seule** : `statut_reclamation`, `historique_client`. Aucun outil général comme `shell`, `file_editor` ou `http_request` vers n'importe quelle adresse. Toute action irréversible (paiement, fermeture d'un dossier) devrait exiger une confirmation humaine.

{{% /expand %}}

## Nettoyage

```bash
docker compose down
```

Pour supprimer aussi le modèle téléchargé (environ 2 Go) :

```bash
docker compose down -v
```
