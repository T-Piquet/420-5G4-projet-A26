+++
title = "Notes de cours"
weight = 2
+++

![Godot_logo](Godot.svg)

## Qu'est-ce que GODOT?

Godot est un moteur de jeu vidéo gratuit et open source sous la license MIT pour bâtire des jeux 2D, 3D et XR pour PC, console et mobile. 
Comme tout les autres moteurs de jeu populaire, il s'occupe de la communication entre la machine et votre projet avec tout les pipelines nécéssaires (*rendering*, physiques, audio, *input*, interface, et gestion d'*assets*) hébergé sous le même programme de ~100mb.

Si vous avez déjà bâti un jeu au courant de vos études, comme un petit jeu en java ou en javascript, vous avez certainement eu besoin d'utilisé une **boucle** pour : vérifier si un bouton ou une touche du clavier à été pressé, si une fonction attend un timer, si une platforme bouge dans une certaine direction dans une certaine vitesse. Toutes ses fonctions son géré dans une boucle qui se retrouve à rouler plusieurs foit par seconde. Ce qui est le même cas pour un jeu video, seulement plus avancé. 

Un projet Godot exist exclusivement dans une boucle, appelé le **Game Loop**. La gestion du temps, du mouvement du joueur et des objets du jeux et leur physiques est gérer par le game loop, **EN PLUS** de l'affichage du jeu sur votre écrans. Pour sauvé en performance, Godot va automatiquement lié les pipelines nécéssaires pour le *rendering* par votre GPU dans le game loop, lors de l'exécution de votre projet. Se qui veut dire que, si le jeu roule à 60 fps, votre code est lue 60 fois par seconde. Par exemple, pour programmé un timer par nous même, on peut simplement faire une fonction qui compte 60 tour, et ensuite monte le compteur de seconde de +1. Nous n'avons pas besoin de coder une boucle nous-même parce que le programme lui même est une boucle. 

Il même préférable d'**eviter** les loops quand il est possible parce que, si vous appeller une boucle **dans** le game loop, il doit s'**arrêter** sur votre boucle, le laisser se complèter pour ensuite continer le reste du code, ce qui peut causer un enorme *lag spike* si votre boucle est trop large. 

> [!note]- Information avancé sur la gestion du temps et des physiques
> Pour la démonstration de se cours, le mouvement du joueur et des enemies sera dépendant du *framerate*, parce que le jeu sera baré à 60 fps et nos machines sont assez puissantes pour roulé le jeu à un 60 fps constent. Mais un jeu plus large, sur une machine plus faible peut venir causer des prôblèmes pour des machines plus faible. Dans l'industrie, il est même recommander d'**éviter** de baré des éléments du jeu au fps.
>
> La solution se trouve avec le **deltaTime**.
>
> Se n'est pas une fonction qui sera explorer dans se cours, mais c'est une fonction qui reste important a garder en tête si vous décider de pousser plus loin en développement de jeu vidéo. Explication rapide : DeltaTime viens compter le temps passer depuis la dernière *frame* afficher, donc si un saut est lancer sur une machine qui roule à 30 fps, et sur une machine qui roule à 300 fps, les joueurs attérissent au saul en même temps parce que la gravité est calculé selon le temps passer entre chaque *frame*, soit `verticalVelocity += gravity * deltaTime`
> 
> Si on commence avec `gravity = -25` notre `verticalVelocity = 10` après un saut, `verticalVelocity += -25 * 33.33` exécuter 30 fois, et `verticalVelocity += -25 * 3.33` exécuter 300 fois arrivera à `verticalVelocity = 0` en même temps, après 0.8 seconde.

#### En parlant de code...

Godot supporte officiellement et non-officiellement plusieurs language de programmation, officiellement il y a C# et C++, mais il comprend aussi son propre language de programmation basé sur une forme de Python simplifié; GDScript. C'est le language que nous allons focusé sur se cours.

Un autre différence que vous allez remarqué est que, avec un moteur de jeu, vous n'allez pas autant programmé qu'un application Python ou HTML. Contrairement à ces derniers, Godot n'utilise pas des types d'objets objets visuels exclusifs à lui même, comme le CSS pour le HTML. Godot utilise des fichiers externes de tout type pour ses images `.png .jpg .svg`, ses modeles 3D `.gltf .blend .obj` et ses audios `.mp3 .wav`, provenant de d'autre logiciel, ou provenent de Godot lui même avec plusieurs éditeurs intégré pour la gestion d'animation 2D ou 3D ou la création d'asset 2D.

La gestion de mouvement, d'intéraction complexe et de sauvegarde est inplémenté avec le code *(modifiable avec l'éditeur de code intégré)*, alors que le reste du jeu, comme le terrain 2D ou 3D, les *sprites*, les *props*, les éléments *ui* et les éléments interactifs son bâtis et gérés avec des **Nodes**.

# L'éditeur

text

![editor](editor.webp)

# L'architecture

Godot fonctionne avec un 

![node_exemple](node.png)

## Qu'est-ce qu'un Node?

Les nodes sont les blocs de construction de Godot. Un node ne peut gérer qu'**un élément** du jeu à la fois. Par exemple, un node **CollisionShape2D** déteint un périmêtre de collision, qui est utilisé pour gérer qu'es-ce qu'il ce passe si cette colision entre en contact avec un autre collision. Un node **Area2D** agis comme un collision mais à grande échelle, et qui peut détecter si un collision node entre ou sort de lui. Un node **Sprite2D** tient un tableau de *sprites*, des images 2D qui représente un objet dans le monde, et contient les animations de cette objet. Un node **TileMapLayer** gère le niveau d'affichage d'un sprite, quelle *sprite* du monde est en dessous de l'objet et quelle *sprite* est par dessus.

liés ensembles ils forment une **Scène**. Une scène représente un objet Godot complexe, comme le personnage joueur, qui peut être ajouter à un autre scène, comme notre niveau, avec d'autre scène, comme des piques dangeureus et une fraise collectible. *(voir ci-dessus)*

> [!info]- La logique d'une scène simple Godot
> Dans un jeu vidéo, une balle est plus qu'un simple objet. Pour son bon fonctionnement, une balle comprend plusieurs éléments, plusieurs **nodes** qui forment la scène de notre balle:
>
> - Un **sprite** qui contient la vue de la ball
> - Une **collition box** qui délimite l'espace que la ball utilise dans le monde et qui gère les intéractions avec ce monde
>    - (Si on veut ajouter un son quand notre balle fait impact le sol, un **audioStreamPlayer node** dois être appelé)
>
> La collition box détermine qu'est-ce que l'objet est, et le sprite détermine son apparence. Un objet, **2 nodes**. Mais 2 n'est pas la limite, une scène complex comme un enemie peut contenir **50+ nodes** pour son fonctionnement.

![scene_referencing_exemple](scene_reference.png)

Une scène peut être copier et rappeller dans d'autre scène comme un ennemie ou la fraise collectible mentionné. Chaque exemple de cette fraise on leur propre ID et leur propres variables indépendantes, si une fraise est collecté, les autres fraises ne sont pas automatiquement collecté aussi. **MAIS** si la **scène** de la fraise est modifié, **TOUTES** les fraises seront modifiés de la même façon, parce que chaque instance d'une fraise fait appelle à la même **scène**.

Si on cherche a modifié un seule exemple d'une scène, il faut se rappeller qu'une scène peut être ajouter à **d'autre scène**.

![scene_inside_of_scenes_exemple](scene_in_scene.webp)

L'image ci-dessus est un exemple de la composition attendue avec les nodes de Godot, en utilisant la même logique que la Programmation Orienté Objet.

Mais cette exemple nous montre aussi la prochaine étape du dévoloppement en Godot. Un node ne contient que les informations de l'objet, mais si nous voulons que l'objet puisse éfectuer une **action**, nous devons sortir le language de programmation pour pouvoir consevoir un **Script**.

# Scripting

## Qu'est-ce qu'un script?

Un script est un fichier de code lié à un node, utilisé pour gérer les intéractions des nodes enfants dans ce node parent. Un premier exemple simple serait la gestion d'un timer dans la scène primaire. Étant dans le node parent, le timer peut être utilisé pour affecter un élément de la scène, comme une lumière qui s'allume à un certain temps. Pour affecter cette lumière, le script envera un **call**, un appelle appelle en bas de l'arbre. Mais, si on veut donner au joueur la possibilité de reculler le temps de 10 seconds en collectant une pièce, qui est une scène enfant dans la scène principale, la pièce peut tout de même affecter le timer avec un **signal**.

# Communication Nodes

![signal_diagram](signal.webp)

> [!caution] Attention
> `get_parent()` est une commande qui permet à une scène enfant d'appeller une commande de sa scène parent, mais c'est une pratique qui est **déconseiller** par Godot parce qu'elle crée un lien supplémentaire entre l'enfant et le parent qui brise leur modularité. Si l'enfant est recopié dans un autre scène, il n'appellera pas le même parent et l'application vas **planter**. Si l'organisation de la scène parent est modifié et que l'enfant ne se retrouve plus sous le même contenant, l'appelle sera envoyer a un autre parent et l'application vas **planter**. Il est important de se souvenir de cette mauvaise pratique en pensent à la règle d'architecture de Godot : **Call down, Signal up** *(Appelle un enfant, Signal un parent)*
> 
> ![CALL_DOWN_SIGNAL_UP](call_down_signal_up.webp)

# Mécanique de jeu

# Gestion des ressources

---

## Table de références

|**Commande**|**Définition**|
|---|---|
|`example`|texte exemple|

[Documentation Godot](https://docs.godotengine.org/en/4.7/getting_started/step_by_step/nodes_and_scenes.html) (en anglais, pas disponible en français)