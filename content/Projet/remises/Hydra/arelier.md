+++
title = "Atelier"
weight = 3
+++

Les exercices suivants permettent de mettre en pratique les pipelines de synthèse d'Hydra directement dans l'éditeur. Ils se réalisent en JavaScript.

### Prérequis

* **Vs Code**
* Installation d' **Hydra Live Code** (par `jdomizz`)
* Fichier **JavaScript**

![extention de jdomizz](../../../../images/extension.png)

### Objectif d'atelier

L'objectif de cet atelier est d'apprendre à :

* passer d'une composition statique ou en boucle à un système réactif en temps réel;
* relier des entrées externes à un pipeline graphique existant afin de valider ses choix.

___

### Atelier 1 - Testage

Afficher `osc( frequency, sync, offset )` sur `o0` avec un mouvement lent et un affichage coloré.

{{% expand title="Exemple d'affichage : " %}} 

![atelier 1](../../../../images/atelier1.gif)

{{% /expand %}}

___

### Atelier 2 — Exploration de texture et couleur

Afficher `noise(scale, speed)` sur `o0` dans une couleur de votre choix *autre que le rouge, le vert ou le bleu* avec la fonction `.color(red, green, blue)`.

> [!info]
> Utilise la fonction `.color(red,  green, blue)`

{{% expand title="Exemple d'affichage : " %}} 

![atelier 2](../../../../images/atelier2.gif)

{{% /expand %}}

___

### Atelier 3 - 