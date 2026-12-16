+++
title = "Notes de cours"
weight = 2
+++

# LOVE
## Introduction
Love est un **framework open-source multi platformes** qui permet d'exécuter du code en Lua. Parmis ses fonctionnalités, on peut:
- Faire jouer du son
- Utiliser une fenêtre et des éléments graphiques
- Gérer des fichiers
- Gérer des inputs divers (ex: souris, clavier, mannettes, etc)
- Timers
- Etc.

## Les games engines

### Les premiers jeux

Au début, les premiers jeux n'utilisait pas de game engine: ils étaient programmés à la main en Assembleur. Quelques examples seraient **Pong, Pac-Man et Space Invaders.** Cette approche était bien évidemment complexe et lente. Il fallait donc trouver une solution plus efficace.

### Les premiers game engines (1990)

C'est avec **Doom** en 1993 que l'ingénieur **John Carmack** a eu la brillante idée de séparer l'engin du jeu, afin de faciliter la création et la gestion de niveaux, des physiques et des textures.

En 1998, **Unreal Engine** fait sa première apparation avec Unreal Engine 1.

Pour la première fois dans l'histoire des jeux vidéos, les développeus peuvent travailler en parrallèle, simultanément.

### Le réalisme (2000)

Dans les annés 2000, les games engines devienne des outils primordial aux succès des jeux. Ils offrent des possibilités incroyables et des graphiques qui se démarque par leur réalisme. C'est avec **CryEngine**, l'engin utilisé par FarCry, qu'on réussit pour la première fs à render de l'eau photoréaliste.

Avec **id Tech 3**, en 1999, la troisième version de l'engin utilisé par le premier Doom, on innove les premiers shaders. Pour la première fois, on rend possible de la lumière dynamique qui interragit avec les textures et ombres.

Enfin, en 2004, **Unreal Engine** 3 publie son système de Blueprint pour la première fois, qui offre aux développeurs une interface graphique plus facile à utiliser que de simples fichiers de codes. Il introduit aussi **PhysX**, une technologie de NVIDIA qui permet une destruction, des collision et un comportement réaliste des objets.

### L'acessibilité (2010)

Dans les années 2010, les games engines deviennet beaucoup plus publics. Ils ne sont plus réservés aux grandes compagnies multi-millionaires. En outre, leur fonctionnalités s'améliorent et permettent aux équipes de se concentrer plus sur les idées et le game design plutôt que les difficultés techniques.

C'est dans ce décennie que **Unity** prend le plus d'ampleur. D'abord sortit en 2005, il est de plus en plus utiliser grâce à sa versabilité (fonctionnel sur plusieurs platformes). Ses plus grands succès comporte **Hollow Knight**, **Cuphead** et, bien sûr, **Among us**.

En 2014, Godot Engine devient accessible au publique, permettant la création de jeux indies comme **Geometry Dash.**

### Le photoréalisme et l'IA (2020)

Avec l'IA, les games engines vivent une évolution ahurissante. Avec la sortit de **Unreal Engine 5**, le photoréalisme est à son pic. L'IA facilite la génération de niveaux et le débuggage. Des technologies comme **Lumen** permettent de la lumières réactive et optimale, et des innovations comme **Nanite** permette aux développeurs d'utiliser des milliards de polygones dans leurs modèles sans sacrifier la performance ou passer des semaines à optimiser leurs modèles.

Bien évidemment, les chatbots comme **ChatGPT, Claude ou Gemini** permettent au débuggage, au codage de fonctionnalités et à l'avancement général du processus de développement en général de doubler en rapidité.

## Comment ça marche

### Les composantes
- Moteur de rendu: Dessine les graphismes à l’écran, en 2D ou en 3D
- Moteur physique: Simule la gravité, les collisions et les mouvements réalistes
- Système audio: Gère les effets sonores, la musique et le son spatial
- Système d’entrée: Capte les actions du joueur (clavier, manette, écran tactile)
- Intelligence artificielle: Contrôle le comportement des personnages non-joueurs
- Gestionnaire de scènes: Organise les niveaux, objets et ressources du jeu

### Le "game loop"
Chaque engin utilise ce qu'on appelle un game loop: une boucle qui se répète environ 60 fois par secondes et qui comporte trois étapes importantes:
1. Inputs (entrées utilisateur)
2. Mise à jour du modèle (logique)
3. Affichage (ce qui render sur l'écran)

### L'affichage

Le game engine fabrique l'écran à partir de calculs mathématiques et géométriques. Il s'occupe de calculer les ombres, les rayons de lumières et les textures tout en gardant un nombre de frames per second (FPS) optimal.

### La physique

La plupart des games engines ont un système de physiques intégrés. C'est là qu'on définit les différentes lois du moduke: gravité, hitboxs et friction. Les calculs effectués dans ce module doivent être assez réalistes pour être amusants et prévisibles, mais assez léger pour ne pas ralentir le jeu (diminuer les FPS). Cet équilibre est déterminé et balancé par les développeurs. 

## Game engine vs game framework

Si vous avez lu la documentation de LOVE, vous verrez bien qu'il s'identifie plus comme un framework qu'un game engine. La différence entre les deux termes est très minime. À priori, un game engine est considéré comme un game framework avec plus d'outils et plus de fonctionnalité qu'un framework. La différence entre les deux système est purement subjective.

Dans le cas de LOVE, des bibliothèques d'audio, de graphiques, d'inputs, de physiques et bien d'autres sont intégré au framework. C'est bien assez de fonctionnalités pour programmer un jeu de même qualité que celui d'un game engine, avec peut-être un peu plus d'étapes à entreprendre.

La notion du game loop, de l'affichage et de la logique reste la même entre les deux types d'outils.

## Lua: les bases

### Introduction

Le Lua est un petit language de programmation, surtout utilisé pour les extensions, qui excèle dans sa rapidité et son efficacité. Ses plus grands succès sont dans le domaine des jeux vidéo, des outils multimédias et les systèmes de réseaux. Dû à sa simplicité, il n'est pas particulièrement efficace pour les projets complexes et d'envergure, comparemment à des languages comme le C++ ou le C. Ses caractéristiques ainsi que sa syntaxe sont très comparable au **Python**.

### Les variables

Le Lua n'utilise pas de type de variables comme en java (int, string, float, etc.) Il y a seulement deux types possibles quand on déclare des variables: **local et global**.
Voici un exemple de déclaration de variables locales et globales:

```lua
local x = 5     -- x est local
global y = 10;         -- y est global: le ';' est optionnel mais ne cause pas d'erreurs
d, f = 10               -- Ici, d = 10 et f = null. Les deux variables sont globales. (type non spécifié)
```

### Les types

Bien qu'a la déclaration des variables, seuls les types local et global sont autorisé, les variables peuvent avoir différents types, comme en Python (types dynamiques). Voici tous les types pertinent dans le cas de notre cours:

1. Nil (équivalent de null);
2. boolean;
3. number (équivalent de float et int);
4. string;
5. function;
6. thread;
7. table (équivalent de Array).

### Les opérateurs

Les opérateurs en Lua sont identique à ceux de Java. Comme rappel, voici une liste de tous les opérateurs pertinents pour ce cours:

| Opérateur   | Utilisation                             |
|------------------|------------------------------------------|
| ==           | Vérifie si les deux valeurs sont égales                         |
| ~=   | Équivalent de != (égal négatif)               |
| <            | Plus petit que...       |
| >  | Plus grand que...  |
| <=           | Plus petit ou égale à...                       |
| >=          | Plus grand ou égale à...              |
| and         | Équivalent de && (ET)    |
| or        | Équivalent de || (OU)    |
| not         | Équivalent de ! (NOT)    |

> [!info]
>Quelques autres opérateurs:
>- #: Retourne la longueur d'un string ou d'un tableau (ex: #'Lua' retourne 3)
>- ..: Concatène 2 strings (ex: 'Hello'..' World' retourne 'Hello World')

### Les structures de contrôle

#### while

Syntaxe:
```lua
    while(condition)
    do
        -- ...
    end
```
Le while loop s'exécute tant que la condition est vraie.

#### for

Syntaxe:
```lua
    for i, valeur de i attendue, increment
    do
        -- ...
    end
```

Ici, il n'y a pas d'initiation de variable pour i (pas de int i = 0) comme en Java ou même en Python. Une valeur de départ est simplement attribuée, et la boucle s'exécute tant que cette valeur n'atteint pas celle fournie dans le deuxième paramètre (les valeurs change par l'incrément attribué dans le troisième paramètre). Par exemple:
 ```lua
    numbers = {10, 20, 30, 40, 50}
    for i = 1,#numbers,1 
    do 
        print(numbers[i]) 
    end
 ```

 Output:

 ```bash
10
11
12
13
14
15
16
17
18
19
```

Il est aussi possible de faire une boucle de type **"foreach"**. Voici un example:
```lua
numbers = { 20, 10, 30, 40, 50, 65, 12, 11}

for i, v in ipairs(numbers) do
   print(i, v)
end
```

Output:
```bash
1	20
2	10
3	30
4	40
5	50
6	65
7	12
8	11
```

Ici, on peut s'appercevoir que la variable **i** représente l'incrément, et **v**, la valeur.
> [!info]
> ##### Différence entre ipairs() et pairs():
>- ipairs() Utilisé pour les LISTES (surtout de type numérique) où les indexs sont des nombres et se suivent (pas de gaps).
>- pairs(): Utilisé pour les DICTIONNAIRES où les index peuvent être des strings et où les index ne se suivent pas nécessairement.
> Exemple:
> ```lua
>> u = {}
> u[-1] = "y"
> u[0] = "z"
> u[1] = "a"
> u[3] = "b"
> u[2] = "c"
> u[4] = "d"
> u[6] = "e"
> u["hello"] = "world"
>
> for key, value in ipairs(u) do print(key, value) end
>1       a
>2       c
>3       b
>4       d
>
> for key, value in pairs(u) do print(key, value) end
>1       a
>2       c
>3       b
>4       d
>6       e
>0       z
>hello   world
>-1      y
> 
> ```


 
#### repeat...until
L'équivalent de do...while en java. Syntaxe:
```lua
    repeat
    -- ...
    until( condition )
```

#### if...else

Syntaxe:
```lua
if(boolean_expression)
then
   -- ...
else
    -- ...
end
```

Il n'y a pas d'équivalent pour "switch" comme en Java.

### Dates et temps

Lua fournit des fonctions pour gérer et calculer le temps. Voici les exemples les plus utiles:
- date()− Retounre la date formatté
- time()− Retourne une période de temps en nombre dépendemment des paramètres entrés. Paramètres possibles:
| Paramètre  | Valeurs possibles                             |
|------------------|------------------------------------------|
| year           | une année complète       |
| month   | 01-12 |
| day            | 01-31|
| hour  | 00-23  |
| min           | 00-59|
| sec          | 00-59|
| isdst         | boolean (true si il y a un recul d'heure pour l'hiver ou l'été, comme au Canada)|
- clock()− Retourne la valeur du temps d'exécution du GPU (FPS)
- difftime()− Calcule la différence entre deux dates format numérique (time())

Exemple d'utilisation de date pour retourner une date formattée:
```lua
-- get la date du moment
formattedDate = os.date("%d-%m-%Y")
print(formattedDate)
```

Output:
```bash
18-12-2026
```

##### Paramètre possible de formattage:
| Character | Description | Example |
|-----------|-------------|---------|
| a | Nom du jour abbrévié | Wed |
| A | Nom complet du jour | Wednesday |
| b | Mois abbrévié | Sep |
| B | Mois complet | September |
| c | Date et heure | 09/16/98 23:48:10 |
| d | Jour du mois | 16 |
| H | Heure (format 24h) | 23 |
| I | Heure (format 12h) | 11 |
| M | Minute | 48 (00–59) |
| m | Mois (numérique) | 09 |
| p | AM ou PM | pm |
| S | Secondes | 10 |
| w | Jour de la semaine (dimanche à samedi, numérique) | 3 |
| x | Date | 09/16/98 |
| X | Heure | 23:48:10 |
| Y | Année | 1998 |
| y | Année en deux chiffres | 98 |

Exemple de time() et difftime():
```lua
-- Définir les dates
time1 = os.time({year = 2024, month = 9, day = 15, hour = 8, min = 0})
time2 = os.time({year = 2024, month = 9, day = 15, hour = 9, min = 0})
-- Calcul la différence
diff = os.difftime(time2, time1)
print("Différence:", diff, "secondes")
```
Output:
```bash
Différence:	3600.0	secondes
```

### Les fonctions

#### Fonction de base
Comme en java et en python, il est possible de définir des fonctions. Voici différente façon de les déclarer:
```lua
-- Assigné à une variable (comme en javascript)
myprint = function(param)
   print("Hello world")
end

-- Définition familière
global function addition(num1,num2) --Définission du scope de la fonction facultatif (par défaut: local) 
   result = num1 + num2
   return result -- Pas besoin de spécifier un type de retour dans la signature de la fonction!
end
```
Il est aussi possible de créer une fonction qui accepte un nombre dynamic d'arguments. En voici un exemple:
```lua

function moyenne(...)
   result = 0
   local arg = {...} -- On crée un tableau des arguments utilisés
   for i,v in ipairs(arg) do -- Voir le bloc sur les boucles for
      result = result + v
   end
   return result/#arg -- Divise par la longueur du tableau (voir opérateur # dans le bloc info)
end

print("La moyenne est ",moyenne(10,5,3,4,5,6))
```
Output:
```bash
La moyenne est 5.5
```

## LOVE: Quelques exemples de codes

### Fonctions de bases

LOVE fournit plusieurs fonctions pour faire rouler ses jeux. Voici quelques exemples de bases qui vous seront nécessaires:
- Mettre une image à l'écran
```lua
    function love.load()
        whale = love.graphics.newImage("whale.png")
    end
    function love.draw()
        love.graphics.draw(whale, 300, 200)
    end
```
- Jouer du son
```lua
function love.load()
    sound = love.audio.newSource("music.ogg", "stream")
    love.audio.play(sound)
end
```
Il y a, cependant, beaucoup d'autres librairies offertes par love. Pour consulter les détails, visitez https://www.love2d.org/wiki/love.physics.
Voici la liste des librairies offerte:
| Module | Description |
|--------|-------------|
| love | Racine de la bilbiothèque. |
| love.audio | Gère les sons. |
| love.data | Gère les données (hashing, compression, etc) |
| love.event | Gère les events (keypresses, custom events, etc) |
| love.filesystem | Gère les fichiers de LOVE (save files) |
| love.font | Gère les fonts. |
| love.graphics | Gère l'interface graphique et la gestion des fichiers d'images. |
| love.image | Offre une interface pour décodé les images compressées. |
| love.joystick | Interprète les inputs de joystick. |
| love.keyboard | Interprète les inputs de keyboard. |
| love.math | Offre des fonctions mathématiques spécifique à LOVE (random, noise, triangulate, randomSeed, etc) |
| love.mouse | Interprète les inputs de souris. |
| love.physics | Offre des fonctions pour les physiques 2D. |
| love.sound | Gère le décodage des sons (à ne pas confondre avec love.audio) |
| love.system | Permet d'accéder à des informations sur le système de l'utilisateur (OS, vibrate, etc) |
| love.thread | Gère les threads. |
| love.timer | Offre des fonctionnalités de chronomètre/minuteur. |
| love.touch | Interprète les inputs d'écrans tactiles. |
| love.video | Permet de décoder et streamer des vidéos. |
| love.window | Permet d'accéder aux informations de l'écran (pas ce qui est dedans: ici, on parle plutôt de l'entité écran) |
| lua-enet | Permet la communication de packets. |
| luasocket | Gère les communications TCP/UDP. |
| utf8 | Gère les strings de type utf8. |



> [!info]
>- love.draw() : Dessine les graphismes à l'écran
>- love.update() : Met à jour les informations à l'écran (équivalent d'un tick)
>- love.load() : Fonction init du projet (pour l'initialization)

## Premier projet (Hello World)
### Installer LOVE
Linux:
```bash
sudo add-apt-repository ppa:bartbes/love-stable
sudo apt update
```

Windows:
Installer le wizard sur https://love2d.org/ (64-bit installer)

### Fichier main.lua
1. Créer un fichier main.lua à la racine du projet.
> [!warning]
> Sans un fichier nommé EXACTEMENT "main.lua", votre jeu ne s'exécutera pas.
2. Dans le fichier ```main.lua```, écrire le code suivant:
```lua
function love.draw()
    love.graphics.print("Hello World", 400, 300)
end
```

3. Dans un invite de commande, depuis le fichier où se trouve le projet, exécuter:
(Linux)
```bash
cd ~/420-5G4-projet-A26/projet
love .
```

(Windows)
```powershell
& "C:\Program Files\LOVE\love.exe" "C:\Program Files\LOVE\projet" #À remplacer par votre propre chemin si il est différent (improbable pour ce qui est du chemin vers LOVE)
```

4. Tada!
![alt text](/420-5G4/images/hello-world.png)


## Sources

https://dev.to/ispmanager/the-history-of-game-engines-from-assembly-coding-to-photorealism-and-ai-d9h
https://cursa.app/fr/article/comment-fonctionne-un-moteur-de-jeu-video-les-bases-de-la-programmation-de-jeux
https://gamedev.stackexchange.com/questions/31772/what-is-the-difference-between-a-game-framework-and-a-game-engine
https://programming-history.com/language/lua?lang=fr
https://stackoverflow.com/questions/55108794/what-is-the-difference-between-pairs-and-ipairs-in-lua
https://www.love2d.org/
