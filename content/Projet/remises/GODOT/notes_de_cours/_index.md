+++
title = "Notes de cours"
weight = 2
[params]
  author = 'Étienne Lapointe'
+++

![Logo de Godot](Godot.svg)

## Qu'est-ce que Godot?

Godot est un moteur de jeu vidéo gratuit et *open source*, sous licence MIT, conçu pour bâtir des jeux 2D, 3D et XR pour PC, consoles et mobiles. Comme tous les autres moteurs de jeu populaires, il s'occupe de la communication entre la machine et votre projet avec tous les pipelines nécessaires (*rendering*, physique, audio, *input*, interface et gestion d'*assets*), le tout regroupé dans un même programme d'environ 100 Mo.

Si vous avez déjà bâti un jeu au cours de vos études, comme un petit jeu en Java ou en JavaScript, vous avez certainement eu besoin d'utiliser une **boucle** pour vérifier :

- si une touche du clavier ou un bouton a été pressé;
- si une fonction attend un *timer*;
- si une plateforme bouge dans une certaine direction à une certaine vitesse.

Toutes ces fonctions sont gérées dans une boucle qui se retrouve à rouler plusieurs fois par seconde. C'est le même principe pour un jeu vidéo, simplement de façon plus avancée.

Un projet Godot existe exclusivement dans une boucle, appelée le **Game Loop**. La gestion du temps, du mouvement du joueur et des objets du jeu ainsi que de leur physique est gérée par le *Game Loop*, **en plus** de l'affichage du jeu sur votre écran. Pour gagner en performance, Godot va automatiquement lier les pipelines nécessaires au *rendering* par votre GPU dans le *Game Loop* lors de l'exécution de votre projet. Ce qui veut dire que si le jeu roule à 60 FPS, votre code est lu 60 fois par seconde. Par exemple, pour programmer un *timer* par nous-mêmes, on peut simplement faire une fonction qui compte 60 tours, puis incrémente le compteur de secondes de +1. Nous n'avons pas besoin de coder une boucle nous-mêmes parce que le programme lui-même est une boucle.

Il est même préférable d'**éviter** les boucles lorsque c'est possible, car si vous appelez une boucle **dans** le *Game Loop*, celui-ci doit s'**arrêter** sur votre boucle et la laisser se compléter avant de continuer le reste du code, ce qui peut causer un énorme *lag spike* si votre boucle est trop longue.

> [!note]- Information avancée sur la gestion du temps et de la physique
> Pour la démonstration de ce cours, le mouvement du joueur et des ennemis sera dépendant du *framerate*, parce que le jeu sera verrouillé à 60 FPS et que nos machines sont assez puissantes pour rouler le jeu à un 60 FPS constant. Toutefois, un jeu plus lourd peut causer des problèmes sur des machines plus faibles. Dans l'industrie, il est même recommandé d'**éviter** de verrouiller des éléments du jeu aux FPS.
>
> La solution se trouve avec le **`deltaTime`**.
>
> Ce n'est pas une notion qui sera explorée dans ce cours, mais il reste important de la garder en tête si vous décidez de pousser plus loin en développement de jeux vidéo. Explication rapide : le `deltaTime` vient compter le temps écoulé depuis la dernière *frame* affichée. Ainsi, si un saut est lancé sur une machine qui roule à 30 FPS et sur une autre qui roule à 300 FPS, les joueurs atterrissent au sol en même temps parce que la gravité est calculée selon le temps écoulé entre chaque *frame*, soit `verticalVelocity += gravity * deltaTime`.
>
> Si on commence avec `gravity = -25` et notre `verticalVelocity = 10` après un saut, `verticalVelocity += -25 * 33.33` exécuté 30 fois et `verticalVelocity += -25 * 3.33` exécuté 300 fois arriveront à `verticalVelocity = 0` en même temps, après 0,8 seconde.

### En parlant de code...

Godot supporte officiellement et non officiellement plusieurs langages de programmation : officiellement, il y a C# et C++, mais il comprend aussi son propre langage de programmation basé sur une forme de Python simplifié, **GDScript**. C'est le langage sur lequel nous allons nous concentrer dans ce cours.

Une autre différence que vous allez remarquer est qu'avec un moteur de jeu, vous n'allez pas autant programmer que pour une application Python ou HTML. Contrairement à ces derniers, Godot n'utilise pas de types d'objets visuels exclusifs à lui-même, comme le CSS pour le HTML. Godot utilise des fichiers externes de tous types pour ses images (`.png`, `.jpg`, `.svg`), ses modèles 3D (`.gltf`, `.blend`, `.obj`) et ses fichiers audio (`.mp3`, `.wav`), provenant d'autres logiciels ou de Godot lui-même grâce à plusieurs éditeurs intégrés pour la gestion d'animations 2D ou 3D ou la création d'*assets* 2D.

La gestion des mouvements, des interactions complexes et de la sauvegarde est implémentée avec le code *(modifiable avec l'éditeur de code intégré)*, alors que le reste du jeu — comme le terrain 2D ou 3D, les *sprites*, les *props*, les éléments *UI* et les éléments interactifs — est bâti et géré avec des **Nodes**.

---

## L'éditeur

L'éditeur Godot est en réalité un jeu Godot en lui-même : il roule avec la même logique que votre projet final. Chaque effet que vous décidez d'implémenter, chaque interaction physique, les couleurs et l'éclairage resteront donc exactement les mêmes dans votre jeu et dans le *preview* de l'éditeur. En plus, si vous utilisez des extensions externes pour votre jeu, l'éditeur appliquera les mêmes modifications automatiquement parce qu'il est un jeu lui aussi.

### Mise en page de l'éditeur

![Interface de l'éditeur Godot](editor.webp)

L'éditeur Godot est reconnu dans l'industrie pour être incroyablement simple et efficace, mais la création d'un jeu vidéo reste une discipline naturellement très complexe; l'éditeur peut donc tout de même sembler imposant pour les non-initiés. Pour commencer, vous pouvez constater que l'éditeur est séparé en trois colonnes. L'explication sera donc donnée dans l'ordre :

#### Colonne de gauche

Elle comprend deux fenêtres placées l'une par-dessus l'autre :

1. La fenêtre du **haut** contient la gestion des **Nodes** de la scène actuelle, avec un onglet pour la scène en cours et un autre onglet pour importer une autre scène dans notre scène actuelle. Les **scènes** seront expliquées plus tard.
2. La fenêtre du **bas** contient la gestion des fichiers et de leur arborescence dans Windows. Quand on veut utiliser un *asset* qui provient d'un autre logiciel, il peut être trouvé dans cette fenêtre sans avoir à quitter l'éditeur. C'est aussi dans cette fenêtre qu'on peut retrouver nos autres objets Godot à rappeler dans notre scène actuelle.

#### Colonne centrale

Elle agit de façon similaire à la vue principale de VS Code. La fenêtre principale qui s'affiche en **haut** est la vue de la scène actuelle. Cette zone comprend les contrôles pour déplacer la caméra en 2D ou en 3D selon le jeu, avec des contrôles similaires à ceux de *Blender*. Elle comprend aussi les outils pour modifier la position, la rotation ou la dimension des éléments dans la scène. En **bas** se trouvent les *outputs* et le *debugger* comme dans VS Code, en plus de quelques outils intégrés qui s'affichent selon le type de scène observé. Comme dans l'image ci-dessus, on y trouve par exemple les onglets pour les animations, l'arborescence des animations et un éditeur de *shaders*, mais ces outils vont changer ou se cacher selon la scène.

#### Colonne de droite

Elle comprend trois onglets principaux :

- **Inspector** : gère les détails de n'importe quel élément sélectionné. Dans l'exemple, l'utilisateur se trouve dans `AnimationTree`, donc *Inspector* montre les détails de l'arborescence et toutes les fonctions qu'un utilisateur peut désirer pour l'arborescence des animations. C'est un onglet qui sera davantage exploré dans l'atelier, car son contenu change selon nos utilisations.
- **Node** : gère les signaux des autres scènes qui interagissent avec la scène sélectionnée. Les **signaux** (*signals*) seront présentés plus tard, mais si vous cherchez à voir tous les signaux dirigés vers une scène en particulier, cet onglet est l'endroit où vous pourrez les voir et les gérer facilement.
- **History** : contient l'historique des modifications effectuées dans la scène.

---

## L'architecture

Godot est considéré comme l'un des moteurs de jeu les plus simples à utiliser grâce à sa conception et à sa composition **orientées objet**. Très comparable à la programmation orientée objet, un objet Godot n'est qu'une classe de données qui peut être appelée une ou plusieurs fois, dans une ou plusieurs classes, ou même hériter d'une autre classe pour devenir une nouvelle classe unique bâtie à partir d'une ou de plusieurs classes communes. Chaque objet Godot est une classe de données, que Godot appelle une **Scène**, et les données contenues dans ces classes sont appelées des **Nodes**.

### Qu'est-ce qu'un Node?

Les nodes sont les blocs de construction de Godot. Un node ne peut gérer qu'**un élément** du jeu à la fois. Par exemple :

- **`CollisionShape2D`** : détient un périmètre de collision, utilisé pour gérer ce qui se passe lorsque cette collision entre en contact avec une autre collision.
- **`Area2D`** : agit comme une zone de collision à plus grande échelle et peut détecter si un node de collision entre dans cette zone ou en sort.
- **`Sprite2D`** : contient un tableau de *sprites* (des images 2D qui représentent un objet dans le monde) ainsi que les animations de cet objet.
- **`TileMapLayer`** : gère le niveau d'affichage d'un *sprite*, déterminant quel *sprite* du monde se trouve en dessous de l'objet et lequel se trouve par-dessus.

Individuellement, ces nodes n'accomplissent pas grand-chose, mais liés ensemble, ils forment un objet que Godot appelle une **Scène**.

![Exemple de nodes dans Godot](node.png)

### Qu'est-ce qu'une Scène?

Une scène représente un objet Godot complexe qui comprend plusieurs nodes définissant ce que l'objet est dans notre jeu. Pour revenir à la comparaison avec la programmation orientée objet, une scène est une classe de données, et les données qui composent cette classe sont les nodes qui composent la scène.

> [!info]- La logique d'une scène Godot
> Dans un jeu vidéo, une balle est plus qu'un simple objet. Pour son bon fonctionnement, une balle comprend plusieurs éléments, soit plusieurs **nodes** qui forment la scène de notre balle :
>
> - Un ***sprite*** qui contient l'apparence visuelle de la balle.
> - Une ***collision box*** qui délimite l'espace que la balle occupe dans le monde et qui gère les interactions avec celui-ci.
>   - *(Si on veut ajouter un son quand notre balle touche le sol, un node `AudioStreamPlayer` doit aussi être ajouté.)*
>
> La *collision box* détermine ce que l'objet est, et le *sprite* détermine son apparence. Un objet, **2 nodes**. Mais 2 n'est pas la limite : une scène complexe comme un ennemi peut contenir **50+ nodes** pour son fonctionnement.

Une scène en elle-même, malgré l'addition de plusieurs nodes, ne peut pas accomplir grand-chose. Le personnage joueur de l'exemple ci-dessus ne peut pas accomplir grand-chose sans un niveau dans lequel il peut naviguer. Ce niveau est aussi une scène, dans laquelle on peut ajouter une fraise à collectionner qui est également une scène. C'est avec plusieurs scènes — plusieurs objets qui interagissent ensemble — qu'un jeu est formé. Un jeu peut aussi contenir plusieurs éléments du même type ou plusieurs éléments similaires, comme les pièces dans *Mario Bros.* ou les fraises que l'on trouve dans *Celeste* (notre exemple). Comme en programmation orientée objet, lorsqu'une classe de données existe, un nombre infini d'objets peuvent être créés à partir de cette classe — ou, dans Godot, à partir de la **scène** qui a été créée.

![Exemple de référencement de scènes](scene_reference.png)

Ce mécanisme s'appelle l'**instanciation** : une scène peut être copiée et rappelée dans n'importe quelle autre scène. Chaque instance de cette scène — par exemple notre fraise — possède son propre ID et ses propres variables indépendantes; si une fraise est collectée, les autres fraises ne sont pas automatiquement collectées aussi. **Mais** si la **scène** de la fraise est modifiée, **toutes** les fraises seront modifiées de la même façon, parce que chaque instance d'une fraise fait appel à la même **scène**.

Si on cherche à modifier un seul exemple d'une scène, il faut se rappeler qu'une scène peut hériter d'**autres scènes**.

![Exemple de scènes imbriquées](scene_in_scene.webp)

L'image ci-dessus est un exemple de la **composition** attendue avec les nodes de Godot, en utilisant la même logique que la programmation orientée objet. Une classe commune contient les types de données dont toutes nos sous-classes ont besoin, mais chaque sous-classe détient aussi des données qui lui sont propres; ces sous-classes peuvent donc hériter de la classe commune pour appeler les données communes **en plus** de leurs données uniques.

Cet exemple nous montre aussi la prochaine étape du développement dans Godot. Un node ne contient que les informations de l'objet; si nous voulons que l'objet puisse effectuer une **action**, nous devons sortir le langage de programmation pour concevoir un **Script**.

---

## Scripting

### Qu'est-ce qu'un script?

Un script est un fichier de code lié à un node parent qu'il utilise pour gérer les interactions de ses nodes enfants. Plusieurs langages de programmation peuvent être utilisés pour programmer un script. Dans ce cours, nous allons utiliser **GDScript**. Comme en Python, une indentation définit un bloc de code. `var` déclare une variable et `func` déclare une fonction. Le script est lié à son node parent avec `extends <NodeType>`, parce que le script est en lui-même une sous-classe qui hérite de toutes les propriétés de son node parent.

Godot propose aussi quelques annotations (`@`) très utiles lors du développement :

- **`@export`** : peut être appliquée à une variable pour pouvoir la modifier dans l'onglet **Inspector** de la scène, ce qui nous permet d'ajuster des variables *on the fly* (comme le nombre de points de vie) sans avoir à retourner directement dans le script.
- **`@onready`** : attend que le node et ses enfants soient chargés (*loaded*) avant d'initialiser une variable, au cas où cette variable ferait appel à un enfant attendu.

Pour la gestion des scènes d'environnement, Godot va automatiquement détruire les anciennes scènes quand un joueur entre dans une nouvelle scène. Un **Autoload** est un script ou une scène qui reste chargé en mémoire à la racine de l'arborescence, et qui peut être appelé de partout par son nom. Vu qu'ils restent en mémoire, il est important de limiter l'utilisation des *Autoloads* à des cas vraiment **globaux**, comme les statistiques du joueur.

Exemple de code GDScript simple :

```gdscript
extends Area2D

signal coin_collected(bonus_seconds: int)
@export var time_bonus: int = 10

func _on_body_entered(body: Node2D) -> void:
    coin_collected.emit(time_bonus)
    queue_free()
```

---

## Communication entre Nodes

Un script n'est pas limité à appeler uniquement les fonctions de son node parent : ce qui fait un jeu, ce sont les interactions entre les objets. Nous savons déjà comment appeler un enfant à partir d'un parent, par exemple les actions d'un *timer* dans la scène principale. Étant dans le node parent, le *timer* peut être utilisé pour affecter un élément de la scène, comme une lumière qui s'allume à un certain moment. Pour affecter cette lumière, le script enverra un **call**, soit un appel qui descend dans l'arbre. Mais si on veut donner au joueur la possibilité de reculer le temps de 10 secondes en collectant une pièce — qui est une scène enfant dans la scène principale — la pièce peut tout de même affecter le *timer* grâce à un **signal**.

![Diagramme de communication par signal](signal.webp)

> [!caution] Attention
> `get_parent()` est une commande qui permet à une scène enfant d'appeler une fonction de sa scène parente, mais c'est une pratique **déconseillée** par Godot parce qu'elle crée un lien supplémentaire entre l'enfant et le parent qui brise leur modularité. Si l'enfant est recopié dans une autre scène, il n'appellera pas le même parent et l'application va **planter**. De même, si l'organisation de la scène parente est modifiée et que l'enfant ne se retrouve plus sous le même conteneur, l'appel sera envoyé à un autre parent et l'application va **planter**. Il est important d'éviter cette mauvaise pratique en pensant à la règle d'architecture de Godot : **Call down, Signal up** *(Appelle un enfant, signale un parent)*.
>
> ![Règle Call Down, Signal Up](call_down_signal_up.webp)

---

## Mécaniques de jeu

Nous avons maintenant la base du fonctionnement de Godot. Il nous reste toutefois à explorer plus profondément les fonctionnalités qui transforment un projet Godot en un jeu 2D.

### Gestion des inputs

Pour la gestion des touches, Godot utilise un **Input Map** qui nous permet de lier des touches spécifiques à une table d'actions, par exemple `move_left`, `move_up` ou `attack`. Cette table d'actions nous évite de *hardcoder* nos actions à des touches précises, ce qui nous permet d'ajouter facilement les touches d'une manette de jeu ou même de *remapper* les touches directement dans le jeu.

Par exemple, au lieu d'écrire `Input.is_action_pressed(KEY_D)`, qui force l'utilisateur à appuyer sur la touche **D** du clavier, on peut écrire `Input.is_action_pressed("move_right")` : `move_right` peut alors être relié à n'importe quelle touche du clavier ou d'une manette sans avoir à toucher au code de mouvement.

### Nodes de collision 2D

Godot fournit plusieurs nodes de collision standards qui nous évitent de coder des fonctions dont tous les jeux ont besoin :

- **`StaticBody2D`** : objets solides et immobiles, utilisés pour des murs, des arbres ou les limites de notre scène.
- **`RigidBody2D`** : objets solides qui bougent selon la **physique** que nous avons configurée. Une balle utiliserait un `RigidBody2D` pour être affectée par la gravité, réagir au sol et rebondir selon la force de rebond donnée.
- **`CharacterBody2D`** : objets solides contrôlés par nos scripts. C'est le type de collision utilisé pour notre joueur, mais aussi pour les ennemis afin qu'ils puissent se déplacer selon leur script de détection.
- **`Area2D`** : zones non solides qui envoient un signal lorsqu'un corps entre dans la zone (`body_entered`) ou en sort (`body_exited`). Elles sont utilisées pour délimiter les points d'entrée et de sortie de nos écrans, ou encore pour la zone de soin qui sera explorée dans l'atelier.

### Couches et masques de collision

Une **`Area2D`** va envoyer un signal pour toutes les collisions qui entrent en contact avec elle, mais nous ne voulons pas qu'un ennemi puisse se guérir dans notre fontaine ou déclencher notre sortie de scène. Il est donc possible d'ajouter une **collision layer** (couche) à nos objets pour indiquer au jeu ce que cette collision représente, et d'ajouter un **collision mask** (masque) à nos `Area2D` pour indiquer à quelles collisions elles peuvent réagir. Maintenant, si un ennemi arrive dans une zone de sortie, rien ne se passera parce que l'`Area2D` ne réagit qu'à la collision du joueur.

### TileMapLayer et TileSet

![Exemple de TileMap](tilemap.png)

Godot offre un outil de création de cartes 2D avec le node **`TileMapLayer`**. En fournissant les 16 variantes de sol possibles et en incluant leur collision pour ne pas laisser le joueur marcher dans l'eau, nous pouvons ensuite **peindre** la zone accessible par le joueur. `TileMapLayer` va alors ajuster la valeur de chaque tuile pour qu'elle appelle automatiquement la bonne tuile de notre **`TileSet`**, offrant une vue cohérente sans interaction supplémentaire de l'utilisateur.

### Instanciation dynamique et changement de scène

Pour le bon fonctionnement d'un jeu, celui-ci n'est jamais chargé (*loaded*) entièrement en mémoire. Quand un objet n'est pas en vue, Godot va automatiquement le détruire pour économiser de la mémoire et de la puissance de calcul (*processing power*). C'est à nous d'appeler les scènes désirées au moment où elles doivent apparaître :

- **`.instantiate()`** : crée une arborescence de nœuds dynamique (un node) en mémoire, comme la scène appelée lors d'un changement de scène.
- **`add_child(node)`** : insère un node dans une scène active, comme un ennemi qui est en vue et qui se met à se déplacer.
- **`queue_free()`** : supprime le node à la **fin de la *frame* actuelle**. Un objet ne peut être supprimé de façon sécuritaire qu'à la fin d'une **game loop**, et cette fonction va automatiquement attendre la fin de la boucle courante.
- **`call_deferred()`** : ajoute un délai supplémentaire à l'ajout ou à la suppression d'un node lorsqu'un calcul physique est en cours.

---

## Gestion des ressources

Nous avons exploré beaucoup de sujets dans ce cours, mais une distinction doit être clarifiée : un **node** est un bloc de construction unique à Godot qui apporte une fonctionnalité dans notre monde de jeu. Si cette fonctionnalité consiste à intégrer un élément externe, le **node** fera appel à une **ressource**. Une **Ressource** dans Godot est un conteneur de données sauvegardé sur le disque. Il est important de comprendre cette distinction parce qu'en plus d'utiliser des ressources provenant d'autres sources (comme les fichiers `.png` ou `.wav`), Godot utilise aussi des ressources qui lui sont propres, par exemple :

- **`Texture2D`** : l'image utilisée par un node `Sprite2D`.
- **`SpriteFrames`** : les animations utilisées par un node `AnimatedSprite2D`.
- **`TileSet`** : le fichier des tuiles et des collisions utilisé par un node `TileMapLayer`, comme vu précédemment.
- **`PackedScene`** : une **scène** `.tscn` qui n'est pas encore instanciée.

Une autre précision à apporter est que ces ressources ne sont pas nécessairement **uniques**. Si un ennemi utilise un `SpriteFrames` et une `CollisionShape2D`, et que plusieurs ennemis du même type sont à l'écran, Godot va réutiliser la même ressource pour chaque ennemi, ce qui permet d'économiser de la mémoire. Il est donc important de préciser quelle ressource d'un objet peut être réutilisée et laquelle doit être dupliquée avec `.duplicate()` (par exemple, les données propres à un ennemi par rapport à sa collision). Si elle est déclarée avec `@export`, la ressource peut aussi être rendue unique avec l'option **Make Unique** dans l'éditeur pour éviter de retourner dans le code.

### Chemins virtuels et chargement

- **`res://`** : pointe vers le dossier du projet en lecture seule (*read-only*), où se trouvent les scènes, les scripts, les *sprites* et les fichiers audio.
- **`user://`** : pointe vers le dossier inscriptible de l'utilisateur, où se trouvent les fichiers de sauvegarde et de paramètres de l'utilisateur.
- **`preload("res://...")`** : charge une **ressource** à l'initialisation pour accélérer son accès au besoin.
- **`load("res://...")`** : charge une **ressource** au moment de l'exécution, pour éviter un chargement initial trop lent et pour économiser de la mémoire.

---

## Table de références

| **Commande** | **Définition** |
| --- | --- |
| `extends <Classe>` | Hérite de la classe d'un node Godot |
| `@export` | Expose une variable de script dans l'onglet **Inspector** de la scène |
| `@onready` | Initialise une variable lorsqu'un node et ses enfants ont fini d'être chargés |
| `_ready()` | *Callback* exécuté une fois lorsqu'un node entre dans l'arborescence d'une scène |
| `signal` / `.emit()` / `.connect()` | Déclare, déclenche et écoute un signal |
| `load()` / `preload()` | Charge une ressource ou une scène depuis un chemin virtuel à l'exécution **ou** à l'initialisation |
| `.instantiate()` / `add_child()` | Crée une instance d'une scène et l'ajoute à la scène actuelle |
| `queue_free()` / `call_deferred()` | Supprime un node à la fin d'une *frame* **ou** après un calcul physique en cours |

**Référence :** [Documentation Godot](https://docs.godotengine.org/en/4.7/getting_started/step_by_step/nodes_and_scenes.html) *(en anglais, non disponible en français)*
