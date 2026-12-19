
+++
title = "Atelier 2D RPG"
weight = 1
[params]
  author = 'Raphael Maceno'
+++

## Atelier 2D RPG

### Mise en situation

Vous êtes de nouveaux programmeurs dans une entreprise de jeux vidéo spécialisée dans les RPG.

Votre tâche consiste à terminer un jeu RPG déjà commencé par l'un de vos collègues.

Voici le code qu'il a réalisé :
(fichier ZIP)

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
    Global.ver_plage.emit()
```

> [!warning]
> Il est possible que certains scripts soient détachés des nœuds. Assurez-vous de les rattacher correctement.

**Gestion du retour vers le monde**

Nous devons maintenant faire le chemin inverse afin que le joueur puisse retourner dans le monde.

Pour cela, nous allons émettre le signal `ver_monde` lorsque le joueur entre dans la zone `exit_monde`.

```gdscript
func _on_exit_monde_body_entered(body: Node2D) -> void:
    Global.cur_position.x = 672
    Global.cur_position.y = 133
    Global.ver_monde.emit()
```

Ajouter également l'interface utilisateur (UI) du joueur dans la scène `monde` en effectuant un copier-coller depuis la scène `plage`.

>[!caution]
> Testez votre jeu après chaque étape en cliquant sur **Play** pour lancer le jeu complet ou sur **Play Scene** pour lancer uniquement la scène en cours. Pensez également à **enregistrer** régulièrement votre projet.

![alt text](enregistrement.png)

**Résultat final**

![alt text](ajout6.png)

### Creation d'ennemie

#### Étape 1: creation de l'ennemie
pour la creation de de l'ennemie nous commeçons par créer une nouvelle nodes
ennemey 


copier tout les element du premier ennemie et le mettre dans le nouveau ennemy

connecter les area2d au signaux deja existant

#### Etape 2: Configurer les sprites
cliquer sur sprite puis spriteframe 

supprimer les animation de base et créer les animation suivate en cliquant sur la petite fiche avec le plus 

cliquer sur le bouton en forme de grille pour importer votre spritesheet dans votre sprite frame localiser ennemy_sprite

découper le spritesheet dans les bonne mesure et importer chaque frame slon les animation idle, moving, death

>[!caution]
> enlever le loop de l'animation death

resultat attendue

#### Set changement de scene

#### set couleur ver_ou

### Creation point de soin

#### Map a créer

#### Le code todo

### Bonus generation procédural

> [!info]
> lien video pour savoir comment faire de la generation procedural
> 