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

Maintenant, creez un Node 2D nomme "Main". Ensuite, ajoutez a celui-ci un noeud enfant de type TileMap (sauvegardez le en tant que Scene dans "Scenes") et dans Inspecteur a droite, le Tile Set est vide. Ajoutez un nouveau Tile Set.

Pour l'instant, ca vous dit qu'il n'y a pas de Tile Set. Il faudra donc allez dans *Assets/Walls* et mettre *wall_atlas.png* dans le Tile Set en bas.

![Tileset](../../images/atelier/tileset.png)

Ajustez la taille du Tile de 16px a 24px en x et y dans l'Inspecteur (Cliquez sur TileSet et ensuite Tile Size). Dans le Source tile (Sources de tuile), ajustez la taille de region a 32x32.

Avant de commencer a dessiner, il faudra ajuster la position de la camera. Ajoutez un noeud enfant a main de type Camera2D avec la position (0, 0) et un zoom de (0.81, 0.81)

Maintenant vous pouvez dessiner la map Pacman!

![map](../../images/atelier/tilemap.png)

#### Section fantômes.

Créer un nœud simple pour les fantômes en dessous du nœud principal. Créer une nouvelle scène avec Area2D, puis ajoute deux Sprite2D comme enfant de Area2D pour le corps et les yeux du fantôme, CollisionShape2D pour la collision du fantôme et NavigationAgent2D pour la navigation. Instanter le nœud Area2D des fantômes dans le nœud simple des fantômes. Change la position du fantôme à une place conforme à Pacman.

Créer un nœud simple pour les objectifs de mouvement en dessous du nœud principal. Ajoute un nœud simple en dessous du nœud des objectifs de mouvement pour les fantômes rouges. Ajoute un nœud simple pour les cibles dispersées comme enfant du nœud des fantômes rouges. Utilise le nœud Marker2D comme enfant du nœud des cibles dispersées. Il faut quatre de ces nœuds pour désigner où le fantôme rouge va se naviguer. Placez-les aux quatre coins de la partie supérieure gauche de la carte.

Créer un nouveau répertoire pour les ressources et ajouter une ressource du fantôme rouge et un script pour les objectifs de mouvement.

Contenu du script des objectifs de mouvement :
```gdscript
extends Resource

@export var scatter_targets: Array[Node2D]
@export var at_home_targets: Array[Node2D]
```

Attache le script des objectifs de mouvement aux ressources des objectifs de mouvement pour le fantôme rouge. À cause des variables exportées, on peut modifier les cibles dispersées. Change la taille à quatre et attache les Marker2D dans ce tableau.

Ajoute un script pour le Area2D du fantôme :
```gdscript
extends Area2D

var current_scatter_index = 0

@export var speed = 120
@export var movement_targets: Resource
@export var tile_map: TileMap

@onready var navigation_agent_2d = $NavigationAgent2D

func _ready():
    navigation_agent_2d.path_desired_distance = 4.0
    navigation_agent_2d.target_desired_distance = 4.0
    navigation_agent_2d.target_reached.connect(on_position_reached)

    call_deferred("setup")

func _process(delta):
    move_ghost(navigation_agent_2d.get_next_path_position(), delta)

func move_ghost(next_position: Vector2, delta: float):
    var current_ghost_position = global_position

    var new_velocity = (next_position - current_ghost_position).normalized() * speed * delta
    position += new_velocity

func setup():
    navigation_agent_2d.set_navigation_map(tile_map.get_navigation_map(0))
    NavigationServer2D.agent_set_map(navigation_agent_2d.get_rid(), tile_map.get_navigation_map(0))
    scatter()

func scatter():
    navigation_agent_2d.target_position = movement_targets.scatter_targets[current_scatter_index].position

func on_position_reached():
    
    if current_scatter_index < 3:
        current_scatter_index += 1
    else:
        current_scatter_index = 0

    navigation_agent_2d.target_position = movement_targets.scatter_targets
```

Avec l'inspecteur, attache la ressource des objectifs de mouvement du fantôme rouge sur la section des objectifs de mouvement du script de Area2D. Glisse aussi TileMap sur la section TileMap du script de Area2D.

Renomme Area2D à RedGhost, change sa couleur à rouge avec la nouvelle variable exporte et modifie son script :
```gdscript
extends Area2D

class_name Ghost #Nouveau

var current_scatter_index = 0

@export var speed = 120
@export var movement_targets: Resource
@export var tile_map: TileMap
@export var color: Color #Nouveau
```

Ajoute un script pour le corps du fantome:
```gdscript
extends Sprite2D

func _ready():
    self.modulate = (get_parent() as Ghost).color
```

Ajoute un nœud AnimationPlayer à côté des deux Sprite2D pour le corps et les yeux du fantôme. Clic sur AnimationPlayer -> Dirige vers le bas de l'écran -> Clic sur Animation -> New -> Nomme l'animation <<Moving>>. Change le temps de l'animation à 0,5. Appuyez sur Add Track -> Property Track -> BodySprite (ou ce que vous avez nommé Sprite2D) -> texture. Utilise Insert Key à 0 et 0,25 secondes. Glisser une image dans les clés d'animation, change l'animation à cubique et active la boucle pour donner l'impression que le fantôme bouge.

Modifie le script pour le corps du fantôme :
```gdscript
extends Sprite2D

@onready var animation_player = $"../AnimationPlayer" #Nouveau

func _ready():
    self.modulate = (get_parent() as Ghost).color
    animation_player.play("moving") #Nouveau
```

Ajoute un script pour les yeux du fantome:
```gdscript
extends Sprite2D

@export_group("Eye Textures")
@export var up: Texture2D
@export var down: Texture2D
@export var left: Texture2D
@export var right: Texture2D
@export_group("")

@onready var direction_lookup_table = {
	"down": down,
	"up": up,
	"left": left,
	"right": right
}
```

N'oublie pas de glisser les yeux du fantôme dans les variables exporte.

Modifie le script du fantôme pour ajouter les changements de direction.
```gdscript
extends Area2D

class_name Ghost

signal direction_change(current_direction: String) #Nouveau

var current_scatter_index = 0
var direction = null #Nouveau

func move_ghost(next_position: Vector2, delta: float):
    var current_ghost_position = global_position

    var new_velocity = (next_position - current_ghost_position).normalized() * speed * delta

    calculate_direction(new_velocity) #Nouveau

    position += new_velocity

func calculate_direction(new_velocity: Vector2): #Nouveau

    var current_direction

    if new_velocity.x > 1:
        current_direction = "right"
    elif new_velocity.x < -1:
        current_direction = "left"
    elif new_velocity.y > 1:
        current_direction = "down"
    elif new_velocity.y < -1:
        current_direction = "up"

    if current_direction != direction:
        direction = current_direction
        direction_change.emit(direction)
```

Dans le script des yeux du fantôme, ajoute le code qui change la direction des yeux dépendamment de la direction du fantôme :
```gdscript
extends Sprite2D

@export_group("Eye Textures")
@export var up: Texture2D
@export var down: Texture2D
@export var left: Texture2D
@export var right: Texture2D
@export_group("")

@onready var direction_lookup_table = {
	"down": down,
	"up": up,
	"left": left,
	"right": right
}

func _ready(): #Nouveau
    (get_parent() as Ghost).direction_change.connect(on_direction_change)

func on_direction_change(direction: String): #Nouveau
    texture = direction_lookup_table[direction]
```

### Corrigé des exercices.

Text + code + images