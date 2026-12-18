+++
title = "Atelier Godot: Pacman"
weight = 3
+++

### Objectif
**Créer un jeu de type Pacman avec Godot**

### Étape 1 : Installation Godot et Setup

Voici le lien pour télécharger Godot sur Windows : https://godotengine.org/download/windows/

Si vous êtes sur Linux, utilisez ce lien plutôt : https://godotengine.org/download/linux/

Ensuite, extraire le fichier .zip et exécuter le fichier *Godot_v4.7.2-stable_win64.exe*

Cliquez sur "Créer"

![Créer](../../images/atelier/create-godot.png)

![Créer](../../images/atelier/creer-godot-2.png)

On va travailler sur 2D, donc sélectionnez ceci

![Créer](../../images/atelier/2d-godot.png)

**Il faut maintenant mettre les contrôles pour le joueur :**

Projet -> Paramètres du projet -> Contrôles -> Ajouter une action

![Contrôles](../../images/atelier/controles-godot.png)

Mettez les actions (dans ce cas-ci, c'est left, right, up et down) et appuyez sur ajouter. Ensuite, appuyez sur le plus à droite pour choisir la touche appropriée :

![Contrôles](../../images/atelier/controles-2.png)

### Atelier création jeu 2D : Jeu Pacman

#### Création du Tilemap (la carte de jeu)

Créez les répertoires "Scenes" et "Assets" dans la racine. Consultez ce lien [Github](https://github.com/wojciech-bilicki/Pacman_Tutorial) et copiez les dossiers qui sont à l'intérieur de Assets dans votre projet.

Votre arborescence des fichiers devra ressembler à ça :

![Arborescence](../../images/atelier/worktree.png)

Dans *Assets/Map*, il y a le fichier *origmaps_2x.png*. Ce fichier contient les 6 cartes du jeu qu'on peut utiliser. On vous conseille d'utiliser la 2e, car c'est la plus simple et la plus commune.

Maintenant, créez un Node 2D nommé "Main". Ensuite, ajoutez à celui-ci un nœud enfant de type TileMap (sauvegardez-le en tant que Scène dans le dossier"Scenes") et dans Inspecteur à droite, le Tile Set est vide. Ajoutez un nouveau Tile Set.

Pour l'instant, ça vous dit qu'il n'y a pas de Tile Set. Il faudra donc aller dans *Assets/Walls* et mettre *wall_atlas.png* dans le Tile Set en bas.

![Tileset](../../images/atelier/tileset.png)

Ajustez la taille du Tile de 16px à 24px en x et y dans l'Inspecteur (cliquez sur TileSet et ensuite Tile Size). Dans le Source tile (Sources de tuile), ajustez la taille de région à 32x32.

Avant de commencer à dessiner, il faudra ajuster la position de la caméra. Ajoutez un nœud enfant à Main de type Camera2D avec la position (0, 0) et un zoom de (0.81, 0.81)

Maintenant vous pouvez dessiner la map Pacman !

![Carte](../../images/atelier/tilemap.png)

#### Création du joueur

Créez un CharacterBody2D et nommez-le "Player" et sauvegardez-le comme une scène dans "Scenes". Ouvrez maintenant ce nœud en tant que Scène (l'icône de vidéo à côté du nom du nœud)

Ajoutez les enfants suivants :

>Sprite2D : Prenez le PNG de Pacman de Pacman/Pacman_02.png et insérez-le dans "Texture" dans l'Inspecteur. Ajustez la taille et le "blur" comme vous le souhaitez. (Texture -> Filter: Nearest)

>CollisionShape2D : Shape "CircleShape2D" et ajustez la taille

Créez un script pour Player, supprimez tout dedans et ajoutez ce code :

```gdscript 
extends CharacterBody2D

class_name Player

#variables
var next_movement_direction = Vector2.ZERO
var movement_direction = Vector2.ZERO
var shape_query = PhysicsShapeQueryParameters2D.new()

#export variables
@export var speed = 300

#onready variables
@onready var collision_shape_2d = $CollisionShape2D

func _ready():
	shape_query.shape = collision_shape_2d.shape
	shape_query.collision_mask = 2
	reset_player()

func reset_player():
	set_physics_process(true)
	next_movement_direction = Vector2.ZERO
	movement_direction = Vector2.ZERO
	
func _physics_process(delta):
	get_input()
	
	if movement_direction == Vector2.ZERO:
		movement_direction = next_movement_direction
	if can_move_in_direction(next_movement_direction, delta):
		movement_direction = next_movement_direction
	
	velocity = movement_direction * speed
	move_and_slide()
	

func get_input():
	
	if Input.is_action_pressed("left"):
		next_movement_direction = Vector2.LEFT
		rotation_degrees = 180
	elif  Input.is_action_pressed("right"):
		next_movement_direction = Vector2.RIGHT
		rotation_degrees = 0
	elif Input.is_action_pressed("down"):
		next_movement_direction = Vector2.DOWN
		rotation_degrees = 90
	elif Input.is_action_pressed("up"):
		next_movement_direction = Vector2.UP
		rotation_degrees = 270

func can_move_in_direction(dir: Vector2, delta: float) -> bool:
	shape_query.transform = global_transform.translated(dir * speed * delta * 2)
	var result = get_world_2d().direct_space_state.intersect_shape(shape_query)
	return result.size() == 0	


```

Glissez Player.tscn dans Main.

#### Ajustez la collision du tileset

Il faut maintenant définir les collisions.

Premièrement, pour TileMap, choisir Tile Set, ensuite Physics Layers et mettre Collision Layer à 2 (pas 1 et 2).

Maintenant dans Tile Set, choisir "Paint" ou "Peindre" -> Sélectionner un éditeur de propriétés -> Calque physique 0.

Pour chacune des tuiles, il faut ajuster le carré bleu pour qu'il reflète la collision du joueur. Voici un exemple :

![Exemple](../../images/atelier/tile-exemple.png)

**Attention : quand vous finissez avec une tuile et vous passez à une autre, cliquez sur l'icône que vous avez finie pour sauvegarder et ensuite changez de tuile, sinon ça ne va pas marcher.**

Pour activer les collisions, allez dans Projet -> Paramètres de projet -> Général -> Noms des calques -> Physique 2D -> Layer 1 : Player -> Layer 2 : Wall.

Ensuite dans l'Inspecteur du Player, sélectionnez Collision et changez Mask de 1 à 2.

>Astuce : Si le Pacman est trop petit, agrandissez-le.

Vous pouvez maintenant tester le mouvement dans la carte !

#### Création des pellets

Créez un node2D vide nommé "Pellets". Ensuite créez une nouvelle scène 2D de type "Area2D" nommée "Pellet" avec un enfant Sprite2D. Pour la texture, ajouter Pellet_Medium.png qui se situe dans Assets/Pellet. Ajoutez après un CollisionShape2D avec un shape de rectangle et mettez-le à la bonne taille.

Instanciez "Pellet" comme enfant du node vide "Pellets". Ajoutez-en autant que vous voulez sur le TileMap.

Après avoir tout mis, insérez ce script :

```gdscript

extends Area2D

class_name Pellet

signal pellet_eaten(pellet: Pellet)

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
    if body is Player:
        pellet_eaten.emit(self)
        queue_free()
```

#### Création du score

Créer un nouveau script nommé Global :
```gdscript
extends Node

var score = 0
```

Dans Godot, Projet -> Paramètres du projet -> Généraux -> Sélectionner un Script/Scène -> Global.gd pour que le script soit globalement accessible.
![Global](../../images/score.PNG)

Ajoute un nœud Label puis ajoute un script à celui-ci :
```gdscript
extends Label

func _process(delta):
	self.text = "Score : " + str(Global.score)
```

Modifie _on_body_entered dans pellet.gd :
```gdscript
func _on_body_entered(body):
	if body is Player:
		Global.score += 10
		pellet_eaten.emit(self)
		queue_free()
```

#### Section fantômes

Créez un nœud simple pour les fantômes en dessous du nœud principal. Créer une nouvelle scène avec Area2D, puis ajoute deux Sprite2D comme enfant de Area2D pour le corps et les yeux du fantôme, CollisionShape2D pour la collision du fantôme et NavigationAgent2D pour la navigation. Instanciez le nœud Area2D des fantômes dans le nœud simple des fantômes. Le premier sprite est pour le corps, le deuxième est pour les yeux. Les deux se trouvent dans Assets/Ghost. Change la position du fantôme à une place conforme à Pacman.

Créez un nœud simple pour les objectifs de mouvement en dessous du nœud principal. Ajoute un nœud simple en dessous du nœud des objectifs de mouvement pour les fantômes rouges. Utilise le nœud Marker2D comme enfant du nœud des cibles dispersées. Il faut quatre nœuds pour désigner où le fantôme rouge va se naviguer. Placez-les aux quatre coins de la partie supérieure gauche de la carte.

Créer un nouveau répertoire pour les ressources et ajouter une ressource du fantôme rouge et un script pour les objectifs de mouvement.

Contenu du script des objectifs de mouvement :
```gdscript
extends Resource

@export var scatter_targets: Array[NodePath]
@export var at_home_targets: Array[NodePath]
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
    navigation_agent_2d.navigation_finished.connect(on_position_reached)

    call_deferred("setup")

func _process(delta):
    if navigation_agent_2d.is_navigation_finished():
		return
	move_ghost(navigation_agent_2d.get_next_path_position(), delta)

func move_ghost(next_position: Vector2, delta: float):
    var current_ghost_position = global_position

    var new_velocity = (next_position - current_ghost_position).normalized() * speed * delta
    position += new_velocity

func setup():
    navigation_agent_2d.set_navigation_map(tile_map.get_navigation_map(0))
    NavigationServer2D.agent_set_map(navigation_agent_2d.get_rid(), tile_map.get_navigation_map(0))
    scatter()

func get_scatter_position() -> Vector2:
	var path = movement_targets.scatter_targets[current_scatter_index]
	var target_node = get_tree().current_scene.get_node_or_null(path)
	if target_node == null:
		push_error("Scatter target not found: " + str(path))
		return global_position
	return target_node.global_position

func scatter():
    navigation_agent_2d.target_position = get_scatter_position()

func on_position_reached():
    
    if current_scatter_index < 3:
        current_scatter_index += 1
    else:
        current_scatter_index = 0

    navigation_agent_2d.target_position = get_scatter_position()
```

Avec l'inspecteur, attache la ressource des objectifs de mouvement du fantôme rouge sur la section des objectifs de mouvement du script de Area2D. Glisse aussi TileMap sur la section TileMap du script de Area2D.

Renomme Area2D à RedGhost, change sa couleur à rouge avec la nouvelle variable exportée et modifie son script :
```gdscript
extends Area2D

class_name Ghost #Nouveau

var current_scatter_index = 0

@export var speed = 120
@export var movement_targets: Resource
@export var tile_map: TileMap
@export var color: Color #Nouveau
```

Ajoute un script pour le corps du fantôme :
```gdscript
extends Sprite2D

func _ready():
    self.modulate = (get_parent() as Ghost).color
```

Ajoute un nœud AnimationPlayer à côté des deux Sprite2D pour le corps et les yeux du fantôme. Cliquez sur AnimationPlayer -> Dirige vers le bas de l'écran -> Clic sur Animation -> New -> Nomme l'animation <<Moving>>. Change le temps de l'animation à 0,5. Appuyez sur Add Track -> Property Track -> BodySprite (ou ce que vous avez nommé Sprite2D) -> texture. Utilise Insert Key à 0 et 0,25 secondes. Glisser une image dans les clés d'animation, change l'animation à cubique et active la boucle pour donner l'impression que le fantôme bouge.

Modifie le script pour le corps du fantôme :
```gdscript
extends Sprite2D

@onready var animation_player = $"../AnimationPlayer" #Nouveau

func _ready():
    self.modulate = (get_parent() as Ghost).color
    animation_player.play("moving") #Nouveau
```

Ajoute un script pour les yeux du fantôme :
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

N'oublie pas de glisser les yeux du fantôme dans les variables exportées.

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

Modifie le script du fantôme pour ajouter l'état de chasse du fantôme. Ajoute un nœud Timer à côté des deux Sprite2D pour le corps et les yeux du fantôme. Mets-le à 8 secondes. Ce nœud permet de changer le temps qu'il prend pour que le fantôme change d'état. Dans l'inspecteur, connecte la méthode timeout() au script du fantôme. Ajoute un nouveau Timer pour mettre à jour la position de la cible de chasse. Mets-le à 0,2 seconde. Connecte la méthode timeout pour ce Timer aussi. Avec inspecteur, attache Player comme cible de chasse.

```gdscript
enum GhostState {
	SCATTER,
	CHASE
}

var current_state: GhostState

@onready var scatter_timer = $ScatterTimer
@onready var update_chasing_target_position_timer: Timer = $UpdateChasingTargetPositionTimer

@export var chasing_target: Node2D

func scatter():
    scatter_timer.start()
    navigation_agent_2d.target_position = get_scatter_position()
    current_state = GhostState.SCATTER

func _on_scatter_timer_timeout():
    start_chasing_pacman()

func _on_update_chasing_target_position_timer_timeout():
	navigation_agent_2d.target_position = chasing_target.position

func start_chasing_pacman():
	if chasing_target == null:
		print("NO CHASING TARGET. CHASING WILL NOT WORK!!!")
	current_state = GhostState.CHASE
	update_chasing_target_position_timer.start()
	navigation_agent_2d.target_position = chasing_target.position

func on_position_reached():
    if current_state == GhostState.SCATTER:
		scatter_position_reached()
	elif current_state == GhostState.CHASE:
		chase_position_reached()

func scatter_position_reached():
	if current_scatter_index < 3:
		current_scatter_index += 1
	else:
		current_scatter_index = 0
		
	navigation_agent_2d.target_position = get_scatter_position()

func chase_position_reached():
	print("KILL PACMAN")
```

### Corrigé des exercices

[Corrige](../../images/atelier/pacman.zip)

### Sources:

https://github.com/wojciech-bilicki/Pacman_Tutorial
https://www.youtube.com/watch?v=CncJvOEM3OA