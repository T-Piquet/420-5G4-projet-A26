
+++
title = "Atelier 2D RPG"
weight = 3
[params]
  author = 'Raphael Maceno'
+++

## Atelier 2D RPG

### Mise en situation

Vous êtes de nouveaux programmeurs dans une entreprise de jeux vidéo spécialisée dans les RPG.

Votre tâche consiste à terminer un jeu RPG déjà commencé par l'un de vos collègues.

Voici le code qu'il a réalisé :
- [**Projet_RPG**](fichier/projet-rpg-1.zip)


>[!Tip]-Solution de l'atelier
> - [**Projet_RPG_Complèter**](fichier/projet-rpg-1-complèter.zip)

### Importer le projet

La première étape consiste à importer le projet Godot de votre collègue.

Cliquer sur **Importer**.

![alt text](import1.png)

Localiser le projet Godot.

![alt text](import2.png)

> [!warning]
> Accepter la migration de Godot 4.6 vers Godot 4.7.

### Création de la TileMap

#### Étape 1 : Création de la scène de base

Créer une nouvelle scène en cliquant sur **Scène 2D**, puis nommer la scène `plage`.

![alt text](creation1.png)

En cliquant sur le symbole **+**, juste au-dessus de l'arborescence des nœuds, vous pouvez ajouter de nouveaux nœuds. Ajouter un nœud **TileMapLayer**, puis le nommer `floor`.

![alt text](creation5.png)

Cliquer sur **Tile Set** pour en créer un nouveau, puis cliquer une deuxième fois dessus pour l'activer.

![alt text](creation2.png)
![alt text](creation3.png)
![alt text](creation4.png)

Cliquer sur le symbole **+**, puis sélectionner **Atlas**.

![alt text](map1.png)

Localiser le tileset `beach` dans le dossier `sprite/monde`. L'importer, puis cliquer sur **Oui** pour que Godot découpe automatiquement l'image en tuiles.

![alt text](map2.png)

#### Étape 2 : Création des collisions

Nous allons ajouter des collisions pour empêcher le joueur de se déplacer dans l'eau.

Cliquer sur **Physics Layer**, puis ajouter un élément.

Ensuite, aller dans l'onglet **TileSet**, puis dans la section **Peindre**. Trouver l'option **Calque physique 0**.

![alt text](map3.png)

Créer les collisions en essayant de couvrir toute la surface de l'eau. Pour cela, cliquer sur une tuile afin de pouvoir modifier sa collision.

![alt text](map4.png)

**Tâche :** Répéter cette opération pour toutes les tuiles d'eau.

![alt text](map5.png)

#### Étape 3 : Création de la carte

Nous pouvons maintenant commencer à créer notre carte.

Aller dans l'onglet **TileMap**, cliquer sur le crayon, puis sélectionner une tuile. Vous pouvez maintenant commencer à dessiner votre carte.

Pour effacer une tuile, utiliser l'outil **Gomme**.

Ajouter également des tuiles d'eau pour remplir le reste de l'écran.

![alt text](map7.png)
![alt text](map8.png)
![alt text](map9.png)

#### Étape 4 : Ajout du joueur et test de la transition entre les scènes

Pour ajouter le joueur, cliquer sur l'icône représentant une chaîne, sélectionner la scène `player`, puis déplacer le joueur sur la plage.

![alt text](ajout1.png)

Maintenant, si vous lancez le jeu, vous verrez la scène de base. Nous allons faire en sorte que le joueur puisse se déplacer vers la mer et changer de scène.

Ajouter un nœud **Area2D** qui couvre toute la sortie de la plage et le nommer `exit_monde`.

Dans la scène `monde`, renommer le nœud `Area2D` situé à droite en `exit_plage`.

Lier un nouveau script à la scène `monde`.

![alt text](ajout2.png)

**Attention :** Régler le masque de collision des deux zones de sortie sur **4**, puis ajouter le calque de collision 4 au joueur.

![alt text](ajout3.png)
![alt text](ajout4.png)

Lier le signal `body_entered` de la zone `exit_plage` au script de la scène `monde`.

![alt text](ajout5.png)

**Gestion du changement de scène**

Pour gérer le changement de scène, nous allons utiliser le script `global.gd`, qui est le script global du jeu.

Dans ce script, nous allons :
- Déclarer une variable qui charge la scène de la plage.
- Déclarer un signal.
- Connecter ce signal à une méthode qui permet de changer de scène.

```gdscript
var plage = load("res://Monde/plage.tscn")

signal ver_plage

func _ready():
    Global.ver_plage.connect(vers_la_plage)

func vers_la_plage():
    var new_monde = plage.instantiate()
    var current = get_tree().current_scene
    get_tree().root.add_child.call_deferred(new_monde)
    get_tree().set_deferred("current_scene", new_monde)
    current.call_deferred("queue_free")
    Global.update_hp.emit()
```

Ensuite, dans le script `monde.gd`, nous allons émettre le signal lorsque le joueur entre dans la zone de sortie.

```gdscript
func _on_exit_plage_body_entered(body: Node2D) -> void:
    Global.cur_position.x = 18
	Global.cur_position.y = 160
    Global.ver_plage.emit()
```

> [!warning]
> Il est possible que certains scripts soient détachés des nœuds. Assurez-vous de les rattacher correctement.

**Gestion du retour vers le monde**

Nous devons maintenant faire le chemin inverse afin que le joueur puisse retourner dans le monde.

Pour cela, nous allons lier un nouveau script `plage.gd`, puis nous allons émettre le signal `ver_monde` lorsque le joueur entre dans la zone `exit_monde`.

```gdscript
func _on_exit_monde_body_entered(body: Node2D) -> void:
    Global.cur_position.x = 672
    Global.cur_position.y = 133
    Global.ver_monde.emit()
```

Ajouter également l'interface utilisateur (UI) du joueur dans la scène `monde` en effectuant un copier-coller depuis la scène `plage`.
![alt text](ui.png)

>[!caution]
> Testez votre jeu après chaque étape en cliquant sur **Play** pour lancer le jeu complet ou sur **Play Scene** pour lancer uniquement la scène en cours. Pensez également à **enregistrer** régulièrement votre projet.

![alt text](enregistrement.png)

**Résultat final**

![alt text](ajout6.png)

### Création d'un ennemi

#### Étape 1 : Création de l'ennemi

Pour créer un nouvel ennemi, nous commençons par créer un nouveau nœud nommé `Enemy`.

Copier tous les éléments du premier ennemi et les ajouter au nouveau nœud.

![alt text](ennemi1.png)

Connecter les `Area2D` aux signaux déjà existants.

![alt text](ennemi2.png)

#### Étape 2 : Configurer les sprites

Cliquer sur le nœud `Sprite`, puis sur `SpriteFrames`.

![alt text](sprite1.png)

Supprimer les animations de base et créer les animations suivantes en cliquant sur la petite icône en forme de fiche avec un signe plus.

![alt text](sprite2.png)

Cliquer sur le bouton en forme de grille pour importer votre spritesheet dans votre `SpriteFrames`. Localiser le fichier `ennemy_sprite`.

![alt text](sprite3.png)

Découper le spritesheet aux bonnes dimensions et importer chaque frame selon les animations suivantes : `idle`, `moving` et `death`.

![alt text](sprite4.png)
![alt text](sprite5.png)
![alt text](sprite6.png)

> [!caution]- Désactiver la boucle de l'animation `death`
> ![alt text](sprite7.png)

**Résultat attendu :**

![alt text](sprite7.png)
![alt text](sprite8.png)
![alt text](sprite9.png)

#### Étape 3 : Ajouter une couleur de fond et définir où le joueur réapparaît après le combat

Pour pouvoir personnaliser la couleur de fond en fonction de l'ennemi affronté, nous allons ajouter une couleur spécifique à chaque ennemi. Cela permettra d'obtenir un bonus visuel et de définir l'endroit où le joueur réapparaîtra après un combat.

Déclarer les deux variables suivantes dans le script `ennemie.gd` :

```gdscript
@export var ver_ou: String
@export var couleur: Color
```

> [!info]
> `@export` permet de rendre les variables accessibles et modifiables directement dans l'interface de Godot.

Ajuster les variables de chaque ennemi.

![alt text](variable.png)

Ensuite, dans le script `Global`, ajouter ces deux lignes à la méthode `ver_combat()` :

```gdscript
new_combat.ver_ou = enemy.ver_ou
new_combat.couleur = enemy.couleur
```

Dans la scène `Combat`, ajouter un nœud `ColorRect` que l'on renomme `Background`. Ensuite, ajouter des ancres rectangulaires afin que le fond prenne toute la place disponible dans la scène.

![alt text](combat1.png)
![alt text](combat2.png)
![alt text](combat3.png)

Ensuite, dans le script `combat.gd`, ajouter les variables suivantes :

```gdscript
var ver_ou: String
var couleur: Color

func init_combat():
    $backdround.color = couleur
```

Remplacer la fonction `_on_attack_pressed()` par celle-ci :

```gdscript
func _on_attack_pressed():
    hp_enemy -= Global.player_attack
    $affichage/enemmie/hpbar.value = hp_enemy
    $action/Attack.disabled = true
    $action/Defend.disabled = true
    $action/Run.disabled = true
    await get_tree().create_timer(2).timeout

    if hp_enemy <= 0:
        sprite_enemy.play('death')
        await sprite_enemy.animation_finished
        if ver_ou == "m":
            Global.ver_monde.emit()
        elif ver_ou == "p":
            Global.ver_plage.emit()
    else:
        enemy_turn = true
```

**Explication :**

Nous avons modifié la façon dont la mort de l'ennemi est gérée.

Lorsque l'ennemi meurt, au lieu d'utiliser un simple `await get_tree().create_timer(1.5).timeout`, dont la durée peut ne pas correspondre à celle de l'animation, nous jouons directement l'animation de mort (`death`) et attendons qu'elle soit terminée avant de continuer.

Ensuite, grâce à une simple condition, nous pouvons déterminer à quel endroit le joueur doit réapparaître dans le monde.

De plus, nous devons corriger la méthode `vers_la_plage()` afin de supprimer l'ennemi vaincu et de faire réapparaître le joueur au bon endroit.

Remplacer la méthode par celle-ci :

```gdscript
func vers_la_plage():
    var new_monde = plage.instantiate()
    var enemy = new_monde.get_node(cur_enemy)
    if enemy:
        enemy.queue_free()
    var player = new_monde.get_node("player")
    player.position = cur_position
    var current = get_tree().current_scene
    get_tree().root.add_child.call_deferred(new_monde)
    get_tree().set_deferred("current_scene", new_monde)
    current.call_deferred("queue_free")
    Global.update_hp.emit()
```
### Création du point de soin

#### Map à créer
En utilisant ce que vous avez appris, créez cette nouvelle zone avec (`TileMapLayer`) avec les `Area2D` et le joueur.

Résultat attendu :
![alt text](heal3.png)

> [!Tip]- Détail du résultat (capture)
> Voici le TileMap attendu.
> ![alt text](heal1.png)
>
> Pour créer le pattern, cliquez sur le dé et choisissez les tiles que vous souhaitez utiliser, puis placez-les aux endroits désirés.
> ![alt text](heal2.png)
>
> La structure attendue :
> ![alt text](heal4.png)
> 
#### Le code à compléter

heal place.gd
```gdscript
extends Node2D

func _ready() -> void:
    # Limites de la caméra
	$player/Camera2D.limit_right = 441
	$player/Camera2D.limit_left = 120
	$player/Camera2D.limit_top = 104
	$player/Camera2D.limit_bottom = 354


func _on_exit_monde_body_entered(body: Node2D) -> void:
    # TODO : faire en sorte que le joueur puisse revenir dans le monde

func _on_soin_body_entered(body: Node2D) -> void:
    # TODO : faire en sorte que le joueur puisse se soigner
```

monde.gd ajouter
```gdscript
func _on_exit_heal_place_body_entered(body: Node2D) -> void:
	# TODO: Emettre un signal
```

global.gd ajouter
```gdscript
func vers_le_heal():
    #TODO: importer la nouvelle scene

    #TODO: créer un nouveau signal

    func _ready():
        #TODO: connecter le signal a la nouvelle méthode

    func vers_le_heal():
        #TODO: configurer le changement de scene
```

> [!Tip]- Solution
> heal place.gd
> ```gdscript
> extends Node2D
>
> func _ready() -> void:
>	$player/Camera2D.limit_right = 441
>	$player/Camera2D.limit_left = 120
>	$player/Camera2D.limit_top = 104
>	$player/Camera2D.limit_bottom = 354
>
>func _on_exit_monde_body_entered(body: Node2D) -> void:
>	Global.cur_position.x = 304
>	Global.cur_position.y = 334
>	Global.ver_monde.emit()
>
>func _on_soin_body_entered(body: Node2D) -> void:
>	Global.player_hp = 100
>	Global.update_hp.emit()
>```
>
>monde.gd
>```gdscript
>func _on_exit_heal_place_body_entered(body: Node2D) -> void:
>	Global.ver_heal.emit()
>```
> 
>global.gd
>```gdscript
>var heal_place = load("res://Monde/heal_place.tscn")
>
>signal ver_heal
>
>func _ready():
>   Global.ver_heal.connect(vers_le_heal)
>
>func vers_le_heal():
>   var new_monde = heal_place.instantiate()
>   var current = get_tree().current_scene
>   get_tree().root.add_child.call_deferred(new_monde)
>   get_tree().set_deferred("current_scene", new_monde)
>   current.call_deferred("queue_free")
>   Global.update_hp.emit()
>```

### Bonus : génération procédurale

> [!info]
> Lien vers une vidéo expliquant comment réaliser une génération procédurale :
> https://youtu.be/pCsnxWDx3rM?si=yBbPIakczqxGd8nI
>
Après avoir regardé la vidéo, créez une nouvelle scène appelée `CaveGenerator`, puis ajoutez-y un nœud auquel vous associerez le script.

Copiez le script présenté dans la vidéo dans le script `CaveGenerator` :

```gdscript
extends Node2D

# Constants for cave dimensions and cell size
const WIDTH = 80
const HEIGHT = 60
const CELL_SIZE = 10

var grid = []

func _ready():
    randomize()
    initialize_grid()
    generate_cave()
    draw_cave()

func initialize_grid():
    for x in range(WIDTH):
        grid.append([])
        for y in range(HEIGHT):
            grid[x].append(randf() < 0.45)

func generate_cave():
    for i in range(4):
        var new_grid = grid.duplicate(true)
        for x in range(WIDTH):
            for y in range(HEIGHT):
                var wall_count = count_neighboring_walls(x, y)
                if grid[x][y]:
                    new_grid[x][y] = wall_count > 3
                else:
                    new_grid[x][y] = wall_count > 4
        grid = new_grid

func count_neighboring_walls(x, y):
    var count = 0
    for i in range(-1, 2):
        for j in range(-1, 2):
            if i == 0 and j == 0:
                continue
            var nx = x + i
            var ny = y + j
            if nx < 0 or nx >= WIDTH or ny < 0 or ny >= HEIGHT:
                count += 1
            elif grid[nx][ny]:
                count += 1
    return count

func draw_cave():
    for x in range(WIDTH):
        for y in range(HEIGHT):
            var cell = ColorRect.new()
            cell.size = Vector2(CELL_SIZE, CELL_SIZE)
            cell.position = Vector2(x * CELL_SIZE, y * CELL_SIZE)
            cell.color = Color.BLACK if grid[x][y] else Color.WHITE
            add_child(cell)
```

Ajoutez l'architecture suivante :

![alt text](gene1.png)

Configurez un `Sprite2D` :

![alt text](gene3.png)
![alt text](gene7.png)

Modifiez la fonction `draw_cave()` afin qu'elle fonctionne avec une `TileMap`. Pour cela, chaque case doit être placée à une nouvelle position et utiliser les identifiants du TileSet pour définir les différents types de tuiles.

```gdscript
func draw_cave():
    tilemap.clear()

    for x in range(WIDTH):
        for y in range(HEIGHT):
            var position = Vector2i(x, y)

            if grid[x][y]:
                # Mur
                tilemap.set_cell(
                    position,
                    1,
                    Vector2i(0, 0)
                )
            else:
                # Sol
                tilemap.set_cell(
                    position,
                    2,
                    Vector2i(0, 0)
                )
```

Ajoutez également les lignes suivantes à la méthode `_ready()` :

```gdscript
func _ready():
    $player/Camera2D.zoom.x = 1
    $player/Camera2D.zoom.y = 1
```

> [!warning]
> Assurez-vous que le joueur et l'`Area2D` ne soient pas collés l'un à l'autre.
>
> ![alt text](gene4.png)

Connectez le `World` et le générateur procédural comme vous l'avez fait lors des exercices précédents.

![alt text](gene5.png)

**Exemple de résultat :**

![alt text](gene6.png)

Voilà qui conclut ce bonus sur la génération aléatoire ! Vous devriez maintenant mieux comprendre le principe de la génération procédurale.