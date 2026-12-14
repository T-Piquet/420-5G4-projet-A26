+++
title = "Atelier"
weight = 3
+++

> [!note] Version de suivi
> Voici le plan de l'atelier. Les instructions détaillées, les captures d'écran et le corrigé suivront.

## Type d'atelier

Un laboratoire guidé en Python : l'étudiant construit un agent pas à pas, du plus simple au multi-agents.

- **Aucun compte AWS ni frais** : le LLM tourne localement avec **Ollama**, dans Docker.
- Le code est **le même** qu'avec Amazon Bedrock : seul l'objet modèle change.
- **Durée visée :** de 2 à 3 h pour un étudiant qui n'a jamais programmé d'agent.

## Environnement fourni

Le dossier `labo/` contient :

| Fichier | Rôle |
|---|---|
| `docker-compose.yml` | Démarre Ollama (le serveur du LLM local) et un poste de travail Python |
| `Dockerfile` | Le poste de travail : Python 3.12, `strands-agents[ollama]` et `mcp` |
| `premier_agent.py` | Le point de départ du premier exercice |

```bash
docker compose up -d --build
docker compose exec ollama ollama pull llama3.2:3b
docker compose exec poste python premier_agent.py
```

> [!warning] Matériel
> Le modèle `llama3.2:3b` pèse environ 2 Go et fonctionne sur le processeur, sans carte graphique, mais les réponses peuvent prendre quelques secondes. Un modèle plus petit, ou plus gros, peut être choisi selon la machine.

## Exercices prévus

| # | Exercice | Concepts touchés | Durée |
|---|---|---|---|
| 0 | **Installation** : démarrer l'environnement, télécharger le modèle, lancer `premier_agent.py` | Ollama, LLM local | 20 min |
| 1 | **Premier agent** : changer le *system prompt*, poser plusieurs questions, observer l'historique de la conversation | L'agent, le contexte | 20 min |
| 2 | **Premier outil** : écrire un outil `@tool` (par exemple, calculer une prime d'assurance fictive), puis voir le modèle décider de l'appeler | Les outils, la docstring comme description | 30 min |
| 3 | **Observer la boucle** : afficher chaque appel d'outil et son résultat, puis donner une tâche qui exige plusieurs appels | La boucle de l'agent | 25 min |
| 4 | **Outils fournis** : utiliser `http_request` pour lire une page web, puis discuter des risques d'un outil comme `shell` | Les outils intégrés, la sécurité | 20 min |
| 5 | **MCP** : écrire un petit serveur MCP en Python et brancher ses outils à l'agent avec `MCPClient` | Le Model Context Protocol | 30 min |
| 6 | **Multi-agents** : un agent « orchestrateur » qui utilise deux agents spécialisés comme outils (*Agents as Tools*) | Les systèmes multi-agents | 25 min |
| 7 | **Réflexion** : comparer les résultats avec un modèle plus gros, et discuter de ce qui changerait avec Amazon Bedrock (qualité, coût, confidentialité) | Les fournisseurs de modèles | 10 min |
| | | **Total** | **≈ 3 h** |

## Corrigé

Un corrigé complet (code de chaque exercice et exemples de résultats) sera fourni dans une section repliable à la fin de chaque exercice. Comme un LLM ne répond jamais exactement de la même façon, le corrigé montrera des résultats typiques plutôt qu'un résultat exact.
