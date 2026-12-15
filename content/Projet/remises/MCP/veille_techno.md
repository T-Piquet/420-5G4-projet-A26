+++
title = "Veille technologique - MCP"
weight = 1
+++

## 1. Premier prompt et LLM utilisé

Le LLM interrogé est Copilot de Microsoft.

> [!info] Question
> Peux tu m'expliquez en détails ce que MCP est.


> [!info] Réponse
> Définition de MCP
>
> MCP (Model Context Protocol) est un protocole ouvert conçu pour permettre à une application utilisant un modèle de langage (LLM) de communiquer de façon standardisée avec des outils, des sources de données et des services externes.
>
> La meilleure façon de le comprendre est la suivante :
>
> MCP est à l'IA ce que l'USB est aux périphériques.
>
> Avant l'USB, chaque imprimante ou périphérique avait souvent son propre connecteur. Avec l'USB, un standard unique est apparu.
>
> MCP tente de faire la même chose pour les IA.
>
> Quel problème MCP résout-il ?
>
> Prenons une IA seule.
>
> Elle sait :
>
> comprendre du texte ;
> raisonner ;
> rédiger des réponses.
>
> Mais elle ne connaît pas :
>
> les fichiers sur ton ordinateur ;
> le contenu d'une base de données ;
> les API de tes applications ;
> les outils que tu as développés.
>
> Pour accéder à ces ressources, il faut une connexion entre l'IA et ces systèmes.
>
> Historiquement, chaque intégration devait être développée séparément.
>
> MCP crée un langage commun permettant à une IA de découvrir et d'utiliser des ressources externes sans avoir à réinventer l'intégration à chaque fois.
>
> L'architecture MCP
>
> La documentation officielle décrit une architecture comportant trois rôles principaux : Host, Client et Server.
>
> 1. Le Host
>
> Le Host est l'application principale qui contient l'IA.
>
> Exemples possibles :
>
> un IDE
> une application de chat IA
> un assistant intégré à un logiciel
>
> Le Host :
>
> gère les connexions ;
> applique les règles de sécurité ;
> décide quels serveurs peuvent être utilisés ;
> coordonne les échanges avec le modèle d'IA.
> 2. Le Client
>
> Le Client est un composant intermédiaire.
>
> Son rôle est essentiellement de parler le protocole MCP.
>
> Il :
>
> envoie des requêtes ;
> reçoit les réponses ;
> négocie les capacités supportées ;
> communique avec un serveur MCP spécifique.
>
> Selon la documentation actuelle, un client communique avec un seul serveur à > la fois.
>
> 3. Le Server
>
> Le serveur MCP expose des capacités à l'IA.
>
> Il peut fournir :
>
> des outils ;
> des données ;
> des modèles de prompts.
>
> Un serveur peut être connecté à :
>
> un système de fichiers ;
> une base de données ;
> GitHub ;
> une API Web ;
> un ERP ;
> pratiquement n'importe quel service.
> Les trois concepts les plus importants
>
> La documentation officielle identifie trois grandes catégories offertes par les serveurs MCP.
>
> 1. Resources
>
> Les Resources correspondent à des données ou du contexte.
>
> Exemples :
>
> un fichier ;
> une page de documentation ;
> un enregistrement de base de données ;
> un rapport.
>
> L'IA peut lire cette information pour enrichir sa compréhension.
>
> 2. Tools
>
> Les Tools sont des actions exécutables.
>
> Exemples :
>
> créer un billet ;
> lancer une compilation ;
> envoyer un message ;
> effectuer une requête SQL.
>
> La différence importante est qu'un outil ne fournit pas seulement des informations :
>
> il agit sur quelque chose.
>
> 3. Prompts
>
> Les Prompts sont des modèles réutilisables.
>
> Ils permettent de fournir à l'IA des workflows ou des instructions structurées déjà préparées.
>
> Comment se déroule une conversation MCP ?
>
> Imaginons qu'une IA doit répondre à une question nécessitant une base de données.
>
> Étape 1
>
> L'utilisateur pose sa question.
>
> Étape 2
>
> Le modèle comprend qu'il lui manque une information.
>
> Étape 3
>
> Le Host détecte qu'un serveur MCP possède possiblement cette information.
>
> Étape 4
>
> Une requête MCP est envoyée.
>
> Étape 5
>
> Le serveur exécute l'action ou récupère les données.
>
> Étape 6
>
> Le résultat revient au modèle.
>
> Étape 7
>
> Le modèle utilise ce résultat pour produire sa réponse.
>
> Tout cela peut se produire en quelques fractions de seconde.
>
> Comment les messages sont-ils échangés ?
>
> La spécification MCP repose sur JSON-RPC 2.0.
>
> Autrement dit, les communications sont des messages JSON structurés.
>
> Un client peut envoyer une requête :
> ```json
> {
  >"jsonrpc": "2.0",
  >"id": 1,
  >"method": "outil"
> }
> ```
> Le serveur répond ensuite avec un résultat ou une erreur.
>
> Tu n'as pas forcément besoin d'utiliser JSON-RPC directement, mais c'est ce qui se passe sous le capot.
>
> Pourquoi MCP est devenu populaire ?
>
> Parce qu'il apporte trois avantages majeurs.
>
> Standardisation
>
> Un même protocole peut être utilisé par de nombreux modèles et applications.
>
> Réutilisation
>
> Une fois un serveur MCP créé, plusieurs applications IA peuvent théoriquement l'utiliser.
>
> Modularité
>
> On peut ajouter ou retirer des serveurs sans modifier entièrement l'application.
>
> Une analogie utile
>
> Imagine un mécanicien.
>
> Le mécanicien = le modèle de langage.
>
> Les outils du garage = les serveurs MCP.
>
> Avant MCP :
>
> chaque outil nécessitait une façon différente de l'utiliser.
>
> Avec MCP :
>
> tous les outils sont rangés dans le même coffre ;
> ils ont tous un mode d'utilisation standard ;
> le mécanicien peut découvrir et employer le bon outil plus facilement.
> Ce qu'il faut retenir
>
> Si tu devais résumer MCP en une seule phrase :
>
> MCP est un protocole standard qui permet à une IA d'accéder à des données et d'exécuter des actions à travers des serveurs externes, sans que chaque intégration doive être développée différemment.
>
> Le point le plus important à comprendre est que MCP n'est pas une IA, ni une base de données, ni un langage de programmation. C'est simplement le protocole qui définit comment une IA et des outils externes communiquent entre eux.

## Analyse de la réponse

La réponse me semble claire et complète. Le problème avec les moteurs de recherche est qu'il faut que tu sache ce que tu recherche, mais tu ne connais rien au sujet. En d'autre terme, tu ne sais pas ce que tu ne sais pas. Donc, normalement pour moi, la prochaine source serait youtube, puisque les vidéos sont faient par des gens qui s'y connaissent dans le sujet.

Le LLM utilise des sources fiables : 
- https://github.com/modelcontextprotocol/modelcontextprotocol/blob/main/docs/specification/2026-07-28/index.mdx
- https://modelcontextprotocol.io/specification/2026-07-28

IBM a une très bonne page qui contient beaucoup d'information sur MCP : https://www.ibm.com/fr-fr/think/topics/model-context-protocol

## Source youtube

Cette vidéo explique en détails ce qu'est un MCP : https://www.youtube.com/watch?v=Y9wcehFUQIo


Cette vidéo explique comment faire un serveur MCP local avec claude. Elle a servie pour la création de l'atelier : https://www.youtube.com/watch?v=-8k9lGpGQ6g