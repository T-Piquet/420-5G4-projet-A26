+++
title = "Les concepts de base"
weight = 1
+++

## 3.1 Workflows, nœuds et déclencheurs

Un workflow est un ensemble de nœuds reliés entre eux dans le but d’automatiser un processus. Le déclencheur permet de démarrer le workflow, tandis que les autres nœuds exécutent des tâches spécifiques. Dans le cadre de notre atelier, nous utiliserons différents nœuds pour récupérer des articles RSS, filtrer les données et envoyer des courriels.

![Exemple de workflow dans n8n](workflow.webp)

## 3.2 Les données entre les nœuds (JSON)

Dans n8n, les données sont transmises entre les nœuds sous forme de tableaux d’objets JSON. Chaque élément peut être traité individuellement par les différents nœuds. Il est également possible de récupérer une donnée précise à l’aide d’une expression comme `{{ $json.title }}`.

![Données JSON et expressions dans n8n](donnees-json.webp)

## 3.3 Sans n8n : la même chose en Python et JSON

Il est possible de réaliser le même processus en Python en utilisant différentes bibliothèques pour récupérer les articles RSS, communiquer avec Ollama et envoyer des courriels. Cependant, cela nécessite de gérer manuellement la planification, les erreurs et les identifiants de connexion. L’avantage de n8n est qu’il intègre déjà des fonctionnalités permettant de gérer ces différents aspects.

## Sources

- [Understand n8n's data structure](https://docs.n8n.io/build/work-with-data/understand-n8ns-data-structure)
- [Using the Code node](https://docs.n8n.io/build/code-in-n8n/using-the-code-node)
- [Understand workflows](https://docs.n8n.io/build/understand-workflows)
- [Node types](https://docs.n8n.io/integrations/builtin/node-types)
- [feedparser](https://feedparser.readthedocs.io/en/latest/)
- [API d'Ollama : /api/generate](https://docs.ollama.com/api/generate)
- [smtplib (Python)](https://docs.python.org/3/library/smtplib.html)
- [Create and edit credentials](https://docs.n8n.io/build/understand-workflows/create-and-edit-credentials)
- [Handle errors gracefully](https://docs.n8n.io/build/flow-logic/handle-errors-gracefully)
- [Schedule Trigger](https://docs.n8n.io/integrations/builtin/core-nodes/n8n-nodes-base.scheduletrigger)
