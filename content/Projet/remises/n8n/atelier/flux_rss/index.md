+++
title = "Partie 2 : Lire le flux RSS"
weight = 2
+++

## 2.1 Le nœud RSS Read

Pour commencer, nous allons ajouter un déclencheur manuel (Manual Trigger), puis le nœud RSS Read à notre workflow. Ce nœud permet de lire les articles d’un flux RSS. Il faudra renseigner l’URL du flux RSS : `https://news.ycombinator.com/rss`. Le nœud RSS Feed Trigger permet aussi de déclencher automatiquement le workflow lorsqu’un nouvel article est publié, mais en test il ne retourne que l’article le plus récent.

![Paramètres du nœud RSS Read](rss-read-parametres.webp)

## 2.2 Lire les données (JSON)

Une fois le nœud exécuté, nous pouvons consulter les données récupérées au format JSON. Chaque article contient différentes informations, notamment son titre, son lien, sa date de publication et son contenu. Ces données seront utilisées dans les prochaines étapes de notre workflow.

![Sortie JSON du nœud RSS Read](rss-read-json.webp)

## 2.3 Limiter le nombre d’articles

Nous allons ensuite ajouter le nœud Limit afin de limiter le nombre d’articles à traiter. Cela permet de réduire le nombre de requêtes envoyées au LLM et les ressources nécessaires à l’exécution du workflow. Dans notre atelier, nous conserverons les 3 premiers articles (Max Items : `3`).

![Paramètres du nœud Limit](limit-parametres.webp)

![Workflow de la partie 2](workflow-partie2.webp)

À la fin de cette partie, notre workflow devrait être capable de récupérer automatiquement les articles d’un flux RSS et de limiter le nombre d’articles transmis aux prochains nœuds.
