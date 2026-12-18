+++
title = "Atelier"
weight = 3
+++

## 1. Préparation et ouverture du dossier de départ

### Extraction et importation dans Godot 4
1. Téléchargez et décompressez [le dossier de départ](2d-project-start.zip) sur votre ordinateur.
2. Lancez le gestionnaire de projets **Godot 4**.
3. Cliquez sur **Import**, sélectionnez le dossier décompressé contenant le fichier `project.godot`, puis cliquez sur **Import & Edit**.

![Alt text](godotA1.png)

### Vérification des ressources de départ
Dans le dock **FileSystem** (en bas à gauche de l'éditeur), assurez-vous que les dossiers et fichiers suivants sont bien présents :
* `characters/happy_boo/happy_boo.tscn` (scène du personnage joueur avec ses animations)
* `characters/slime/slime.tscn` (scène de l'ennemi avec ses animations)
* `smoke_explosion/smoke_explosion.tscn` (effet visuel d'explosion à la mort d'un ennemi)
* `pistol/pistol.png` et `pistol/projectile.png` (visuels de l'arme et du projectile)
* `trees/pine_tree.png` (visuel des arbres pour le décor)

![Alt text](go.png)

---

## 2. Configuration des contrôles (Input Map)

1. Ouvrez le menu **Project > Project Settings...** en haut à gauche.
2. Allez dans l'onglet **Input Map**.
3. Dans le champ *Add New Action*, ajoutez successivement les quatre actions suivantes :
   * `move_left`
   * `move_right`
   * `move_up`
   * `move_down`
4. Cliquez sur l'icône `+` à droite de chaque action pour leur associer les touches du clavier (par exemple `A`/`Q` ou `Flèche gauche` pour `move_left`, `D` ou `Flèche droite` pour `move_right`, `W`/`Z` ou `Flèche haut` pour `move_up`, `S` ou `Flèche bas` pour `move_down`).

![Alt text](go2.png)

---

## 3. Création et déplacement du joueur (`player.tscn` et `player.gd`)

### Création de la scène `player.tscn`
1. Créez une nouvelle scène avec un nœud racine de type `CharacterBody2D` et renommez-le `Player`.
![Alt text](go3.png)
![Alt text](go4.png)
2. Glissez la scène `characters/happy_boo/happy_boo.tscn` en enfant de `Player`. Faites un clic droit sur `HappyBoo` et activez **Access as Unique Name** (`%HappyBoo`).
![Alt text](go5.png)
3. Ajoutez un nœud enfant `CollisionShape2D` à `Player`(ctrl+a sur `Player`), puis dans l'Inspecteur (à droite), donnez-lui une forme (`Shape`) de type `CircleShape2D` ajustée au niveau des pieds du personnage.
![Alt text](go6.png)
4. Ajoutez un nœud enfant `Area2D` nommé `HurtBox`(ctrl+a sur `Player`), activez **Access as Unique Name** (`%HurtBox`), et ajoutez-lui un enfant `CollisionShape2D` (`CircleShape2D`) (ctrl+a sur `HurtBox`) légèrement plus grand que la collision physique du joueur afin de détecter le contact avec les ennemis.
5. Ajoutez un nœud enfant `ProgressBar` nommé `HealthBar`(ctrl+a sur `Player`), activez **Access as Unique Name** (`%HealthBar`), et placez-le au-dessus de la tête du personnage.
6. Enregistrez la scène sous `res://player.tscn`.

#### Configuration physique du joueur

Dans l'inspecteur, configurez les propriétés suivantes :

- `Player` : Motion Mode sur Floating, Collision Layer sur 1 et Collision Mask sur 1.
- `HurtBox` : aucune Collision Layer et Collision Mask sur 2.

### Code complet de `player.gd`

Attachez un nouveau script nommé `player.gd` au nœud racine `Player` :
![Alt text](go7.png)

```GDScript
extends CharacterBody2D

signal health_depleted

var health = 100.0


func _physics_process(delta):
	const SPEED = 600.0
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction * SPEED

	move_and_slide()
	
	if velocity.length() > 0.0:
		%HappyBoo.play_walk_animation()
	else:
		%HappyBoo.play_idle_animation()
	
	# Taking damage
	const DAMAGE_RATE = 6.0
	var overlapping_mobs = %HurtBox.get_overlapping_bodies()
	if overlapping_mobs:
		health -= DAMAGE_RATE * overlapping_mobs.size() * delta
		%HealthBar.value = health
		if health <= 0.0:
			health_depleted.emit()
```

### Explication détaillée de `player.gd`

* **`extends CharacterBody2D`** : indique que le script contrôle un corps cinématique 2D conçu pour se déplacer et glisser le long des murs et obstacles grâce à la propriété `velocity` et à la méthode `move_and_slide()`.
* **`signal health_depleted`** : déclare un signal personnalisé qui avertira la scène principale dès que les points de vie du joueur tomberont à zéro.
* **`var health = 100.0`** : initialise la santé maximale du joueur en nombre décimal (`float`) afin de pouvoir soustraire de petites fractions de dégâts à chaque image.
* **`func _physics_process(delta):`** : fonction appelée automatiquement par Godot à chaque pas de simulation physique (60 fois par seconde par défaut). Le paramètre `delta` représente le temps écoulé en secondes depuis la frame précédente.
* **`const SPEED = 600.0`** : définit la vitesse de déplacement du joueur en pixels par seconde.
* **`var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")`** : lit simultanément les quatre actions configurées dans l'Input Map et retourne un `Vector2` normalisé (de longueur maximale `1.0`, ce qui évite que le joueur aille plus vite en diagonale).
* **`velocity = direction * SPEED` et `move_and_slide()`** : calcule le vecteur vitesse final et applique le déplacement physique en gérant automatiquement les collisions.
* **`if velocity.length() > 0.0:`** : vérifie si le personnage est en mouvement. Si oui, `%HappyBoo.play_walk_animation()` lance l'animation de marche ; sinon, `%HappyBoo.play_idle_animation()` joue l'animation de repos.
* **`const DAMAGE_RATE = 6.0`** : fixe la quantité de dégâts subis par seconde pour chaque ennemi au contact.
* **`var overlapping_mobs = %HurtBox.get_overlapping_bodies()`** : récupère un tableau contenant tous les corps physiques (ennemis) actuellement à l'intérieur de la zone `%HurtBox`.
* **`if overlapping_mobs:`** : s'exécute tant qu'au moins un ennemi touche le joueur. On soustrait `DAMAGE_RATE * overlapping_mobs.size() * delta` à `health`, on met à jour l'affichage via `%HealthBar.value = health`, et si `health <= 0.0`, on déclenche `health_depleted.emit()`.

---

## 4. Création des ennemis (`mob.tscn` et `mob.gd`)

### Création de la scène `mob.tscn`
![Alt text](go8.png)
1. Créez une nouvelle scène avec un nœud racine `CharacterBody2D` et nommez-le `Mob`(Comme la création du player).
2. Glissez la scène `characters/slime/slime.tscn` en enfant de `Mob`, puis activez **Access as Unique Name** (`%Slime`).
3. Ajoutez un enfant `CollisionShape2D` avec une forme `CircleShape2D` couvrant le corps du slime.
4. Enregistrez la scène sous `res://mob.tscn`.

#### Configuration physique de l'ennemi

Sélectionnez le noeud `Mob` et configurez les propriétés suivantes dans l'inspecteur :

- Motion Mode : Floating.
- Collision Layer : 2.
- Collision Mask : 1 et 2.

### Code complet de `mob.gd`

Attachez un script `mob.gd` au nœud racine `Mob`(Comme ce que t'as fait pour le player) :

```GDScript
extends CharacterBody2D

signal died


var speed = randf_range(200, 300)
var health = 3

@onready var player = get_node("/root/Game/Player")


func _ready():
	%Slime.play_walk()


func _physics_process(_delta):
	var direction = global_position.direction_to(player.global_position)
	velocity = direction * speed
	move_and_slide()


func take_damage():
	%Slime.play_hurt()
	health -= 1

	if health == 0:
		var smoke_scene = preload("res://smoke_explosion/smoke_explosion.tscn")
		var smoke = smoke_scene.instantiate()
		get_parent().add_child(smoke)
		smoke.global_position = global_position
		queue_free()
```

### Explication détaillée de `mob.gd`

* **`extends CharacterBody2D`** : permet à l'ennemi de se déplacer avec `move_and_slide()` et de se repousser naturellement des autres ennemis et du décor.
* **`signal died`** : déclare un signal disponible si vous souhaitez notifier d'autres systèmes (comme un compteur de score) lors de l'élimination d'un monstre.
* **`var speed = randf_range(200, 300)`** : attribue à chaque ennemi une vitesse aléatoire comprise entre `200` et `300` pixels/seconde afin d'éviter que les hordes ne se superposent parfaitement.
* **`var health = 3`** : définit le nombre de tirs nécessaires pour éliminer l'ennemi.
* **`@onready var player = get_node("/root/Game/Player")`** : récupère la référence vers le nœud `Player` dans l'arbre de scène dès que l'ennemi est prêt (`@onready`), afin de pouvoir suivre sa position.
* **`func _ready(): %Slime.play_walk()`** : lance immédiatement l'animation de déplacement du slime lors de son apparition.
* **`func _physics_process(_delta):`** : calcule à chaque pas physique le vecteur unitaire reliant l'ennemi au joueur via `global_position.direction_to(player.global_position)`, le multiplie par `speed`, puis appelle `move_and_slide()`.
* **`func take_damage():`** : méthode publique appelée par les balles lors d'une collision. Elle déclenche l'animation `%Slime.play_hurt()` et décrémente `health` de `1`.
* **`if health == 0:`** : lorsque l'ennemi n'a plus de points de vie, on charge et instancie la scène `smoke_explosion.tscn`, on l'ajoute au parent de l'ennemi (`get_parent().add_child(smoke)`), on la place aux coordonnées de l'ennemi (`smoke.global_position = global_position`), puis on détruit l'ennemi avec `queue_free()`.

---

## 5. Création des projectiles (`bullet_2d.tscn` et `bullet_2d.gd`)

### Création de la scène `bullet_2d.tscn`
![Alt text](go8.png)
1. Créez une nouvelle scène avec un nœud racine `Area2D` et nommez-le `Bullet2D`(Comme la création du player).
2. Ajoutez un nœud enfant `Sprite2D` et glissez `pistol/projectile.png` dans sa propriété **Texture**.
3. Ajoutez un enfant `CollisionShape2D` avec une forme `CircleShape2D` adaptée à la taille du projectile.
4. Enregistrez la scène sous `res://bullet_2d.tscn`.
5. Attachez un script `bullet_2d.gd` à la racine(Comme ce que t'as fait pour le player), puis dans l'onglet **Node > Signals** de `Bullet2D`, connectez le signal `body_entered(body: Node2D)` à ce script.

#### Configuration du projectile

Sélectionnez le noeud `Bullet2D` et configurez les propriétés suivantes :

- Collision Layer : aucune.
- Collision Mask : 1 et 2.
- Ordering > Top Level : activé.

La propriété Top Level permet au projectile de se déplacer indépendamment de l'arme après avoir été tiré.

### Code complet de `bullet_2d.gd`

```GDScript
extends Area2D


var travelled_distance = 0


func _physics_process(delta):
	const SPEED = 1000
	const RANGE = 1200

	position += Vector2.RIGHT.rotated(rotation) * SPEED * delta
	
	travelled_distance += SPEED * delta
	if travelled_distance > RANGE:
		queue_free()


func _on_body_entered(body):
	queue_free()
	if body.has_method("take_damage"):
		body.take_damage()
```

### Explication détaillée de `bullet_2d.gd`

* **`extends Area2D`** : le projectile utilise une `Area2D` pour détecter les entrées en collision sans bloquer physiquement les objets.
* **`var travelled_distance = 0`** : compteur accumulant la distance totale parcourue par la balle en pixels.
* **`const SPEED = 1000` et `const RANGE = 1200`** : définissent la vitesse du projectile (`1000` px/s) et sa portée maximale (`1200` px) avant disparition.
* **`position += Vector2.RIGHT.rotated(rotation) * SPEED * delta`** : prend le vecteur de base pointant vers la droite `(1, 0)`, le fait pivoter selon l'angle `rotation` actuel de la balle, puis déplace celle-ci proportionnellement à `SPEED * delta`.
* **`travelled_distance += SPEED * delta` et `if travelled_distance > RANGE: queue_free()`** : met à jour la distance parcourue et supprime la balle de la mémoire dès qu'elle dépasse sa portée maximale.
* **`func _on_body_entered(body):`** : fonction exécutée automatiquement lorsqu'un corps (`CharacterBody2D` ou `StaticBody2D`) entre dans la zone de la balle. `queue_free()` détruit le projectile à l'impact, et `if body.has_method("take_damage"): body.take_damage()` vérifie si l'objet touché possède la fonction `take_damage` (comme un `Mob`) avant de l'appeler, évitant toute erreur si la balle touche un arbre.

---

## 6. Création de l'arme et visée automatique (`gun.tscn` et `gun.gd`)

### Création de la scène `gun.tscn`
![Alt text](go8.png)
1. Créez une nouvelle scène avec un nœud racine `Area2D` et nommez-le `Gun`(Comme la création du player).
2. Ajoutez un enfant `CollisionShape2D` avec un grand `CircleShape2D` (par exemple un rayon de `500` pixels) qui déterminera la portée de détection de l'arme.
3. Ajoutez un `Sprite2D` utilisant `pistol/pistol.png`, décalé légèrement vers la droite pour qu'il pivote autour du joueur.
4. Ajoutez un `Marker2D` nommé `ShootingPoint` au bout du canon du pistolet, et activez **Access as Unique Name** (`%ShootingPoint`).
5. Ajoutez un nœud `Timer` en enfant de `Gun`, réglez son `Wait Time` (par exemple `0.3` s) et cochez **Autostart** dans l'Inspecteur.
6. Enregistrez la scène sous `res://gun.tscn`, attachez-lui le script `gun.gd`, puis connectez le signal `timeout()` du `Timer` au script `gun.gd`.
7. Enfin, ouvrez `player.tscn` et instanciez `gun.tscn` comme enfant de `Player`.

#### Configuration de la zone de détection

Sélectionnez le noeud `Gun` et configurez les propriétés suivantes :

- Collision Layer : aucune.
- Collision Mask : 2.

L'arme détectera ainsi les ennemis sans détecter les éléments du décor.

### Code complet de `gun.gd`

```GDScript
extends Area2D


func _process(_delta):
	var enemies_in_range = get_overlapping_bodies()
	if enemies_in_range.size() > 0:
		var target_enemy = enemies_in_range.front()
		look_at(target_enemy.global_position)


func shoot():
	const BULLET = preload("res://bullet_2d.tscn")
	var new_bullet = BULLET.instantiate()
	new_bullet.global_transform = %ShootingPoint.global_transform
	%ShootingPoint.add_child(new_bullet)


func _on_timer_timeout() -> void:
	shoot()
```

### Explication détaillée de `gun.gd`

* **`extends Area2D`** : utilise la zone de collision de `Gun` comme radar de détection des ennemis à portée.
* **`func _process(_delta):`** : exécutée à chaque frame d'affichage pour orienter l'arme de façon fluide.
* **`var enemies_in_range = get_overlapping_bodies()`** : retourne la liste de tous les corps physiques actuellement dans le cercle de portée de l'arme.
* **`if enemies_in_range.size() > 0:`** : vérifie qu'au moins un ennemi est détecté. On sélectionne le premier de la liste (`enemies_in_range.front()`) et on oriente l'arme vers lui grâce à `look_at(target_enemy.global_position)`.
* **`func shoot():`** : charge la scène `bullet_2d.tscn`, en crée une instance (`BULLET.instantiate()`), copie exactement la position, la rotation et l'échelle globales du bout du canon (`new_bullet.global_transform = %ShootingPoint.global_transform`), puis ajoute le projectile dans l'arbre de scène.
* **`func _on_timer_timeout() -> void: shoot()`** : déclenche automatiquement la fonction `shoot()` à chaque expiration du `Timer`.

---

## 7. Assemblage de la scène principale (`game.tscn` et `game.gd`)

### Création des arbres (`pine_tree.tscn`)
![Alt text](go8.png)
1. Créez une scène avec un nœud racine `StaticBody2D` nommé `PineTree`(Comme la création du player).
2. Ajoutez le `Sprite2D` (`trees/pine_tree.png`) ainsi que l'ombre (`characters/ground_shadow.png`) si souhaité, et un `CollisionShape2D` (`CircleShape2D`) placé à la base du tronc.
3. Enregistrez sous `res://pine_tree.tscn`.

Dans l'inspecteur du noeud `PineTree`, configurez la Collision Layer et le Collision Mask sur 1.

### Construction de `game.tscn`
![Alt text](go8.png)
1. Créez une nouvelle scène avec un nœud racine `Node2D` nommé `Game` (enregistrez-la sous `res://game.tscn`)(Comme la création du player).
2. **Arrière-plan :** Ajoutez un `CanvasLayer` avec sa propriété `Layer` réglée sur `-1`, puis ajoutez-y un `ColorRect` couvrant toute la fenêtre pour représenter le sol.
3. **Joueur et caméra :** Instanciez `player.tscn` au centre de la vue, puis ajoutez un nœud `Camera2D` en enfant de `Player` afin que l'écran suive ses déplacements.
4. **Décor :** Instanciez plusieurs copies de `pine_tree.tscn` autour du joueur.
5. **Générateur d'ennemis (Spawner) :**
   * Dans la scène `game.tscn`, ajoutez un noeud `Path2D` en enfant de l'instance `Player` et tracez un rectangle fermé tout autour de la caméra (en dehors de la zone visible). Le chemin suivra ainsi les déplacements du joueur.
   * Ajoutez un nœud enfant `PathFollow2D` au `Path2D`, et activez **Access as Unique Name** (`%PathFollow2D`).
   * Ajoutez un `Timer` en enfant de `Game`, réglez son intervalle (ex. `0.3` s), cochez **Autostart** et connectez son signal `timeout()` à `game.gd`.
6. **Écran de Game Over :**
   * Ajoutez un `CanvasLayer` nommé `GameOver`, activez **Access as Unique Name** (`%GameOver`), et cliquez sur l'icône œil pour le masquer par défaut (`visible = false`).
   * À l'intérieur, ajoutez un `ColorRect` noir semi-transparent couvrant tout l'écran et un `Label` centré affichant « Game Over ».
   * Sélectionnez le nœud `Player` dans `Game` et connectez son signal `health_depleted()` au script `game.gd`.

### Code complet de `game.gd`

Attachez un script `game.gd` au nœud racine `Game` :

```GDScript
extends Node2D


func spawn_mob():
	%PathFollow2D.progress_ratio = randf()
	var new_mob = preload("res://mob.tscn").instantiate()
	new_mob.global_position = %PathFollow2D.global_position
	add_child(new_mob)


func _on_timer_timeout():
	spawn_mob()


func _on_player_health_depleted():
	%GameOver.show()
	get_tree().paused = true
```

### Explication détaillée de `game.gd`

* **`extends Node2D`** : gère la scène globale du niveau.
* **`func spawn_mob():`** : responsable de l'apparition d'un nouvel ennemi hors champ.
* **`%PathFollow2D.progress_ratio = randf()`** : `randf()` génère un nombre aléatoire compris entre `0.0` et `1.0`, ce qui déplace automatiquement `%PathFollow2D` à une position aléatoire le long du contour fermé du `Path2D`.
* **`var new_mob = preload("res://mob.tscn").instantiate()`** : crée une nouvelle instance de l'ennemi `Mob`.
* **`new_mob.global_position = %PathFollow2D.global_position` et `add_child(new_mob)`** : place l'ennemi aux coordonnées du point tiré au sort sur le chemin et l'ajoute à la scène `Game` pour qu'il commence immédiatement à poursuivre le joueur.
* **`func _on_timer_timeout(): spawn_mob()`** : appelle `spawn_mob()` à chaque déclenchement du `Timer` de la scène principale.
* **`func _on_player_health_depleted():`** : exécutée dès que le joueur émet le signal `health_depleted`. `%GameOver.show()` affiche l'interface de fin de partie, et `get_tree().paused = true` met l'ensemble de l'arbre de scène en pause, figeant le joueur, les ennemis et les timers.

## 8. Corrigé de l'atelier

> [!TIP]-Dépôt de correction
> Consultez le dépôt GitHub de l'atelier pour comparer ou corriger votre projet : [Mohamad-Elhajj/godot-atelier](https://github.com/Mohamad-Elhajj/godot-atelier).

## 9. Sources et crédits

Cet atelier est adapté du tutoriel de GDQuest sur la création d'un premier jeu en 2D avec Godot 4. Les ressources graphiques, les animations et le code source d'origine proviennent de GDQuest et de ses contributeurs.

- [GDQuest – Your First 2D Game From Zero in Godot 4](https://www.youtube.com/watch?v=GwCiGixlqiU)
- [GDQuest – Tutoriel et ressources du projet](https://www.gdquest.com/library/first_2d_game_godot4_vampire_survivor/)
- [GDQuest – Dépôt GitHub original](https://github.com/gdquest-demos/getting-started-with-godot-4)
- [GDQuest – Licences du projet](https://github.com/gdquest-demos/getting-started-with-godot-4/blob/main/LICENSE)
- [Documentation officielle de Godot Engine](https://docs.godotengine.org/en/stable/)
- [Licences des ressources et du code de GDQuest](LICENSE-GDQuest.txt)