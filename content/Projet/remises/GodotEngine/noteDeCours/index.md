+++
title = "Notes de cours"
weight = 2
+++

## 1. Introduction

![Alt text](godot1.png)

#### Qu'est-ce que Godot Engine ?

Godot Engine est un moteur de développement de jeux vidéo gratuit et libre (open source), conçu pour créer des expériences interactives en deux dimensions (2D) comme en trois dimensions (3D). Il intègre un environnement de création complet regroupant des outils de conception visuelle, d'animation, de programmation et de gestion audio. Publié sous licence MIT, Godot se démarque par sa totale gratuité : les développeurs peuvent l'utiliser, le modifier et commercialiser leurs œuvres sans jamais payer de redevances. Pour coder les mécaniques de jeu, il supporte nativement le `GDScript` et le `C#`, ainsi que le `C++` via son système d'extensions. De plus, il facilite le déploiement multiplateforme vers Windows, macOS, Linux, Android, iOS et le Web.

#### À quoi sert un moteur de jeu vidéo ?

Un moteur de jeu vidéo est un cadre logiciel centralisant les technologies indispensables à la conception et à l'exécution d'un jeu. Sa pertinence réside dans le gain de temps considérable qu'il procure : au lieu de programmer manuellement les fondations techniques à partir de zéro, les créateurs s'appuient sur des systèmes déjà optimisés. Un moteur gère notamment :

- **Le rendu graphique** : affichage des images, modèles 3D, lumières et effets visuels.

- **La physique** : calcul des collisions, de la gravité et des trajectoires.

- **L'audio** : lecture synchronisée des musiques et bruitages.

- **Les entrées et l'exportation** : détection des commandes (clavier, souris, manette) et compilation vers diverses plateformes.

Grâce à cette base robuste, les équipes peuvent concentrer leurs efforts sur la jouabilité et la direction artistique.

## 2. Architecture et fonctionnement de Godot

Godot repose sur une architecture modulaire articulée autour de quatre concepts clés qui favorisent la séparation des responsabilités et la réutilisation du code.

### 2.1 Le système de nœuds (Nodes)

Un nœud est la brique élémentaire d'un jeu dans Godot. Chaque nœud possède une responsabilité précise, des propriétés configurables dans l'inspecteur et la capacité d'accueillir un script. Organisés selon une hiérarchie d'héritage de classes, les nœuds se divisent en plusieurs familles : généraux (`Node`), 2D (`Node2D`), 3D (`Node3D`), physiques (`RigidBody2D`), d'interface (`Control`, `Button`) et audio (`AudioStreamPlayer`).

- **`Sprite2D`** : affiche une image ou une texture 2D (propriétés : `texture`, `position`, `scale`).

- **`Camera2D`** : définit la portion de l'écran visible par le joueur et suit ses déplacements.

- **`CharacterBody2D`** : gère un personnage contrôlé par l'utilisateur ainsi que ses collisions via des méthodes intégrées comme `move_and_slide()`.

- **`Timer`** : permet de déclencher un événement après un certain délai ou à intervalles réguliers.

- **`ProgressBar`** : permet de représenter visuellement une valeur, comme les points de vie d'un personnage.

- **`CanvasLayer`** : permet de gérer différentes couches d'affichage, notamment pour les interfaces et les arrière-plans.

- **`Path2D`** : permet de définir un chemin dans un environnement 2D.

- **`PathFollow2D`** : permet de déterminer une position le long d'un chemin défini par un `Path2D`.

![Alt text](godot2.png)

### 2.2 Les scènes (Scenes)

Une scène est un regroupement hiérarchique de nœuds enregistré dans un fichier (`.tscn`) pour former une entité complète et autonome. Alors que le nœud représente un composant isolé, la scène assemble plusieurs nœuds aux rôles complémentaires. Par exemple, une scène `Personnage.tscn` combine un nœud racine `CharacterBody2D` (mouvement) avec des enfants `Sprite2D` (apparence), `CollisionShape2D` (boîte de collision) et `AnimationPlayer` (animations). L'atout majeur des scènes est leur réutilisabilité : une scène d'ennemi peut être dupliquée dans l'éditeur ou générée dynamiquement en cours de partie via les méthodes `preload()`, `instantiate()` et `add_child()`, évitant ainsi toute duplication de code.

Voici un exemple d'instanciation d'une scène par programmation :

```gdscript
func spawn_enemy():
    var enemy_scene = preload("res://enemy.tscn")
    var enemy = enemy_scene.instantiate()
    add_child(enemy)
```

Dans cet exemple :

- `preload()` permet de charger la ressource contenant la scène.
- `instantiate()` permet de créer une nouvelle instance de cette scène.
- `add_child()` permet d'ajouter cette instance comme enfant du noeud courant.

Ce mécanisme est particulièrement utile lorsqu'on souhaite faire apparaître plusieurs ennemis ou projectiles en cours de partie.

![Alt text](godot3.png)

### 2.3 L'arbre de scènes (Scene Tree)

L'arbre de scènes structure l'ensemble des nœuds actifs d'un jeu selon une arborescence partant d'un nœud racine (`Root Node`). Les relations parent-enfant dictent le comportement spatial et logique. Par défaut, un noeud spatial hérite des transformations (`position`, `rotation`) de son parent lorsque celui-ci est compatible. Un noeud enfant est également automatiquement détruit si son parent est supprimé de la mémoire. De plus, chaque nœud suit un cycle de vie précis rythmé par des fonctions automatiques (`callbacks`) : `_init()` à la création, `_enter_tree()` à l'insertion dans l'arbre, `_ready()` lorsque le nœud et ses enfants sont initialisés, `_process(delta)` à chaque image rendue, `_physics_process(delta)` à fréquence fixe pour la physique, et `_exit_tree()` lors du retrait.

![Alt text](godot4.png)

### 2.4 Les signaux (Signals)

Les signaux assurent une communication événementielle entre les nœuds sans créer de dépendances rigides (faible couplage). Plutôt que de vérifier constamment l'état d'un objet, un nœud émet un signal lorsqu'un événement survient (ex. : `body_entered` sur une zone ou `timeout` sur un chronomètre), et les nœuds abonnés exécutent une fonction en réaction. Par exemple, pour détecter un clic sur un bouton dans une interface, on connecte son signal intégré `pressed` à une méthode de réception :

![Alt text](godot5.png)

```gdscript
extends Control

func _ready():

    $Button.pressed.connect(_on_button_pressed)

func _on_button_pressed():

    print("Le bouton a été pressé !")
```

## 3. Langages de programmation et scripts

Pour programmer les comportements et les mécaniques d'un jeu, Godot prend officiellement en charge deux langages principaux : `GDScript` et `C#`.

### 3.1 GDScript

`GDScript` est un langage orienté objet créé sur mesure pour Godot et directement intégré à son éditeur. Sa syntaxe claire, basée sur l'indentation obligatoire plutôt que sur les accolades, s'inspire fortement de Python. Toutefois, contrairement à Python qui est un langage généraliste, `GDScript` intègre nativement les types, les nœuds et les signaux du moteur. Il offre un typage progressif (dynamique par défaut ou statique optionnel). Ses principaux avantages sont sa prise en main rapide et l'absence de compilation manuelle. En revanche, il demeure exclusif à Godot, dispose d'un écosystème externe limité et s'avère moins performant que les langages compilés pour des calculs intensifs.

### 3.2 Support de C#

Grâce à l'intégration de la plateforme `.NET` (via l'édition Godot `.NET`), les développeurs peuvent également écrire des scripts compilés en `C#` (fichiers `.cs`), idéalement à l'aide d'un éditeur externe comme Visual Studio Code. Contrairement au `GDScript` qui permet le typage dynamique ou statique et la convention `snake_case` (`move_and_slide()`), `C#` impose un typage statique strict et adopte le `PascalCase` (`MoveAndSlide()`). `C#` peut être intéressant pour les équipes expérimentées, les projets complexes nécessitant une architecture logicielle rigoureuse, les traitements gourmands en ressources ou l'accès aux vastes bibliothèques `.NET`. Sa principale limitation actuelle réside dans l'impossibilité d'exporter vers le Web sous Godot 4.

![Alt text](godot6.png)

| **Critère** | **GDScript (`.gd`)** | **C# (`.cs`)** |
| --- | --- | --- |
| **Syntaxe et typage** | Inspirée de Python, typage progressif | Syntaxe C#, typage statique strict |
| **Convention de nommage** | `snake_case` (ex. `move_and_slide`) | `PascalCase` (ex. `MoveAndSlide`) |
| **Exécution et éditeur** | Interprété, éditeur intégré à Godot | Compilé (`.NET`), éditeur externe recommandé |

### 3.3 Exemple de programmation

Ce script `GDScript`, attaché à un nœud `CharacterBody2D` (accompagné d'un `Sprite2D` et d'un `CollisionShape2D`), permet de déplacer un personnage en 2D à l'aide des touches directionnelles :

```gdscript
extends CharacterBody2D

@export var vitesse: float = 300.0

func _physics_process(delta):

    var direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")

    velocity = direction * vitesse

    move_and_slide()
```

L'annotation @export expose la vitesse dans l'inspecteur. À chaque pas physique, Input.get_vector() capture les touches pressées pour calculer le vecteur velocity, tandis que move_and_slide() applique le mouvement en gérant automatiquement les collisions.

![Alt text](godot7.png)

## 4. Création et gestion d'un projet
Godot propose un environnement de développement intégré regroupant l'ensemble des outils requis pour concevoir, tester et organiser un jeu vidéo.

### 4.1 Interface de développement

* **Gestionnaire de projets :** fenêtre d'accueil permettant de créer, importer ou ouvrir des projets en configurant leur répertoire et le moteur de rendu (`Forward+`, `Mobile` ou `Compatibility`) selon le matériel ciblé.
* **Éditeurs 2D et 3D :** espaces visuels dédiés à l'assemblage des scènes, travaillant respectivement sur les axes X/Y (jeux de plateforme, interfaces) et X/Y/Z (caméras, éclairages, environnements tridimensionnels).
* **Inspecteur de propriétés :** panneau permettant de modifier en temps réel les paramètres du nœud sélectionné (transformations, textures, physique) ainsi que les variables de script déclarées avec `@export`.
* **Système de fichiers :** explorateur affichant l'arborescence réelle du projet depuis la racine `res://` pour naviguer, créer ou déplacer les fichiers.
* **Débogueur :** outil d'analyse en cours d'exécution affichant les erreurs, les avertissements, les points d'arrêt (`breakpoints`), l'état des variables et le profileur de performances.

![Alt text](godot8.png)

![Alt text](godot9.png)

### 4.2 Ressources et fichiers

Les éléments multimédias d'un jeu sont traités comme des ressources (`Resources`) partageables entre plusieurs nœuds :

* **Textures et images :** fichiers PNG, JPEG ou WebP utilisés pour habiller les personnages, décors, interfaces ou feuilles de sprites (`Sprite Sheets`).
* **Sons et musiques :** fichiers WAV, Ogg Vorbis ou MP3 lus via les nœuds `AudioStreamPlayer` (et leurs variantes 2D/3D spatialisées) pour les bruitages et ambiances.
* **Modèles 3D :** objets comprenant géométrie, matériaux, textures et squelettes d'animation, importés idéalement au format glTF 2.0 (ou FBX/OBJ) depuis des logiciels comme Blender.
* **Polices et animations :** typographies (TTF, OTF) appliquées aux textes d'interface, et séquences animées pilotées par `AnimatedSprite2D`, `AnimationPlayer` ou `AnimationTree`.

![Alt text](godot10.png)

### 4.3 Gestion des ressources

L'importation s'effectue par simple glisser-déposer dans le panneau `FileSystem`. Godot convertit alors automatiquement les fichiers dans un répertoire caché (`res://.godot/imported/`) selon des paramètres réglables (compression, mipmaps). Pour maintenir un projet propre et compatible avec un gestionnaire de versions comme Git, il est recommandé d'organiser les dossiers par catégories explicites (`scenes/`, `scripts/`, `assets/`). Enfin, la réutilisation optimise la mémoire : une même ressource ou scène peut être assignée dans l'inspecteur, chargée à la compilation avec `preload()` ou dynamiquement en cours de jeu avec `load()`.

![Alt text](godot11.png)

## 5. Développement de jeux 2D et 3D

### 5.1 Physique et collisions

Comme nous l'avons mentionné précédemment, Godot possède un moteur physique qui nous permet, entre autres, de gérer les déplacements, les collisions, la gravité et les forces appliquées aux objets. Nous n'avons donc pas besoin de programmer tous ces mécanismes à partir de zéro.

#### Les différents types de corps physiques

Selon le comportement que nous voulons donner à un objet dans notre jeu, nous pouvons utiliser différents types de noeuds.

| Noeud | Description | Exemple d'utilisation |
|---|---|---|
| `CharacterBody2D` | Permet de contrôler les déplacements d'un objet par programmation tout en gérant ses collisions. | Personnages et ennemis |
| `StaticBody2D` | Utilisé principalement pour les objets immobiles avec lesquels d'autres objets peuvent entrer en collision. | Murs, arbres et plateformes |
| `RigidBody2D` | Permet de créer des objets dont les mouvements sont calculés par le moteur physique en fonction des forces appliquées. | Ballons et caisses |
| `Area2D` | Permet de détecter la présence d'autres objets dans une zone sans bloquer leurs déplacements. | Zones de dégâts, de détection ou de déclenchement d'événements |

![Les différents types de noeuds de collisions](godot12.png)

Il faut toutefois noter que `Area2D` n'est pas réellement un corps physique, mais plutôt une zone de détection. Tous ces noeuds possèdent également leurs équivalents en 3D.

#### Les formes de collision (CollisionShape2D)

Lorsqu'on ajoute une image représentant un objet ou un personnage dans notre jeu, celle-ci ne possède pas automatiquement de collisions. C'est pour cette raison qu'on utilise le noeud `CollisionShape2D`.

Il est possible de lui attribuer différentes formes directement dans l'inspecteur, par exemple :

- `CircleShape2D` : cercle.
- `RectangleShape2D` : rectangle.
- `CapsuleShape2D` : capsule.

La forme de collision ne doit pas nécessairement couvrir toute l'apparence visuelle d'un objet. Par exemple, dans un jeu 2D avec une vue de dessus, on peut utiliser une forme circulaire au niveau des pieds d'un personnage pour gérer ses collisions avec les obstacles.

![Forme de collision d'un personnage](godot13.png)

Le noeud `CollisionShape2D` peut également être utilisé avec une `Area2D`. Dans ce cas, la forme représente une zone de détection plutôt qu'un obstacle physique.

Par exemple, on pourrait ajouter une zone de détection autour d'un personnage afin de déterminer s'il doit subir des dégâts lorsqu'un ennemi entre dans cette zone. On appelle généralement cette zone une `HurtBox`.

![Exemple de zone de détection des dégâts](godot14.png)

#### Les couches et masques de collision (Layers et Masks)

Dans un jeu vidéo, nous ne voulons pas nécessairement que tous les objets interagissent entre eux. Godot met donc à notre disposition 32 couches de collision que nous pouvons configurer selon nos besoins.

- **Collision Layer** : permet de définir à quelles couches appartient un objet.
- **Collision Mask** : permet de définir quelles couches cet objet cherche à détecter.

Prenons l'exemple d'un jeu dans lequel un personnage peut perdre des points de vie lorsqu'il entre en contact avec un ennemi. Nous voulons que notre zone de détection détecte les ennemis, mais pas les éléments du décor. 

Pour cela, nous pouvons placer les éléments du décor sur la couche 1 et les ennemis sur la couche 2. Il suffit ensuite de configurer le masque de collision de notre zone de détection pour qu'elle détecte uniquement les objets appartenant à la couche 2.

Ces configurations peuvent être faites dans l'inspecteur, sans avoir à modifier notre code.

![Configurations des couches et masques de collision](godot15.png)

### 5.2 Animation

Godot possède également des outils permettant de créer et de gérer des animations directement dans l'éditeur. On peut, par exemple, animer un personnage, déplacer un objet ou modifier progressivement sa taille, sa rotation ou  sa couleur.

#### Les différents outils d'animation

| Noeud | Description |
|---|---|
| `AnimatedSprite2D` | Permet de créer une animation en affichant une succession d'images. |
| `AnimationPlayer` | Permet d'animer différentes propriétés d'un ou de plusieurs nœuds au fil du temps. |
| `AnimationTree` | Permet de gérer des transitions plus complexes entre plusieurs animations. |

Avec `AnimationPlayer`, il est possible de créer des animations à l'aide d'une ligne du temps (Timeline) et d'images clés (Keyframes). Ces dernières permettent de définir la valeur d'une propriété à différents moments de l'animation.

![Interface d'animation dans Godot](godot16.png)

#### Utilisation des animations dans un jeu

Nous n'avons pas nécessairement besoin de créer toutes nos animations nous-mêmes. Il est possible d'utiliser des ressources contenant des animations déjà préparées et de les déclencher par programmation selon ce qui se passe dans le jeu.

Par exemple, un personnage pourrait posséder une animation de marche (`walk`) et une animation de repos (`idle`). On pourrait alors utiliser le code suivant pour déterminer quelle animation doit être jouée : 

```gdscript
if velocity.length() > 0.0:
    $AnimationPlayer.play("walk")
else:
    $AnimationPlayer.play("idle")
```

Dans cet exemple, on choisit l'animation selon que le personnage est en mouvement ou non. Le noeud `AnimationPlayer` est ici un enfant direct du personnage.

C'est principalement l'utilisation d'animations déjà existantes que nous allons pratiquer dans notre atelier.

### 5.3 Gestion des entrées (Input Map)

Dans un jeu vidéo, nous devons être en mesure de récupérer les entrées de l'utilisateur, que ce soit à partir d'un clavier, d'une souris ou d'une manette.

Pour cela, Godot possède un système appelé Input Map. Celui-ci nous permet de définir des actions auxquelles nous pouvons associer une ou plusieurs touches.

Par exemple, pour déplacer un personnage en 2D, nous pourrions définir les actions suivantes : 

| Action | Touche | Description |
|---|---|---|
| `move_up` | W | Déplacement vers le haut |
| `move_down` | S | Déplacement vers le bas |
| `move_left` | A | Déplacement vers la gauche |
| `move_right` | D | Déplacement vers la droite |

Ces actions peuvent être configurées directement dans les paramètres du projet.

![Configuration des actions dans l'Input Map](godot17.png)

L'avantage de ce système est que nous pouvons modifier les touches associées à une action sans avoir à modifier notre code. Il est également possible d'associer plusieurs touches ou boutons à une même action.

#### Récupérer les entrées par programmation

Godot met à notre disposition plusieurs méthodes permettant de récupérer les entrées de l'utilisateur.

| Méthode | Description |
|---|---|
| `Input.is_action_pressed()` | Vérifie si une action est actuellement maintenue. |
| `Input.is_action_just_pressed()` | Vérifie si une action vient d'être déclenchée. |
| `Input.is_action_just_released()` | Vérifie si une action vient d'être relâchée. |
| `Input.get_vector()` | Permet de récupérer un vecteur de direction à partir de quatre actions. |

Par exemple, pour récupérer la direction dans laquelle un personnage doit se déplacer, nous pouvons utiliser la méthode suivante : 

```gdscript
var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
```

Cette méthode nous retourne un `Vector2` représentant la direction du déplacement. Nous pouvons ensuite utiliser ce vecteur pour calculer la vitesse de notre personnage.

### 5.4 Caméra et déplacements

Dans un jeu vidéo, la caméra permet de définir la partie du monde que le joueur peut voir à l'écran. Selon le type de jeu que nous développons, celle-ci peut rester immobile, suivre un personnage ou encore se déplacer indépendamment de celui-ci.

Godot possède deux principaux noeuds permettant de gérer les caméras :

| Noeud | Description |
|---|---|
| `Camera2D` | Permet de gérer la partie visible d'une scène en 2D. |
| `Camera3D` | Permet de définir le point de vue du joueur dans un environnement en 3D. |

#### Suivre les déplacements d'un personnage

Comme nous l'avons vu précédemment, les noeuds spatiaux héritent par défaut des transformations de leurs parents compatibles. On peut donc ajouter un noeud `Camera2D` comme enfant d'un personnage afin que la caméra suive automatiquement ses déplacements, sans avoir à programmer ce comportement.

![Caméra associée à un personnage](godot18.png)

#### Configuration de la caméra

Plusieurs propriétés de la caméra peuvent être modifiées directement dans l'inspecteur.

- **Zoom** : permet de rapprocher ou d'éloigner la vue du joueur.
- **Position Smoothing** : permet de rendre les déplacements de la caméra plus fluides.
- **Limit** : permet de limiter les déplacements de la caméra à une certaine partie du monde.

Ces propriétés nous permettent d'adapter le comportement de la caméra selon les besoins de notre jeu.

## 6. Exportation et déploiement multiplateforme

### 6.1 Plateformes prises en charge

L'un des avantages de Godot est qu'il nous permet de développer un jeu à partir d'un même projet et de l'exporter vers différentes plateformes.

| Catégorie | Plateformes |
|---|---|
| Ordinateurs | Windows, macOS et Linux |
| Appareils mobiles | Android et iOS |
| Web | Navigateurs Web compatibles |
| Réalité mixte | visionOS (Apple Vision Pro) |

Il n'est donc pas nécessaire de recréer entièrement notre jeu pour chaque plateforme. Il faut toutefois tenir compte de certaines différences, notamment au niveau des contrôles, de la résolution de l'écran et des performances.

### 6.2 Fonctionnement de l'exportation

Godot possède un système d'exportation directement intégré à son éditeur. Celui-ci permet de générer une version du jeu qui peut être utilisée sans avoir à installer l'éditeur Godot.

Pour exporter un projet, il faut généralement :

1. Installer les modèles d'exportation (Export Templates).
2. Sélectionner la plateforme vers laquelle nous voulons exporter notre jeu.
3. Configurer les paramètres d'exportation.
4. Générer les fichiers nécessaires à la distribution du jeu.

![Menu d'exportation de Godot](godot19.png)

Le résultat de l'exportation dépend de la plateforme sélectionnée. Par exemple, on peut générer un fichier `.exe` pour Windows, un fichier `.apk` pour Android ou encore un ensemble de fichiers permettant d'exécuter notre jeu dans un navigateur Web.

### 6.3 Limitations

Bien que Godot permette d'exporter un même projet vers plusieurs plateformes, certaines d'entre elles nécessitent des outils supplémentaires ou présentent certaines limitations.

| Plateforme | Particularités et limitations |
|---|---|
| Android | Nécessite notamment les outils de développement Android et Java pour l'exportation depuis un ordinateur. |
| iOS | Nécessite un ordinateur sous macOS avec Xcode. |
| Web | Nécessite le moteur de rendu Compatibility. Les projets utilisant C# avec Godot 4 ne peuvent actuellement pas être exportés vers le Web. |
| Consoles | L'exportation vers les consoles commerciales nécessite généralement des solutions de portage supplémentaires et l'autorisation du fabricant. |

Il est donc important de déterminer les plateformes que nous souhaitons prendre en charge dès le début du développement afin de faire les bons choix technologiques.

## 7. Avantages et limitations de Godot

Comme tout moteur de jeu, Godot possède des avantages, mais également certaines limitations, pour ne pas dire désavantages, dont il faut tenir compte avant de commencer un projet.

#### Avantages

- **Gratuit et open source** : Godot est distribué sous la licence MIT et ne demande aucun abonnement ni redevance sur les revenus générés par nos jeux.
- **Accessible** : GDScript possède une syntaxe relativement simple, ce qui facilite l'apprentissage du moteur.
- **Architecture modulaire** : le système de noeuds et de scènes permet de réutiliser différentes parties d'un projet.
- **Développement 2D et 3D** : Godot possède des outils adaptés aux deux types de développement. 
- **Multiplateforme** : il est possible d'exporter un même projet vers plusieurs plateformes.

#### Limitations

- L'exportation vers les consoles commerciales nécessite des démarches et des outils supplémentaires.
- Certaines plateformes présentent des restrictions selon le langage de programmation utilisé.
- Certains projets complexes peuvent nécessiter le développement d'outils personnalisés ou l'utilisation d'extensions.

### 7.1 Comparaison avec les concurrents

Godot n'est évidemment pas le seul moteur de jeu disponible sur le marché. Parmi ses principaux concurrents, on retrouve Unity et Unreal Engine.

| Critère | Godot | Unity | Unreal Engine |
|---|---|---|---|
| Licence | Open source (MIT) | Propriétaire | Propriétaire |
| Coût | Gratuit | Gratuit sous certaines conditions, abonnements payants | Gratuit sous certaines conditions, redevances possibles |
| Programmation | GDScript, C# | C# | C++, Blueprints |
| Architecture | Nœuds et scènes | GameObjects et composants | Actors et composants |
| Développement | 2D et 3D | 2D et 3D | Principalement orienté 3D |

Le choix d'un moteur dépend donc principalement des besoins du projet, des connaissances de l'équipe et des plateformes ciblées.

Dans le cadre d'une introduction au développement de jeux vidéo, Godot représente un choix intéressant grâce à son accessibilité et à ses différents outils intégrés.

## 8. Conclusion

À travers ces notes de cours, nous avons découvert les principales fonctionnalités de Godot ainsi que son fonctionnement général. Nous avons notamment abordé son architecture basée sur les noeuds et les scènes, la programmation avec GDScript, la gestion des ressources, la physique, les animations et les entrées de l'utilisateur.

Bien que nous nous soyons principalement concentrés sur le développement en 2D, Godot possède également de nombreux outils permettant de développer des jeux en 3D.

Nous allons maintenant mettre en pratique plusieurs des notions abordées dans ces notes de cours à travers un atelier dans lequel nous réaliserons un jeu vidéo en 2D.

## 9. Sources et références bibliographiques

### Documentation officielle

- [Godot Engine – Site officiel](https://godotengine.org/)
- [Godot Engine – Documentation officielle](https://docs.godotengine.org/en/stable/)
- [Unity – Licences et abonnements](https://unity.com/products)
- [Unreal Engine – Licences](https://www.unrealengine.com/license)

### Travaux universitaires et articles

- [Mémoire de bachelor – Université de Tampere](https://trepo.tuni.fi/bitstream/handle/10024/227088/JarvenpaaSampo.pdf?sequence=2#page=29)
- [Mémoire universitaire – Brno University of Technology](https://dspace.vut.cz/server/api/core/bitstreams/63d461b4-2cd1-495f-86e6-3d164671622e/content#page=13)
- [Automaton Media – Interview sur Godot et son évolution](https://automaton-media.com/en/interviews/godot-engines-key-figures-answer-a-developers-questions-about-everything-from-console-porting-and-user-support-to-ai-and-the-engines-future/)

### Ressources pédagogiques complémentaires

- [GDQuest – Chaîne YouTube](https://www.youtube.com/channel/UCxboW7x0jZqFdvMdCFKTMsQ)