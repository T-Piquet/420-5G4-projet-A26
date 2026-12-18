+++
title = "Ajouter de l'IA"
weight = 2
+++

## 4.1 Les trois niveaux d’automatisation

Il existe trois niveaux d’automatisation qui se distinguent principalement par le niveau d’autonomie accordé à l’intelligence artificielle dans l’exécution des tâches.

- Classique : exécute des tâches selon des règles et des étapes prédéfinies, sans intelligence artificielle.
- Assistée par l’IA : intègre un modèle de langage pour réaliser certaines tâches dans un processus prédéfini.
- Agentique : permet à l’intelligence artificielle de déterminer elle-même les actions à effectuer et les outils à utiliser pour atteindre un objectif.

## 4.2 Le nœud AI Agent et ses outils

Le nœud AI Agent permet de connecter un modèle de langage à différents outils que celui-ci peut utiliser selon la tâche à réaliser. Contrairement au nœud AI Agent, le Basic LLM Chain exécute une consigne précise sans avoir à déterminer les prochaines actions. C’est ce deuxième nœud que nous utiliserons dans notre atelier.

![Basic LLM Chain connecté à un modèle Ollama](basic-llm-chain.webp)

## 4.3 Consignes et prompts

Le prompt représente l’ensemble des consignes transmises au modèle de langage. Dans n8n, il peut contenir du texte fixe ou des données dynamiques provenant des nœuds précédents. Il est également possible d’utiliser un System Prompt pour définir des règles générales et d’ajouter des exemples pour orienter les réponses. Ces consignes peuvent aussi être structurées dans des fichiers Markdown (.md), dont le contenu est ensuite transmis au modèle.

## 4.4 Format de sortie : le Structured Output Parser

Le Structured Output Parser permet de définir la structure dans laquelle le LLM doit retourner sa réponse en utilisant un JSON Schema. Cela facilite l’exploitation des données par les nœuds suivants. Dans notre atelier, cette fonctionnalité permettra de récupérer une note et un résumé, puis de filtrer les articles selon leur note.

![Structured Output Parser avec un exemple JSON](structured-output-parser.webp)

## 4.5 LLM local ou cloud

Un LLM local s’exécute directement sur notre machine, tandis qu’un LLM cloud utilise les ressources de serveurs distants. L’exécution locale permet de garder le contrôle sur ses données, mais nécessite davantage de ressources matérielles. Lors de nos tests, DeepSeek V4.1 Flash s’est montré particulièrement rapide en utilisant le cloud, tandis que le premier lancement de Llama 3.2 en local a pris environ 70 secondes, notamment en raison du chargement du modèle. Dans notre atelier, nous utiliserons le nœud Ollama Chat Model pour connecter n8n à notre modèle local.

## Sources

- [Building effective agents (Anthropic)](https://www.anthropic.com/engineering/building-effective-agents)
- [AI Agent node](https://docs.n8n.io/integrations/builtin/cluster-nodes/root-nodes/n8n-nodes-langchain.agent)
- [Basic LLM Chain node](https://docs.n8n.io/integrations/builtin/cluster-nodes/root-nodes/n8n-nodes-langchain.chainllm)
- [Structured Output Parser node](https://docs.n8n.io/integrations/builtin/cluster-nodes/sub-nodes/n8n-nodes-langchain.outputparserstructured)
- [Ollama Chat Model node](https://docs.n8n.io/integrations/builtin/cluster-nodes/sub-nodes/n8n-nodes-langchain.lmchatollama)
- [Documentation d'Ollama](https://docs.ollama.com/)
- [Ollama Cloud](https://docs.ollama.com/cloud)
- [Notes de cours Llm agentique (420-5G4)](https://coursinfo.ca/420-5G4/cours/machine_learning/llmagentique/index.html)
