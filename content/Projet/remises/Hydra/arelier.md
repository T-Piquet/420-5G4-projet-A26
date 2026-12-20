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

### Atelier 3 - Plusieurs Affichages

En utilisant les ateliers précédents ou d'autres réglages, affichez deux `osc()` (ou même quatre) différents en même temps sur deux tampons (`o0` et `o1`) avec `render()`.

{{% expand title="Exemple d'affichage : " %}} 

L'exemple utilise `osc(o0)`et `osc(o2)`.

![atelier 3](../../../../images/atelier3.gif)

{{% /expand %}}

___

### Atelier 4 - Mélanger des textures

En utilisant l'atelier 1 et l'atelier 2, combinez-les directement dans la même chaîne.

> [!info]
> Il y a plusieurs fonction pour mélangerdes textures :
> * `.blend(texture, amount)`;
> * ` .mult(texture, amount)`;
> * d'autres


{{% expand title="Exemple d'affichage : " %}} 

![atelier 4](../../../../images/atelier4.gif)

{{% /expand %}}

___

### Atelier 5 - Illustion d'optique

Créez une illusion d'optique (ex. mouvement continu) en combinant des motifs géométriques (`osc()`, `voronoi()`, `shape()`) avec des transformations (`.rotate()`,` .scale()`, `.scroll()`, `kaleid()`)


{{% expand title="Exemple d'affichage : " %}} 

Dans ce exemple, j'utilise `.modulateRotate() `, `.pixelate()` et `.colorama()`.

![atelier 5](../../../../images/atelier5.gif)

{{% /expand %}}

___

### Atelier 6 - Caméra

Activez votre webcam avec `s0.initCam()`, puis affichez-la avec `src(s0)` en y appliquant deux transformations visuelles.

> [!info]
> * Utilisez la version web de Hydra ([hydra.ojack.xyz](https://hydra.ojack.xyz/?sketch_id=example_11)) pour utiliser la webcam.
> * Autorisez l'accès à la caméra lorsque votre navigateur vous le demande.


> [!warning]
> Si l'audio ne marche pas et que vous avez donné accès à la caméra, rafraîchissez la page.

{{% expand title="Exemple d'affichage : " %}} 

![atelier 6](../../../../images/atelier6.png)

{{% /expand %}}

___

### Atelier 7 - Intéraction avec la souris

Créez une composition Hydra qui réagit aux déplacements de la souris en utilisant `()=> mouse.x *` et `() => mouse.y *` dans au moins deux transformations.

{{% expand title="Exemple d'affichage : " %}} 

![atelier 7](../../../../images/atelier7.gif)

{{% /expand %}}

___

### Atelier 8 - Audio

Faites réagir un oscillateur (`osc()`) à votre microphone en modulant sa forme avec `noise()` et `a.fft[0]`, puis envoyez le résultat vers `o0`.

> [!info]
> * Utilisez la version web de Hydra ([hydra.ojack.xyz](https://hydra.ojack.xyz/?sketch_id=example_11)) pour utiliser la webcam.
> * Autorisez l'accès au micropphone lorsque votre navigateur vous le demande.
> Pistes :
> * Enveloppez `a.fft[0]` dans une focntion fléchée.
> * Utilisez `a.show()` pendant vos tests pour vérifier que le son est bien capté.

> [!warning]
> Si l'audio ne marche pas et que vous avez donné accès au microphone, rafraîchissez la page.

{{% expand title="Exemple d'affichage : " %}} 

![atelier 8](../../../../images/atelier8.gif)

{{% /expand %}}

___

## Corrections

Voici le liens de corrections pour les ateliers : 

https://github.com/thienkim26/420-5G4-projet-hydra-atelier.git