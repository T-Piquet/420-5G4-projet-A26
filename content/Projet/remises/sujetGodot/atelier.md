+++
title = "Atelier Godot: Pacman"
weight = 3
+++

### Objectif
**Créer un jeu Pacman avec Godot**

Nous allons utiliser le tutoriel de CyberPotato sur Youtube pour l'atelier: https://www.youtube.com/watch?v=CncJvOEM3OA

### Étape 1 Installation Godot et Setup.

Voici le lien pour télécharger Godot sur Windows: https://godotengine.org/download/windows/

Si vous etes sur Linux, utilisez ce lien plutot: https://godotengine.org/download/linux/

Ensuite, extraire le fichier .zip et executer le fichier *Godot_v4.7.2-stable_win64.exe*

Cliquez sur "Créer"

![Creer](../../images/atelier/create-godot.png)

![Creer](../../images/atelier/creer-godot-2.png)

On va travailler sur 2D, donc selectionnez ceci

![Creer](../../images/atelier/2d-godot.png)

**Il faut maintenant mettre les controles pour le joueur:**

Projet -> Parametres du projet -> Controles -> Ajouter une action

![Controles](../../images/atelier/controles-godot.png)

Mettez le nom de la variable (dans ce cas-ci, c'est left right up et down) et appuyez sur ajouter. Ensuite, appuyez sur le plus a droite pour choisir la touche approprie:

![Controles](../../images/atelier/controles-2.png)

### Atelier création jeu 2D: Jeu Pacman.

#### Création du Tilemap (la carte de Jeu)

Creez les repertoires "Scenes", "Resources" et "Assets" dans la racine. Consultez ce lien [Github](https://github.com/wojciech-bilicki/Pacman_Tutorial) et copiez les dossiers contenant les images dans Assets dans votre projet. 

Votre arborescence des fichiers devra ressembler a ca:



![tree](../../images/atelier/worktree.png)

Dans *Assets/Map*, il y a le fichier *origmaps_2x.png*. Ce fichier contient les 6 cartes du jeu qu'on peut utiliser. On vous conseille d'utiliser la 2ieme, car c'est la plus simple et la plus commune.

Maintenant, creez un Node 2D nomme "Main". Ensuite, ajoutez a celui-ci un noeud enfant de type TileMap et dans Inspecteur a droite, le Tile Set est vide. Ajoutez un nouveau Tile Set.

Pour l'instant, ca vous dit qu'il n'y a pas de Tile Set. Il faudra donc allez dans *Assets/Walls* et mettre *wall_atlas.png* dans le Tile Set en bas.

![Tileset](../../images/atelier/tileset.png)

Ajustez la taille du Tile de 16px a 24px en x et y dans l'Inspecteur (Cliquez sur TileSet et ensuite Tile Size). Dans le Source tile (Sources de tuile), ajustez la taille de region a 32x32.

Avant de commencer a dessiner, il faudra ajuster la position de la camera. Ajoutez un noeud enfant a main de type Camera2D avec la position (0, 0) et un zoom de (0.81, 0.81)

Maintenant vous pouvez dessiner la map Pacman!

![map](../../images/atelier/tilemap.png)
### Corrigé des exercices.

Text + code + images