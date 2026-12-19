+++
title = "Notes de cours Unreal Engine"
weight = 2
+++

Notes de cours sur votre sujet.

Plan pour les notes de cours sur Unreal Engine

### 1. Introduction d'Unreal Engine

Unreal Engine est un moteur de jeu développé par Epic Games. Il permet de créer des environnements 3D avec des interactions pour son jeu. Il utilise le langage C++ pour ces outils de programation et un système de blueprints pour des fonctionnalités sans écrire de code.

Il est souvent utilisé pour des jeux vidéos mais peux aussi servir dans d'autres domaines comme le cinéma ou l'architecture

- #### Comparaison avec les compétiteurs

Unreal Engine possède plusieurs concurrents, notamment Unity et Godot.

| Moteur | Points forts |
| --- | --- |
| Unreal Engine | Graphismes avancés, outils 3D puissants et programmation avec C++ et Blueprints. |
| Unity | Polyvalence, développement 2D et 3D |
| Godot | Gratuit, open source et relativement simple à comprendre. |

### 2. Installation et création d'un projet
## 1. Installation de l'Epic Games Launcher et d'Unreal Engine

1. Télécharger l'Epic Games Launcher sur le site officiel : https://www.unrealengine.com/download
2. Ouvrir le Launcher et se connecter ou créer un compte Epic Games.
3. Dans le Launcher, cliquer sur l'onglet **Unreal Engine** dans le menu de gauche.
4. Aller dans l'onglet Library (Bibliothèque).
5. Télécharger la version la plus récente.
6. Cliquer sur Install, puis choisir le dossier d'installation.
7. Lorsque l'installation est terminée, lancer le moteur à partir du Launcher Epic Games.


## 2. Création d'un premier projet

1. Dans le **Project Browser**, choisir la catégorie **Games**.
2. Sélectionner le modèle **Third Person**, avec la variante **None**.
3. Configurer les options du projet (à droite) :

| Option | Choix recommandé | Explication |
| --- | --- | --- |
| **Blueprint / C++** | Blueprint | Le langage de départ du projet. On pourra ajouter du C++ plus tard. |
| **Target Platform** | Desktop | La plateforme visée : ordinateur ou mobile. |
| **Quality Preset** | Maximum | « Scalable » réduit la qualité graphique pour les ordinateurs moins puissants. |
| **Starter Content** | Coché | Ajoute des objets, des matériaux et des textures de base. |

4. Choisir l'**emplacement** du projet. Évitez les dossiers synchronisés comme OneDrive.
5. Donner un **nom** au projet, sans espaces ni accents (ex. : `MonPremierJeu`).
6. Cliquer sur **Create**.

## 3. Structure d'un projet avec blueprints

```text
MonPremierJeu/
├── MonPremierJeu.uproject
├── Config/
├── Content/
├── Saved/
├── Intermediate/
└── DerivedDataCache/
```

| Élément | Rôle |
| --- | --- |
| **.uproject** | Fichier principal du projet. Double-cliquer dessus ouvre le projet. |
| **Config/** | Paramètres du projet (fichiers `.ini`) : contrôles, graphisme, niveau de départ. |
| **Content/** | Tout le contenu du jeu : niveaux, Blueprints, modèles 3D, textures, sons. C'est ce dossier qu'on voit dans le **Content Browser** de l'éditeur. |
| **Saved/** | Sauvegardes automatiques, journaux (logs) et fichiers temporaires. |
| **Intermediate/** | Fichiers temporaires générés pendant la compilation. |
| **DerivedDataCache/** | Cache des shaders et des ressources, pour accélérer le chargement. |

### 3. Interface Unreal Engine
Quand on ouvre un projet, l'éditeur d'Unreal Engine (Unreal Editor) s'affiche. Il se divise en plusieurs panneaux qui ont chacun un rôle précis.
![alt text](image.png)

Le **Viewport** est la fenêtre centrale : c'est la vue 3D du niveau. On y voit la scène, on s'y déplace et on y place les objets.

Le **Content Browser** (section en dessous) est l'explorateur de fichiers du projet. Il affiche le contenu du dossier `Content/` : niveaux, Blueprints, modèles 3D (Static Meshes), matériaux, textures et sons.

L'**Outliner** (section en haut a droite) se trouve en haut à droite. Il affiche la liste de tous les **Actors** présents dans le niveau ouvert : lumières, objets, joueur, caméras, etc.

Le panneau **Details** (sous Outliner) affiche les **propriétés de l'Actor sélectionné**. C'est là qu'on modifie ses paramètres.

Les outils de transformation (situé en haut du Viewport) permettent de **déplacer**, de **tourner** et de **redimensionner** les Actors dans le Viewport. Ils se trouvent en haut à droite du Viewport.

### 4. Concepts fondamentaux d'Unreal Engine

Avant de commencer à créer un jeu, il est important de comprendre les principaux concepts utilisés dans Unreal Engine.

#### 4.1 Les Projects

Un **Project** représente l'application qu'on développe. Il contient tous les éléments nécessaires à sa création.

Chaque projet possède un fichier `.uproject` qui permet de l'ouvrir dans Unreal Engine.

#### 4.2 Les Levels et Maps

Un **Level**, aussi appelé **Map**, représente l'environnement dans lequel le joueur joue et intéragis avec.

Il contient les différents éléments de la scène, comme :
- Le sol et les murs.
- Les personnages.
- Les lumières.
- Les objets interactifs.
- Les caméras.

Un jeu peut contenir plusieurs Levels, par exemple un menu principal, un niveau 1 et un niveau 2.

#### 4.3 Les Worlds

Un **World** représente l'environnement dans lequel les Actors existent et interagissent pendant l'exécution du jeu.

Il contient les Actors du niveau actuellement chargé, ainsi que les informations nécessaires à leur fonctionnement.

#### 4.4 Les Actors

Un **Actor** est un objet qui peut être placé dans un niveau Unreal Engine.

Il peut représenter plusieurs éléments :
- Un cube ou une sphère.
- Une lumière.
- Un personnage.
- Une caméra.
- Un objet interactif.

Chaque Actor possède une position, une rotation et une échelle dans le monde 3D.

#### 4.5 Les Components

Un **Component** est un élément qui ajoute des fonctionnalités à un Actor.

Un Actor peut contenir plusieurs Components. Par exemple, un personnage peut posséder :

| Component | Rôle |
| --- | --- |
| **Capsule Component** | Gère la collision du personnage. |
| **Mesh Component** | Affiche le modèle 3D du personnage. |
| **Camera Component** | Permet de voir le jeu depuis le personnage. |
| **Character Movement Component** | Gère les déplacements du personnage. |


#### 4.6 Les Ticks

Le **Tick** est un événement qui s'exécute à chaque image affichée par le jeu.

Il permet de mettre à jour certaines informations en continu, par exemple :
- Déplacer un objet progressivement.
- Modifier une valeur au fil du temps.
- Vérifier une condition en continu.

Dans un Blueprint, on utilise le noeud `Event Tick` pour exécuter du code à chaque image.

#### 4.7 Les Assets et les Materials

Les **Assets** sont les ressources utilisées dans un projet Unreal Engine. Ils peuvent être des modèles 3D, des textures, des sons, des animations ou des Blueprints.

Les **Materials** permettent de définir l'apparence visuelle d'un objet.

Ils déterminent:
- Sa couleur.
- Sa texture.
- Sa brillance.
- etc...

Par exemple, on peut créer un Material métallique pour donner l'apparence du métal à un cube.

---

### 5. Introduction aux Blueprints

Les **Blueprints** sont un système de programmation visuelle intégré à Unreal Engine. Ils permettent de créer des fonctionnalités en reliant des blocs appelés **Nodes**, sans devoir écrire directement du code C++.

#### 5.1 Les différents types de Blueprints

Il existe plusieurs types de Blueprints, chacun ayant une utilisation particulière.

| Type | Rôle |
| --- | --- |
| **Blueprint Class** | Permet de créer des objets et de définir leur comportement. |
| **Level Blueprint** | Permet de programmer des événements propres à un niveau. |
| **Widget Blueprint** | Permet de créer des interfaces utilisateur (menus, boutons, affichage du score). |
| **Animation Blueprint** | Permet de gérer les animations d'un personnage. |

#### 5.2 Les Nodes et les connexions

Les **Nodes** sont les blocs qui composent un Blueprint. Chaque Node possède un rôle précis.

Ils sont reliés entre eux par des connexions :

- **Fils blancs :** représentent l'ordre d'exécution des actions.
- **Fils colorés :** transportent des données, comme des nombres, des textes ou des valeurs booléennes.

Exemple d'un Blueprint qui affiche un message au démarrage :

```text
[ Event BeginPlay ] ──► [ Print String ]
                              |
                       "Bonjour !"
```

#### 5.3 Les événements et les variables

Un **événement** permet de déclencher une action lorsqu'une situation particulière se produit.

Quelques exemples :

| Événement | Fonctionnement |
| --- | --- |
| **Event BeginPlay** | Se déclenche lorsque le jeu commence ou lorsque l'Actor entre en jeu. |
| **Event Tick** | Se déclenche à chaque image. |
| **On Component Begin Overlap** | Se déclenche lorsqu'un objet entre dans une zone de collision. |
| **On Component End Overlap** | Se déclenche lorsqu'un objet quitte une zone de collision. |

Une **variable** permet de stocker une information qui peut être utilisée et modifiée pendant le jeu.

Exemples de variables :

| Variable | Type | Exemple |
| --- | --- | --- |
| `Points` | Integer | 100 |
| `NomJoueur` | String | "Joueur1" |
| `EstVivant` | Boolean | True |
| `Vitesse` | Float | 600.0 |

#### 5.4 Les conditions

Les conditions permettent d'exécuter différentes actions selon qu'une situation est vraie ou fausse.

Dans Unreal Engine, on utilise notamment le noeud **Branch** pour créer une condition.

Exemple : vérifier si le joueur possède suffisamment de points.

```text
[ Points >= 100 ]
        |
     [ Branch ]
      /     \
   True     False
    |         |
[ Gagner ] [ Continuer ]
```

#### 5.5 Les fonctions

Une **fonction** est un ensemble de Nodes regroupés pour effectuer une tâche précise.

Elle permet de réutiliser une logique sans devoir recréer les mêmes Nodes plusieurs fois.

Par exemple, on pourrait créer une fonction appelée `AjouterPoints` qui augmente le score du joueur.

```text
[ AjouterPoints (Valeur) ]
             |
      [ Points + Valeur ]
             |
        [ Set Points ]
```

### 6. Bases de la programation d'un jeu
Dans Unreal Engine, on programme avec les **Blueprints** : des **nœuds** reliés par des fils. Les fils blancs indiquent l'ordre d'exécution et les fils de couleur transportent des valeurs. Tout commence par un **événement** (nœud rouge), comme `Event BeginPlay` (au démarrage) ou `Event Tick` (à chaque image).

### 6.1 Les entrées du joueur (User Inputs)

Le système **Enhanced Input** sépare l'**action** du joueur de la **touche** qui la déclenche. Il repose sur deux éléments :

| Élément | Rôle | Exemple |
| --- | --- | --- |
| **Input Action** (`IA_`) | Représente une action du joueur | `IA_Jump`, `IA_Move` |
| **Input Mapping Context** (`IMC_`) | Associe les actions aux touches | `IA_Jump` → Espace |

Grâce à cette séparation, on peut changer les touches ou ajouter une manette sans modifier le code. Une Input Action peut produire différents types de valeurs : un **booléen** (appuyé ou non), un **axe 1D** (gâchette) ou un **axe 2D** (déplacement, souris).

Dans un Blueprint, chaque Input Action devient un événement avec plusieurs sorties :

| Sortie | Moment |
| --- | --- |
| **Started** | Au moment où la touche est enfoncée |
| **Triggered** | Tant que l'action est active |
| **Completed** | Au moment où la touche est relâchée |

> [!info]
> Pour qu'un Mapping Context fonctionne, il doit être ajouté au joueur avec le nœud **Add Mapping Context**, dans `Event BeginPlay`.

### 6.2 Interactions avec le personnage

Unreal distingue plusieurs classes pour représenter ce que le joueur contrôle :

| Classe | Rôle |
| --- | --- |
| **Pawn** | Tout Actor qui peut être contrôlé (véhicule, caméra, personnage) |
| **Character** | Pawn spécialisé qui peut marcher, sauter et tomber |
| **Player Controller** | Représente le joueur et reçoit ses entrées |

Le Player Controller **possède** (*possess*) un Pawn et lui transmet les commandes. Un Character contient généralement une **Capsule Component** (collision), un **Mesh** (modèle animé), une **caméra** et un **Character Movement Component**. Ce dernier gère la vitesse (**Max Walk Speed**), le saut (**Jump Z Velocity**) et la gravité (**Gravity Scale**).

### 6.3 Utiliser les collisions

Chaque objet réagit aux autres selon trois réponses possibles :

| Réponse | Effet |
| --- | --- |
| **Block** | Les objets se bloquent |
| **Overlap** | Les objets se traversent, mais le contact est détecté |
| **Ignore** | Aucune réaction |

Les **Collision Presets** regroupent ces réponses : **BlockAll** (objet solide), **OverlapAllDynamic** (zone de détection), **NoCollision** (décor). Les formes de collision les plus courantes sont **Box**, **Sphere** et **Capsule**, plus simples à calculer que le modèle 3D lui-même.

> [!info]
> Pour qu'un objet détecte un contact de type Overlap, l'option **Generate Overlap Events** doit être cochée.

### 6.4 Détecter les interactions avec les objets

Unreal offre plusieurs façons de détecter qu'un joueur interagit avec un objet :

| Méthode | Fonctionnement |
| --- | --- |
| **Overlap Events** | `On Component Begin Overlap` / `End Overlap` : le joueur entre dans une zone ou en sort. |
| **Hit Events** | `Event Hit` : deux objets solides se percutent. |
| **Line Trace** | Un rayon invisible lancé depuis la caméra détecte l'objet visé. |

Lorsqu'un événement se déclenche, on doit vérifier **quel objet** a causé le contact. Le nœud **Cast To** vérifie si un objet est d'un type précis :

```text
[ On Component Begin Overlap ]
        ▼ Other Actor
[ Cast To <Classe du joueur> ] ── succès : c'est le joueur / échec : autre objet
```

> [!info]
> Les **Blueprint Interfaces** permettent à plusieurs types d'objets de répondre à un même message (ex. : `Interagir`), sans multiplier les Cast To.

### 6.5 Créer un système de points

Un système de points repose sur une **variable** et sur des **fonctions** qui la modifient.

Le choix de l'emplacement de la variable est important :

| Classe | Utilisation |
| --- | --- |
| **Character** | Valeurs propres au personnage |
| **Player State** | Score d'un joueur, conservé même si le personnage est détruit |
| **Game Mode** | Règles de la partie |
| **Game Instance** | Données conservées entre les niveaux |

Plutôt que de modifier la variable directement partout, on crée une **fonction** qui centralise la logique :

```text
[ AjouterPoints (Valeur) ] ──► [ Set Points = Points + Valeur ]
```

### 6.6 Afficher des informations (HUD)

Le **HUD** affiche des informations par-dessus le jeu (points, vie, temps). On le crée avec **UMG** (*Unreal Motion Graphics*), à l'aide d'un **Widget Blueprint**. Celui-ci comporte deux parties :
- **Designer** : on y place visuellement les éléments (Canvas Panel, Text, Image, Progress Bar).
- **Graph** : on y programme leur comportement.

Pour afficher un widget, on le crée puis on l'ajoute à l'écran :

```text
[ Event BeginPlay ] ──► [ Create Widget ] ──► [ Add to Viewport ]
```

Il existe deux façons de mettre à jour l'affichage :

| Méthode | Fonctionnement |
| --- | --- |
| **Binding** | Le widget lit la valeur à chaque image. Simple, mais moins performant. |
| **Mise à jour par événement** | Le texte est modifié seulement quand la valeur change. Plus efficace. |
