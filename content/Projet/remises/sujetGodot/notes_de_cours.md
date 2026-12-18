+++
title = "Notes de cours"
weight = 2
+++

## Introduction à Godot
<!-- https://docs.godotengine.org/en/stable/about/introduction.html -->

Quand on veut développer un jeu vidéo, il existe plusieurs plateformes qu'on peut utiliser. Un de ceux-ci est Godot Engine. Godot est un moteur de développement de jeux vidéo 2D et 3D, open source et communautaire. C'est un outil puissant, qui permet de développer tout type de jeu, pour tout type de plateforme et sans aucune limitation d'utilisation.

Le site officiel de Godot le décrit ainsi : "Godot Engine est un moteur de jeu multi-plateforme riche en fonctionnalités pour créer des jeux 2D et 3D à partir d'une interface unifiée. Il fournit un ensemble d'outils usuels afin que les utilisateurs puissent se concentrer sur la création de jeux sans avoir à réinventer la roue." Les jeux sont exportables via les systèmes d'exploitation d'ordinateurs (Linux, Windows, etc.), les plateformes mobiles (Android, iOS) et les consoles.

Godot est open source sous la licence permissive du MIT. Le financement de Godot est fait par la fondation à but non lucratif de Godot Foundation.

## Architecture de Godot
<!-- https://docs.godotengine.org/en/stable/engine_details/architecture/godot_architecture_diagram.html -->

L'architecture de Godot est faite en sorte que les responsabilités du moteur soient séparées. Elle peut être comprise sous deux angles : **l'architecture interne** et **son système de scènes et de nœuds**.

### Le système de scènes et de nœuds

> **Les nœuds** : Les éléments fondamentaux du jeu. Ils permettent de créer des objets, de gérer leurs propriétés et de définir leurs comportements. (Afficher une image, jouer un son, etc.)

![Nœuds](../../images/nodes_and_scenes_nodes.webp)

Chaque nœud possède les caractéristiques suivantes :

- Un nom
- Des propriétés modifiables
- Ils reçoivent des callbacks pour mettre à jour chaque image
- Possibilité de les étendre avec de nouvelles propriétés et fonctions
- Possibilité de les ajouter à un autre nœud

Les nœuds sont organisés sous forme d'un *arbre de scènes (ou Scene Tree)*. Pour chaque nœud, il y a des "enfants", ce qui permet de regrouper plusieurs fonctionnalités au sein d'un même objet.

Par exemple, un personnage contrôlable pourrait avoir l'organisation suivante :

```text
Player (CharacterBody2D)
├── Sprite2D
├── CollisionShape2D
└── Camera2D
```

Ici, Player est un nœud qui représente le personnage principal. Il contient 3 nœuds enfants : Sprite (apparence), CollisionShape (gérer les collisions) et Camera (suivre les déplacements avec une caméra)

> **Les scènes** : Ce sont des ensembles de nœuds organisés dans un arbre (Player). Les scènes peuvent aussi devenir des nœuds qu'on peut joindre et ajouter à d'autres nœuds en tant qu'enfants.

Les scènes permettent de structurer le code du jeu comme la personne le souhaite. On peut aussi composer des nœuds pour des tâches complexes, comme l'exemple :

![Scène 3D](../../images/nodes_and_scenes_3d_scene_example.webp)

L'éditeur Godot est essentiellement un **éditeur de scènes**. Il sert à éditer des scènes 2D et 3D et des interfaces utilisateur.

Les scènes ont les caractéristiques suivantes :

- Toujours un nœud racine
- On peut les enregistrer sur le disque dur de la machine et les charger plus tard, donc on peut copier et coller des scènes facilement
- On peut créer autant d'instances de scène qu'on veut. Si on suit l'exemple de la scène *Player*, on peut créer 10 personnages à partir de celle-ci


### Architecture interne

Voici le diagramme de Godot qui décrit les aspects les plus importants de l'architecture de Godot.

![Diagramme](../../images/godot-architecture-diagram.webp)

Comme on peut le voir, il existe 5 couches :

> **Couche "Scene"** : Le plus haut niveau de l'architecture. Elle fournit le système de scènes, qui représente le principal moyen de construire les applications et les jeux. Leur code source : [scene](https://github.com/godotengine/godot/tree/master/scene)

> **Couche "Server"** : Implémentent la plupart des sous-systèmes de Godot, comme les rendus graphiques, les audio, etc. Ce sont en fait des objets singleton initialisés au démarrage du moteur. Leur code source : [servers](https://github.com/godotengine/godot/tree/master/servers)

> **"Drivers/Platform Interface"** : Abstrait les détails de bas niveau propres à chaque plateforme et regroupe les pilotes des API graphiques, les systèmes audio ainsi que les interfaces avec les systèmes d'exploitation. Leur code source : [drivers](https://github.com/godotengine/godot/tree/master/drivers) et [platform](https://github.com/godotengine/godot/tree/master/platform)

> **"Core"** : C'est le cœur du moteur. Il regroupe les fonctionnalités essentielles et les structures de données utilisées dans l'ensemble du moteur. Leur code source : [core](https://github.com/godotengine/godot/tree/master/core)

> **Couche Principale** : Le composant *Main* qui est responsable d'initialiser et gérer le cycle de vie du moteur.

### Les signaux
Il existe aussi un troisième concept dans Godot : les signaux. Ce sont des messages que les nœuds émettent quand une action est réalisée, par exemple la pression d'un bouton. Ce signal peut être capté par d'autres nœuds et appeler une fonction.

Sans un signal, le nœud ne peut pas réagir à un changement ou un événement qui vient d'un autre nœud sans qu'il n'ait à stocker des références l'un de l'autre. C'est pour cela que les signaux limitent le *couplage*, qui détermine le niveau d'interaction entre deux composants (dans ce cas-ci, deux nœuds).

Comment ça fonctionne :

1. Le nœud a un signal (par exemple, détecter l'entrée dans une maison).
2. Dès que l'action est déclenchée, le signal envoie un message.
3. Le nœud qui est supposé recevoir le signal s'y connecte, soit dans l'éditeur (l'onglet des signaux du nœud), soit dans le code.
4. Une fois connecté (ou reçu), la fonction appropriée est exécutée

## Fonctionnalités de Godot
<!-- Features https://docs.godotengine.org/en/stable/about/list_of_features.html -->

Nous allons aborder quelques fonctionnalités de Godot qui sont les plus utiles a apprendre et maitriser. Bien sur, on ne peut pas tout voir, sinon ce sera trop long.

### Plate-formes
Godot a deux plate-formes qu'on peut executer pour les jeux: celui de **l'editeur et des projets exportes** (qui sont executes ensemble) et celui des **projets exportes seulement**.

> Éditeur et projets exportés: Plate-forme de *Windows (x86 et ARM, 64-bit et 32-bit)*, *macOS (x86 et ARM, 64-bit uniquement)*, *Linux (x86 et ARM, 64-bit et 32-bit)*, *Android* (expérimental seulement pour l'instant) et les *Navigateurs Internet* (experimental en 4.0, c'est recommande d'utiliser 3.x a la place)

> Projets exportés seulement: Plate-forme *iOS*

### Éditeur

L'editeur a plusieurs fonctionnalites:

1. Editeur de scene hierarchique
2. Editeur de scripts integre
3. Support des editeurs de script comme Vim et VSCode
4. Débogueur GDScript.
5. Edition des scenes
6. Rechargement du script
7. Et plein d'autres...

Il est aussi possible de téléchargér des plugins depuis Asset Store, ou meme creer vos propres plugins avec GDScript. Pour faire le premier, il faudra téléchargér les projets depuis l'Asset Store dans le gestionnaire et les importer.

### Rendu

Godot 4 possede trois moteurs de rendu:

> **Forward+**: Le plus avancé, uniquement adapté aux plateformes de bureau. Il utilise **Vulkan**, **Direct3D 12**, ou **Metal** comme pilote de rendu et pour le backend, **RenderingDevice**

> **Mobile**: Il a moins de fonctionnalités que **Forward+**, mais rend des scenes simples plus rapidement. Adapté aux plateformes de bureau et mobiles. Il utilise le meme pilote et backend que Forward+

> **Compatibilité (ou Compatibilité GL)**: Le moins avance des trois, adapté aux plateformes de bureau bas de gamme et aux plateformes mobiles. Il utilise **OpenGL** comme driver de rendu

### Scripts

Godot propose 3 façons d'écrire du code : **GDScript**, **C#** et **GDExtension**.
> **GDScript** : Langage de programmation propre à Godot, conçu spécialement pour le développement de jeux et inspiré notamment de Python par sa syntaxe simple et lisible. Il ressemble à Python, mais possède ses propres fonctionnalités et n'est pas une variante de celui-ci.
> **C**# : On peut choisir C# pour profiter de ses outils, de son écosystème et de ses fonctionnalités, particulièrement si l'on possède déjà de l'expérience avec ce langage. Cependant, les projets Godot utilisant C# ne peuvent pas être exportés vers le Web (navigateur) dans Godot 4.x.
> **GDExtension** : Permet d'étendre Godot avec du code compilé écrit dans des langages comme C ou C++, notamment pour intégrer des bibliothèques externes ou améliorer les performances. Elle n'est généralement pas nécessaire pour un jeu classique, puisque GDScript et C# suffisent à la plupart des projets.

## Physique et collisions. 

Godot possède des moteurs physiques 2D et 3D permettant de simuler les interactions entre les objets. Il prend notamment en charge les corps statiques, rigides et contrôlables, les articulations ainsi que la détection des collisions.

## Animation.

Godot permet d'animer pratiquement n'importe quelle propriété d'un objet grâce à des interpolations personnalisables. Il prend également en charge la cinématique directe et inverse, les courbes de Bézier et l'exécution de fonctions pendant une animation.

Les autres fonctionnalités (audio, navigation, réseau, interface graphique, XR et rendu graphique) sont présentées dans la liste complète de la documentation officielle.


## Programmation avec GDScript
<!-- https://docs.godotengine.org/fr/4.x/tutorials/scripting/gdscript/gdscript_basics.html -->

### Identifiants

Les identifiants de Godot peuvent utiliser des lettres a-z et A-Z, les chiffres 0-9 et le symbole _. L'identifiant ne peut pas commencer par une chiffre. L'identifiant peut aussi contenir la majorité des caractères Unicode qui font partie de UAX#31.

### Mots-clés

La liste des mots-clés supportés par Godot.

![MotsCles](../../images/motscle1.PNG)
![MotsCles](../../images/motscle2.PNG)

### Opérateurs

La liste des opérateurs sur Godot.

![Operateurs](../../images/operateurs1.PNG)
![Operateurs](../../images/operateurs2.PNG)

### Littéraux

Exemples de littéraux sur Godot.

![Litteraux](../../images/litteraux.PNG)

\$NodePath et %UniqueNode ne sont pas des littéraux. Ils sont des abréviations pour get_node("NodePath") et get_node("%UniqueNode"). Le symbole _ peut également être utilisé pour rendre les nombres entier et flottants plus visibles.

Littéraux de chaînes régulières sur Godot

![LitReg](../../images/litterauxReg.PNG)

### Annotations

Les annotations sont des jetons spéciaux qui servent de modificateurs pour un script entier, une déclaration, une instruction ou un emplacement dans le code source. Il commence par @ et il est suivi par un nom. Si une constante est compatible avec le type d'argument requis par l'annotation, elle peut être utilisée comme valeur de cet argument. Les annotations peuvent être écrites ligne par ligne ou sur la même ligne. L'annotation @onready permet d'initialiser les variables quand la fonction _ready est appelée sans devoir les initialiser dans _ready manuellement.

### Commentaires

Tout ce qui est entre un # et la fin de la ligne est un commentaire. Les commentaires peuvent contenir des mots-clés. Ces mots-clés doivent être en majuscules pour être reconnus.
- Les mots-clés critiques, qui apparaissent en rouge, sont: ALERT, ATTENTION, CAUTION, CRITICAL, DANGER, SECURITY
- Les mots-clés d'avertissement, qui apparaissent en jaune, sont: BUG, DEPRECATED, FIXME, HACK, TASK, TBD, TODO, WARNING
- Les mots-clés d'information, qui apparaissent en vert, sont: INFO, NOTE, NOTICE, TEST, TESTING

Tout ce qui est entre un ## et la fin de la ligne est un commentaire de documentation. Il doit être placé directement au-dessus d'un élément documentable ou en haut d'un fichier. Ce commentaire va apparaitre dans la documentation du script et dans la description de l'inspecteur d'une variable exportée.

### Régions de code

Les régions de code sont des commentaires spéciaux. Il commence avec #region et termine avec #endregion. Il est possible de le réduire et de le développer en cliquant sur une flèche qui apparaît dans un carré violet à gauche du commentaire.

### Continuation de la ligne

Pour continuer une ligne de code sur une autre ligne, il suffit d'utiliser un \ à la fin d'une ligne.

### Types intégrés

Les types intégrés sont transmis comme valeurs. À chaque affectation ou transmission comme argument aux fonctions, une copie est créée. Object, Array, Dictionary et les tableaux compacts sont transmis par référence. Il est possible de créer une copie d'eux avec duplicate().
- Les types intégrés basiques sont: null, bool, int, float, String, StringName, NodePath.
- Les types intégrés vectoriels sont: Vector2, Vector2i, Rect2, Vector3, Vector3i, Vector4, Vector4i, Transform2D, Plane, Quaternion, AABB, Basis, Transform3D.
- Les types intégrés dans le moteur sont: Color, RID, Object.
- Les types de conteneurs intégrés sont: Array, Tableaux typés, Tableaux compacts, Dictionary, Typed dictionaries, Signal, Callable.

### Variables

Les variables sont créées avec le mot-clé var. Ils peuvent avoir une spécification de type. Pour spécifier un type, il faut mettre un : après la variable qui est suivi par le type. Le type peut être déduit si la variable est initialisée dans la déclaration. La déduction de type est seulement possible si la valeur a un type défini.

Ordre d'initialisation pour les variables membres
- Valeur null pour les variables et objets non typés et valeur par défaut du type pour les variables avec un type.
- Attribution de valeurs, de haut en bas, dans le script
- La methode _init()
- Attribution des valeurs exportées
- Les variables @onready sont initialisées pour les classes dérivées de Node
- La méthode _ready() est appelée pour les classes dérivées de Node

Les variables statiques appartiennent à la classe. On peut accéder à une variable statique depuis n'importe quelle fonction. On ne peut pas appliquer @onready et @export sur des variables statiques. Elles peuvent avoir des indices de type, des setters et des getters. Une variable statique d'une classe parente est accessible depuis une classe enfant. Les variables statiques empêchent le déchargement d'un script. Il faut placer @static_unload au début du script avant class_name pour nettoyer les données que les variables statiques stockent.

Pour la conversion de type, il faut utiliser l'opérateur de conversion as. Si la valeur est du même type ou l'enfant est du même type, le résultat va être le même objet. La conversion de type donne une valeur null si la valeur n'est pas un type enfant. Les types intégrés sont convertis par force ou le moteur donne une erreur. La conversion de type est aussi utile pour avoir des variables mieux typées quand on travaille avec l'arborescence des scènes.

### Constantes

Les constantes désignent des valeurs qui ne changent pas après leur assignation. On utilise le mot-clé const pour créer les constantes. Il est aussi possible d'utiliser le mot-clé enum pour créer des constantes consécutives facilement. Si un nom est attribué à un enum, toutes les clés vont être mises dans un constant Dictionary de ce nom. Donc il est possible d'utiliser les méthodes constantes d'un dictionnaire à partir d'un enum nommé. Ceci est seulement possible pour les enums de GDScript et non ceux des classes natives.

### Fonctions

La valeur de retour par défaut d'une fonction dans Godot est null. Il y a une variable self qui permet d'accéder aux membres de la classe, mais il n'est pas requis d'être utilisé. Pour référencer une fonction, il faut utiliser .call(). Sur Godot, il est possible d'utiliser des fonctions lambda, des fonctions statiques, des fonctions variadiques et des fonctions abstraites.

### Instructions et flux de contrôle

Une expression est une séquence ordonnée d'opérateurs et d'opérandes qui renvoie une valeur.
![Expressions](../../images/expressions.PNG)

On peut utiliser if, elif et else pour créer des conditions, while et for pour créer des boucles, et match pour réaliser un branchement.

Le mot-clé match regarde si une valeur testée correspond à un motif. Il existe des motifs littéraux, des motifs d'expression, des motifs génériques, des motifs de liaison, des motifs de tableau, des motifs de dictionnaire et des motifs multiples. Il est aussi possible d'ajouter une expression de garde pour ajouter une condition supplémentaire à une branche.

```gdscript
match x:
	1:
		print("We are number one!") # Motif littéral
	TYPE_FLOAT:
		print("float") # Motif d'expression
	[]:
		print("Empty array") # Motif de tableau
	{"name": "Dennis", "age": var age}:
		print("Dennis is ", age, " years old.") # Motif de dictionnaire
	"Sword", "Splash potion", "Fist":
		print("Yep, you've taken damage") # Motifs multiples
	var new_var when new_var == "Pattern Guard":
		print("It's something else: ", new_var) # Motif de liaison avec expression de garde
	var new_var:
		print("It's something else: ", new_var) # Motif de liaison
	_:
		print("It's not 1 or 2. I don't care to be honest.") # Motif générique
```

### Classes

Pour donner un nom à une classe, il faut utiliser le mot-clé class_name. On peut aussi utiliser l'annotation @icon pour donner une icône à la classe dans l'éditeur. On peut utiliser les classes nommées sans load ou preload dans d'autres scripts. Il faut utiliser l'annotation @abstract pour faire une classe abstraite. Une classe, en utilisant le mot-clé extends, peut hériter d'une classe globale, d'une autre classe ou d'une classe interne à l'intérieur d'un autre fichier de classe. Cependant, l'héritage multiple n'est pas possible. On utilise le mot-clé super pour accéder aux fonctions dans une classe parente. On utilise _init pour le constructeur de la classe et _static_init pour faire un constructeur statique. Les classes internes sont définies avec le mot-clé class et sont instanciées avec (Nom de la classe).new().

### Exports

L'exportation est faite avec les annotations. Les propriétés exportées sont modifiables dans l'éditeur de propriétés. Les annotations d'exportation sont @export, @export_group, @export_subgroup, @export_category, @export_custom, @export_file, @export_dir, @export_global_file, @export_global_dir, @export_multiline, @export_range, @export_exp_easing, @export_color_no_alpha, @export_node_path, @export_flags, @export_flags_2d_physics, @export_flags_2d_render, @export_flags_2d_navigation, @export_enum, @export_storage et @export_tool_button.

### Propriétés (setters et getters)

Godot utilise les mots-clés set et get pour modifier et récupérer la valeur d'une variable après son initialisation. Pour utiliser des fonctions existantes comme setter et getter, il faut utiliser une syntaxe alternative:
```gdscript
var my_prop: get = get_my_prop, set = set_my_prop
```

### Mode tool(outil)

Il faut placer l'annotation @tool en haut du fichier pour exécuter des scripts dans l'éditeur.

### Gestion de la mémoire

La classe RefCounted et toutes les classes qui en héritent sont libérées quand elles ne sont plus utilisées. Les instances de classes qui ne sont pas RefCounted se libèrent avec free() ou queue_free() pour les nœuds. La fonction weakref() permet de créer une référence faible à un objet sans empêcher la libération automatique de cet objet.


## Différences entre 2D et 3D dans Godot.

### 2D

Godot contient un moteur de rendu dédié, un système physique et des fonctionnalités conçues spécifiquement pour la 2D. Il faut utiliser l'espace de travail 2D pour faire les scènes 2D, créer des niveaux ou créer des interfaces utilisateurs. Pour utiliser l'espace de travail 2D, il faut soit sélectionner un nœud 2D dans l'arborescence des scènes, soit utiliser le sélecteur d'espace de travail situé en haut de l'éditeur. L'éditeur contient des tabulations pour changer de scènes. Dans la fenêtre d'affichage 2D, il est possible de déposer des nœuds compatibles. Sans touche, le nœud est ajouté comme frère. S'il s'agit du nœud racine, il est ajouté comme enfant. Avec SHIFT appuyé, le nœud est ajouté comme enfant du nœud sélectionné. Avec ALT appuyé, le nœud est ajouté comme enfant du nœud racine. Avec les deux appuyés, le type de nœud est sélectionnable.

La barre d'outils contient Mode Sélection (Q), Mode Déplacement (W), Mode Rotation (E), Mode Mise à l’échelle (S), Afficher la liste des nœuds sélectionnables à la position du clic, Pivot de rotation, Mode Panoramique (G), Mode Règle, Utiliser l’alignement intelligent, Utiliser l’alignement sur la grille, Utiliser l’alignement de rotation, Utiliser l’alignement d’échelle, Alignement relatif, Utiliser l’alignement au pixel, Alignement intelligent, Configurer l’alignement, Verrouiller les nœuds sélectionnés (Ctrl + L), Grouper les nœuds sélectionnés (Ctrl + G), Options du squelette et Menu Affichage.

Il y a seulement les axes x et y dans l'éditeur 2D. Dans la fenêtre d'affichage, il y a une ligne rouge et une ligne verte. Rouge est pour l'axe x et vert est pour l'axe y. À droite et en bas signifient les directions positives. L'intersection de ces lignes est l'origine : x : 0 et y : 0.

Dans la fenêtre d'affichage, un clic du bouton du milieu permet de glisser la vue. Le bouton en haut à gauche permet de centrer le nœud sélectionné sur l'écran. Les barres noires en haut et à gauche de la vue sont des règles qui permettent de s'orienter. S'il y a au moins un nœud dans la scène, il est possible de créer un guide en glissant les règles vers la fenêtre d'affichage. Le menu d'affichage contient Grille, Afficher les repères temporaires, Afficher les règles, Afficher les guides, Afficher l’origine, Afficher la fenêtre d’affichage, Gizmos (indicateurs visuels), Centrer la sélection, Adapter la vue à la sélection, Effacer les guides, Aperçu de l’échelle du canevas, Aperçu du thème.

CanvasItem est le nœud pour le 2D, Node2D est le nœud pour les objets de jeu 2D et Control est le nœud pour les GUI. Il est possible d'utiliser des nœuds 3D dans une scène 2D en utilisant un SubViewport.

### 3D

Dans Godot, la plupart des nœuds dans le 2D et le 3D sont similaires. Pour utiliser l'espace de travail 3D, il faut soit sélectionner un nœud 3D dans l'arborescence des scènes, soit utiliser le sélecteur d'espace de travail situé en haut de l'éditeur. L'éditeur contient des tabulations pour changer de scènes.

La barre d'outils contient Mode Transformation (Q), Mode Déplacement (W), Mode Rotation (E), Mode Mise à l’échelle (R), Mode Sélection (V), Afficher la liste des nœuds sélectionnables à l’emplacement du clic, Mode Règle (M), Verrouiller les nœuds sélectionnés (Ctrl + L), Grouper les nœuds sélectionnés (Ctrl + G), Utiliser l’espace local (T), Utiliser le mode Trackball (U), Préserver la transformation des enfants (P), Utiliser l’alignement (Y), Activer l’aperçu de la lumière du soleil, Activer l’aperçu de l’environnement, Modifier les paramètres du soleil et de l’environnement (trois points), Menu Transformation, Aligner l’objet sur le sol, Boîte de dialogue Transformation, Paramètres d’alignement et Menu Affichage.

Il y a les axes x, y et z dans l'éditeur 3D. Dans la fenêtre d'affichage, il y a trois lignes. La ligne rouge est pour l'axe x, la coordonnée qui signifie les côtés. La ligne verte est pour l'axe y, la coordonnée qui signifie le haut et le bas. La ligne bleue est pour l'axe z, la coordonnée qui signifie l'avant et l'arrière. Pour déplacer un objet sur un axe, il faut maintenir un clic sur sa flèche et glisser sur l'axe. Il est aussi possible de cliquer et maintenir sur un arc pour faire pivoter un objet.

Dans la fenêtre d'affichage, un clic du milieu permet d'orbiter autour du centre de ce qui est sur l'écran. Ceci est aussi possible en maintenant un clic droit sur l'outil de manipulation qui est situé en haut à droite de la fenêtre d'affichage. Un clic gauche sur l’un des cercles colorés permet d’activer la vue orthogonale correspondante et de mettre à jour le menu des vues de la fenêtre d’affichage. Il est possible d'activer la vue en perspective sur le menu d'affichage de la fenêtre d'affichage. Avec un clic droit sur la fenêtre d'affichage ou avec SHIFT+F, il est possible d'aller en mode observation libre. Il faut utiliser les touches WASD pour se déplacer, E pour aller en haut et Q pour aller en bas. Pour quitter ce mode, il suffit de refaire un clic droit sur la fenêtre d'affichage ou d'utiliser SHIFT+F. Dans le mode observation libre, il est possible d'utiliser SHIFT et ALT pour augmenter et diminuer la vitesse temporairement. Pour un changement de vitesse permanent, il suffit d'utiliser la molette de souris vers le haut pour l'augmenter et vers le bas pour le réduire.

Node3D est le nœud pour tout ce qui est 3D. Contrairement au 2D, où le chargement du contenu image et le dessin sont simples, les contenus 3D doivent être créés avec des outils 3D spéciaux. Il est possible d'importer des modèles 3D créés avec des outils externes dans Godot. Il est aussi possible de créer du geometry directement à l'aide de ArrayMesh. Il faut juste créer des tableaux et utiliser la fonction ArrayMesh.add_surface_from_arrays(). Pour créer un simple geometry, il suffit d'utiliser ImmediateMesh dans un nœud MeshInstance3D. Pour faire un jeu 2D dans un environnement 3D, il faut utiliser une caméra fixe qui ne pivote pas et des nœuds comme Sprite3D et AnimatedSprite3D.

Godot offre un nœud WorldEnvironment qui permet de modifier la couleur d’arrière-plan, de choisir le mode d’arrière-plan et d’appliquer plusieurs effets de post-traitement intégrés. Une scène 3D qui manque de WorldEnvironment ou de DirectionalLight3D utilise un aperçu pour l’environnement et la lumière. Cet aperçu est seulement visible dans l’éditeur et peut être annulé si l’icône dans le menu est appuyée. Pour afficher les objets de la scène, il faut avoir le nœud Camera3D. Les caméras peuvent fonctionner en projection orthogonale ou perspective. Les caméras sont associées à une fenêtre d'affichage parente ou grand-parente. La racine de l'arborescence de la scène est une fenêtre d'affichage, alors les caméras vont s’afficher sur la racine par défaut. Pour afficher une autre fenêtre d’affichage, il faut ajouter une caméra comme enfant à cette dernière. La première caméra qui entre dans l'arborescence de la scène deviendra la caméra active. La propriété <<current>> change la caméra active. Si une caméra active quitte, la première caméra dans l'arborescence deviendra la caméra active.

## Sources.

https://docs.godotengine.org/en/stable/
https://docs.godotengine.org/en/stable/tutorials/2d/introduction_to_2d.html
https://docs.godotengine.org/en/stable/tutorials/3d/introduction_to_3d.html
https://docs.godotengine.org/fr/4.x/getting_started/step_by_step/nodes_and_scenes.html?trk=article-ssr-frontend-pulse_little-text-block
https://docs.godotengine.org/fr/4.x/engine_details/architecture/godot_architecture_diagram.html
https://docs.godotengine.org/fr/4.x/getting_started/step_by_step/signals.html
https://fr.wikipedia.org/wiki/Couplage_(informatique)
https://docs.godotengine.org/fr/4.x/tutorials/scripting/gdscript/gdscript_basics.html
https://docs.godotengine.org/fr/4.x/tutorials/scripting/gdscript/gdscript_exports.html#doc-gdscript-exports
https://docs.godotengine.org/fr/4.x/about/list_of_features.html
