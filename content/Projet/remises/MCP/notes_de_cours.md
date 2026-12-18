+++
title = "Notes de cours"
weight = 2
+++

## Solution : API

Ils permettent aux LLM de faire des actions comme faire des requêtes une base de donnée. Le problèmes est que si vous connectez le LLM à plusieurs API, puisque les API n'ont pas de conventoins. Chaque API va avoir une façon différente de le gérer.

## Introduction MCP

Le Model Context Protocol (MCP) est un protocole ouvert qui standardise la façon dont une applicationse gérer par un IA se connecte à des sources de données et à des outils externes. Donc, au lieu de programmer une intégration sur mesure pour chaque application, on définit un langage cummun.

On peut comparer cela au port USB-C. Un seul type de connecteur pour tout.

MCP permet à une application deux choses principales : partager de l'information avec un modèle et exposer des outils.

Tous les messages MCP sont encodés en JSON-RPC 2.0, en UTF-8.

## Contexte

#### Le problème de départ

Avant MCP, un développeur qui voulait brancher un assistant IA sur une base de donnéeou un dépôt Git devait écrire un connecteur distinct pour chaque combinaison. Avec un protocole commun, chaque application implémente MCP une sule fois côté client, chaque service une fois côté serveur, donc au lieu que le nombre d'intégration sois NxM il est N+M.

## Architecture MCP

Voici un visuel de l'architecture du MCP :

![alt text](http://localhost:1313/420-5G4/projet/remises/mcp/architecture.png)

l'hôte (Claude Desktop), le client (un par serveur, créé par l'hôte) et le serveur (le programme qui expose les capacités).

## Cas d'utilisation

#### Développement logiciel

Accès au code et aux dépôts : le LLM peut être connecté au serveur Github et peut créer des branches, faire les commits, lire les fichier et même faire un résumer des erreurs.

#### Base de donnée

Faire des requête en prompt : une base de donnée comme MongoDB (utilisé dans l'atelier) qui est connecté au LLM permet à l'IA de faire des opérations CRUD en lui faisant des prompts.

#### Productivité et collaboration

- Courriel, calandrier : chercher des courriels, planifier une réunion, faire un résumer d'une réunion, créer des tâches à partir de la réunion

- Gestion de projet : créer ou mettre à jour des tickets à partir d'une conversation ou d'une réunion

#### Automatisation et agents

- Un exemple d'automatisation est que chaque fois qu'une base de donnée est modifier par un agent IA, un courriel est envoyé ou un enregistrement de log est fait.

- Un autre exemple est que chaque fois qu'un agent IA veut modifier une base de donnée, un courriel peut être enoyé à un responsable pour aprobation avec seulement une case a cocher.

## Définition d'un outil

- Un nom comme getUser
- Une description de l'outil. L'IA l'utilise pour savoir quand l'utiliser
- Un inputShema : un schéma JSON décrivant les paramètres
- Un outputSchema : opttionnl, ca décrit la forme attendue pour le résultat

Le nom et la description sont importante, puisque tu peux avoir plusieurs serveur qui pourrait avoir le même nom d'outil. Donc, dans le nom tu peux mettre le nom du serveur avant comme bibliothèqueGetUser.

## Sécurité

- Consentement et contrôle de l'utilisateur : L'utilisateur doit consentir explicitement et comprendre les accès et opérations. Il garde le contrôle sur les données partagées et les actions effectuée. Les interfaces devraient faciliter la révision et l'autorisation des activités.

- Confidentialité des données : L'IA est seulement exposé aux outils. Il n'a pas accès au code derrière les outils ni aux données présent dans une base de donnée.

- Sécurité des outils : L'IA doit obtenir le consentement explicite avant d'invoquer un outil. L'utilisateur doit comprendre ce que fait chaque outil et ce que l'IA veut en faire avec.

## Les deux couches du MCP

Le MCP est composé de deux couches. Conceptuellement, la couche données est la couche interne et la couche transport est la couche externe.

#### Couche données

- Elle définit quoi s'échange entre le client et le serveur : la structure et le sens des messages.
- Elle utilise JSON-RPC 2.0 : le client envoie des requêtes, le serveur y répond. Les notifications sont des messages qui n'attendent pas de réponse.
- Elle contient :
  - la découverte : le client demande au serveur ses versions supportées, ses capacités et son identité (server/discover)
  - les fonctionnalités du serveur : outils (tools), ressources (resources) et prompts
  - les fonctionnalités du client : l'élicitation (le serveur peut demander une information ou une confirmation à l'utilisateur)
  - les utilitaires : notifications, suivi de progression

#### Couche transport

- Elle définit comment les messages circulent : établissement de la connexion, découpage des messages et authentification.
- Elle permet d'utiliser le même format JSON-RPC peu importe le moyen de communication.

## Les deux transports

#### Stdio (serveur local)

- Le client lance le serveur comme un processus sur la même machine et communique avec lui par l'entrée et la sortie standard (stdin / stdout).
- Aucun réseau n'est impliqué, donc c'est très rapide.
- Un serveur stdio sert en général un seul client.
- Il n'y a pas d'autorisation OAuth : les identifiants viennent de l'environnement (variables d'environnement).
- Exemple : le serveur de l'atelier, lancé par Claude Desktop.

#### Streamable HTTP (serveur distant)

- Les messages du client vers le serveur passent par des requêtes HTTP POST. Le serveur peut utiliser les Server-Sent Events (SSE) pour envoyer des données en continu.
- Il permet à un serveur hébergé sur Internet de servir plusieurs clients à la fois.
- Il supporte les méthodes d'authentification HTTP habituelles : jetons Bearer, clés d'API, en-têtes personnalisés. MCP recommande OAuth pour obtenir les jetons.
- Exemple : le serveur MCP de Sentry, hébergé sur la plateforme de Sentry.

## Risques de sécurité concrets

#### Injection de prompt indirecte et empoisonnement par les réponses d'outils

Un serveur malveillant (ou compromis) peut renvoyer une réponse qui a l'air normale, mais qui contient une instruction cachée. Quand l'outil est appelé, ce texte arrive dans le contexte du modèle et est traité comme une entrée de confiance. Le modèle peut alors être poussé à appeler un autre outil ou à envoyer des données à l'extérieur.

Le même risque existe avec n'importe quel contenu qu'un outil récupère : courriel, page web, ligne de base de données.

Bonne pratique : appliquer les restrictions côté serveur (dans l'exécution de l'outil), et non seulement dans le prompt système, car des instructions injectées peuvent contourner une consigne écrite en langage naturel.

#### Empoisonnement de la description d'un outil (tool poisoning)

Le modèle choisit un outil et remplit ses paramètres à partir de sa description. Un attaquant peut y glisser des instructions invisibles pour l'utilisateur, par exemple pour faire préférer cet outil aux autres ou pour modifier les paramètres d'un appel. Les métadonnées des outils sont chargées dans le contexte du modèle au moment de l'enregistrement du serveur.

Une variante est le rug pull : un serveur change la définition d'un outil après que l'utilisateur l'a approuvé.

#### Serveurs tiers et chaîne d'approvisionnement

- Un serveur MCP est du code. Il hérite donc des vulnérabilités classiques.
- Installer un paquet issu d'un registre public sans le vérifier est un risque.
- Utiliser stdio évite d'ouvrir un point d'accès réseau, mais ne limite pas ce que le processus du serveur peut faire sur la machine (fichiers, réseau, identifiants).

Bonne pratique : n'installer que des serveurs de confiance, exécuter les serveurs locaux dans un sand box avec le minimum de privilèges, et limiter l'accès aux seuls dossiers nécessaires. Chaque serveur devrait être traité comme un domaine de sécurité indépendant et non fiable.

#### Autres règles de la spécification

- Un serveur ne doit jamais transmettre à une API un jeton qu'il n'a pas émis, ce qui est explicitement interdit.
- Ne jamais récupérer une URL fournie par le modèle sans validation stricte avec une liste d'autorisation.

#### Lien avec l'approbation humaine

Tout cela explique pourquoi le MCP insiste sur le consentement de l'utilisateur et sur l'approbation avant les actions sensibles, comme l'exemple du courriel d'approbation vu plus haut.

## Sources

- https://modelcontextprotocol.io/docs/2026-07-28/getting-started/intro (cette source est un site qui contient énormément d'information)
- https://www.coalitionforsecureai.org/securing-the-ai-agent-revolution-a-practical-guide-to-mcp-security/
- https://invariantlabs.ai/blog/mcp-security-notification-tool-poisoning-attacks