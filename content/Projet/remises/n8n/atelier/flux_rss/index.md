+++
title = "Partie 2 : Lire le flux RSS"
weight = 2
+++

## 2.1 Le nœud RSS Feed Trigger

Pour commencer, nous allons ajouter le nœud RSS Feed Trigger à notre workflow. Ce nœud permet de surveiller un flux RSS et de déclencher automatiquement le workflow lorsqu’un nouvel article est publié. Il faudra renseigner l’URL du flux RSS et définir la fréquence de vérification.

![Paramètres du RSS Feed Trigger](rss-trigger-parametres.png)

## 2.2 Lire les données (JSON)

Une fois le nœud exécuté, nous pouvons consulter les données récupérées au format JSON. Chaque article contient différentes informations, notamment son titre, son lien, sa date de publication et son contenu. Ces données seront utilisées dans les prochaines étapes de notre workflow.

![Sortie JSON du RSS Feed Trigger](rss-trigger-json.png)

## 2.3 Limiter le nombre d’articles

Nous allons ensuite ajouter le nœud Limit afin de limiter le nombre d’articles à traiter. Cela permet de réduire le nombre de requêtes envoyées au LLM et les ressources nécessaires à l’exécution du workflow.

![Paramètres du nœud Limit](limit-parametres.png)

![Workflow de la partie 2](workflow-partie2.png)

À la fin de cette partie, notre workflow devrait être capable de récupérer automatiquement les articles d’un flux RSS et de limiter le nombre d’articles transmis aux prochains nœuds.
