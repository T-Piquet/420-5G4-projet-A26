+++
title = "Notes de cours"
weight = 2
+++

# Hydra

## Introduction

### Live Coding

Le **live coding** consiste à écrire, modifier et exécuter du code **en temps réel**, souvent devant d'autres personnes, pendant que le résultat est déjà en train de tourner ou de jouer. Par exemple, lors d'un entretien d'embauche, une entreprise peut demander à un candidat de coder en direct pour voir si la personne correspond au profil recherché.

#### Types

Le *live coding* ne se limite pas seulement au recrutement en entreprise. Il peut aussi être utilisé pour la création artistique en temps réel, comme la *musique algorithmique*, les *arts visuels* et l'*audiovisuel*. C'est la rencontre entre un programmeur et un artiste passionné par la création visuelle en direct (ou en ligne).

**Le *live coding* graphique** est le sujet qui va nous intéresser ici.

Il s'agit d'écrire et de modifier du code en temps réel pour générer et animer de l'art visuel, à l'aide de formes 2D, de géométries 3D, de *shaders* ou d'effets visuels. C'est une approche qui permet de voir immédiatement l'impact de chaque ligne de code sur l'image à l'écran.

> Voici un exemple par Rangga Purnama Aji :

![Image du live coding graphics](../../../../images/hydraEx.png)

## Hydra

Hydra est un outil permettant de coder des graphiques en direct.

### Qu'est-ce que Hydra ?

Olivia Jack est la créatrice de cet environnement de *live coding*, pour lequel elle s'est inspirée de la synthèse modulaire analogique.
Hydra est un synthétiseur vidéo *live coding* qui s'exécute directement dans un navigateur. Il est écrit en JavaScript et compilé vers WebGL.

> Voici une image du Sandin Image Processor (synthèse modulaire analogique) dont Olivia Jack s'est inspirée :

![Image du Sandin Image Processor](../../../../images/SIP.jpg)

La synthèse modulaire analogique repose sur un synthétiseur vidéo inventé par Dan Sandin.
Il capte des signaux vidéo, les mélange et les modifie de manière similaire au synthétiseur Moog (qui façonne des ondes sonores reliées par des câbles de brassage). À l'aide de câbles de brassage, on connecte différents modules séparés afin de produire en temps réel une vidéo aux effets complexes. Dans Hydra, cette connexion entre les fonctions en JavaScript se fait simplement en enchaînant des appels de méthodes avec des points (`.`).

## Comment ça fonctionne ?

### Custom GLSL

En arrière-plan, Hydra s'appuie sur _GLSL_, un langage conçu pour programmer directement la carte graphique via _WebGL_. Chaque fonction JavaScript appelée dans Hydra représente en réalité un petit morceau de *fragment shader* appartenant à l'une de ces quatre familles :

* `src` : génération ou importation d'une source visuelle.
* `coord` : transformation géométrique des coordonnées.
* `combine` : fusion ou mélange de couleurs entre deux signaux.
* `combineCoord` : modulation des coordonnées d'un signal par un autre.

Au moment de l'exécution, Hydra fusionne toutes les fonctions chaînées selon leur catégorie afin de produire un seul programme GLSL exécuté pixel par pixel sur le GPU. Vous pouvez inspecter le code GLSL exact de chaque fonction dans le fichier [glsl-functions.js](https://github.com/hydra-synth/hydra-synth/blob/main/src/glsl/glsl-functions.js) du code source de Hydra.

### setFunction

Grâce à la fonction `setFunction` de l'API `hydra-synth`, il est possible de créer et d'enregistrer ses propres fonctions GLSL à la volée pour les intégrer directement dans les chaînes d'effets de Hydra :

* `name` : définit le nom sous lequel la fonction sera appelée en JS.
* `type` : détermine le rôle de la fonction dans le *shader* (`src` pour une source, `color` pour la couleur, `coord` pour la géométrie, `combine` pour la fusion et `combineCoord` pour la modulation).
* `inputs` : liste les paramètres d'entrée sous forme d'objets (`name`, `type`, `default`), lesquels sont automatiquement convertis en arguments pour la fonction GLSL finale.
* `glsl` : contient le bloc de code GLSL correspondant au traitement graphique de la fonction.

## Pipelines de synthèse d'Hydra

* [Textures](#textures)
* [Geometry](#geometry)
* Modulation
* Colors
* Layers
* Arithmetic
* Motions
* Feedback
* Custom GLSL

### [Textures](#textures)

#### Oscillator

`ocs(freq, sync, offset)` est l'une des sources de base permettant de créer de la texture. Son premier argument, *freq*, contrôle la densité des bandes (par simplicité, on utilise souvent des entiers naturels, par exemple `osc(40,0)`). Le deuxième, *sync*, règle la vitesse de défilement : comme il est multipliépar `time` et  `freq`, plus la fréquence est élevée, pls le défilement sera rapide même si *sync* reste inchangé. Enfin, le troisième paramètre, *offset*, varie de 0 à PI*2 et applique un décalage de phase qui introduit et fait évoluer la couleur dans le motif.

D'autres types de texture : Noise; Voronoi.

> Voici une image d'un tampon de sortie : `(o0)`

![Image d'un exemple de oscillator](../../../../images/oscillator.gif)

D'autres fonctions utilisées pour travailler les textures sont `thresh()`, `posterize(bins, gamma)` et `pixelate()`

La fonction `render()` permet d'afficher les quatres tampons de sortie : `o0` en haut à gauche, `o1` en bas à gauche, `o2` en haut à droite et `o3` en bas à droite.

* `.kaleid(nSides)` : Effet Kaléiscope effect avec répétition `nSides`

#### Noise

`noise(scale, offset)`

Tout comme `osc()`, la fonction `noise(scale, offset)` fait partie des sources fondamentales de Hydra : elle produit une texture visuelle basée sur une variante du bruit de Perlin (Perlin Noise).

#### Voronoi

`voronoi(scale, speed, blending)` est une source pour générer un diagramme de Voronoi.

![Image d'un exemple de noise et de voronoi](../../../../images/novo.png)

### [Geometry](#geometry)

#### Formes (shapes)

`shape(sides, radius, smoothing)` génère un polygon dont le nombre de côtés est défini par *sides*. *radius* modifie la taille de la forme. *smoothing* définit le dégradé de la forme, où 1 pour des contours flous et proche de 0 pour des contours nets.

> Voici un exemple de shapes

![Image d'un exemple de shapes](../../../../images/shapes.png)

> La répétition :

`.scale(amount, xMult, yMult)`

`.repeat(repeatX, repeatY, offsetX, offsetY)`

![Image d'un exemple de repeat](../../../../images/repeat.png)

## Sources

- https://hydra.ojack.xyz/hydra-docs/#/
- https://hydra.ojack.xyz/hydra-docs-v2/
- https://hydra.ojack.xyz/functions/#functions/initVideo/0