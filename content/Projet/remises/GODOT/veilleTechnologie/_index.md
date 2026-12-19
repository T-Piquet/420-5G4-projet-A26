+++
title = "Veille technologique"
weight = 1
[params]
  author = 'Raphael Maceno'
+++

## Vielle technologie

##### Prompt ia (Modele: chat gpt)
> C'est quoi Godot game engine. Ajoute dans ta réponse pourquoi il est pertinent de considérer Godot pour faire un jeux aujourd'hui en 2026 (Dans un court texte)


##### Réponse de l'ia
> Godot Game Engine est un moteur de développement de jeux vidéo gratuit et open source qui permet de créer des jeux en 2D et en 3D. Il offre tous les outils nécessaires au développement d'un jeu, notamment la gestion des graphismes, des animations, de la physique, des sons et des interactions. Il utilise principalement GDScript, un langage de programmation simple à apprendre qui ressemble à Python.

>En 2026, Godot est particulièrement pertinent grâce à sa gratuité, sa flexibilité et son évolution constante. Contrairement à certains moteurs concurrents, il ne demande aucun abonnement ni aucune redevance sur les ventes des jeux commerciaux. Il possède également une excellente infrastructure pour le développement 2D et des capacités 3D de plus en plus intéressantes. Son caractère open source et sa communauté active contribuent aussi à son amélioration continue.

>Bien qu'il soit moins avancé qu'Unreal Engine pour certaines productions 3D haut de gamme et qu'il possède un écosystème plus restreint que Unity, Godot représente une excellente option pour les développeurs indépendants et les petites équipes. C'est un moteur moderne, accessible et puissant qui mérite sérieusement d'être considéré pour démarrer un nouveau projet de jeu vidéo en 2026.

##### Discution
L'IA a présenté l'essentiel à propos de Godot, puisque son principal avantage est qu'il est open source. J'ai bien aimé sa réponse générale, car elle permet d'avoir une vue d'ensemble de ce qu'est Godot et de le comparer aux autres moteurs de jeu (game engines). J'aurais peut-être aimé qu'elle explique plus en détail pourquoi Godot connaît une hausse de popularité depuis les dernières années. En effet, plusieurs graphiques, comme ceux présentés ci-dessous montre qu'il est de plus en plus utiliser et qu'il a une communauté active.
![alt text](community.png)

![alt text](website-installs.png)

J'ai ajouté deux exemples qui illustrent pourquoi Godot gagne en popularité depuis quelques années.

###### Example 1
En effet, il y a quelques années, en 2023, Unity avait annoncé l'instauration d'une Runtime Fee. Cette mesure signifiait que l'entreprise comptait facturer les développeurs en fonction du nombre de fois où leur jeu était installé. Bien évidemment, cette annonce a fait beaucoup de bruit. Unity est finalement revenu sur sa décision, mais de nombreux développeurs avaient déjà décidé de quitter Unity pour migrer vers Godot. Ils souhaitaient ainsi avoir un contrôle total sur leurs jeux et éviter de dépendre d'une entreprise privée susceptible de modifier ses conditions à tout moment. Voici donc un exemple qui permet de comprendre pourquoi Godot gagne en popularité depuis les dernières années.

###### Example 2
Comme vous pouvez l'observer, d'année en année, Godot prend de plus en plus de place dans le plus grand game jam de l'année. Cela démontre que Godot est devenu un choix de plus en plus pertinent pour développer des jeux vidéo.

![alt text](gmtk_20.png)

![alt text](gmtk2026.jpeg)

## Godot 3

Godot 3 est la version de godot avant leur grand changement ui de godot 4 

##### Prompt ia (Modele: gemini)
> C'est quoi Godot 3. Explique moi ce qui le différencie de Godot 4 et mes moi des lien au source que tu prend (dans un cour texte)

##### Réponse de l'ia
>Godot 3 est la troisième grande branche du moteur de jeu open source et gratuit Godot Engine, lancée en 2018 et maintenue en version de support à long terme (LTS, comme la 3.6.x) pour assurer la stabilité des projets existants et du matériel plus ancien. Contrairement à Godot 4, qui repose sur une refonte moderne axée sur Vulkan, Godot 3 mise sur une architecture plus légère reposant sur OpenGL ES 3.0 et OpenGL ES 2.0, tout en offrant un écosystème 2D et 3D complet et éprouvé.

> Principales différences entre Godot 3 et Godot 4

> Rendu graphique (OpenGL vs Vulkan) : Godot 3 s’appuie sur OpenGL ES 3.0 et 2.0 avec une compatibilité élevée sur d’anciens GPU et appareils mobiles légers, tandis que Godot 4 introduit un moteur de rendu réécrit autour de Vulkan (avec un backend OpenGL ES 3.0), l’illumination globale SDFGI, le brouillard volumétrique et de meilleures performances GPU sur du matériel récent.   

> 3D, physique et animation : Godot 3 propose un rendu PBR de base et la physique native, alors que Godot 4 améliore nettement l’éclairage 3D, les arbres d’animation et l’intégration de moteurs physiques modernes comme Jolt Physics.  

> GDScript et compatibilité : Godot 4 modernise GDScript avec un typage statique plus poussé, des annotations et une syntaxe parfois différente (par exemple CharacterBody2D à la place de KinematicBody2D), ce qui rend la migration depuis Godot 3 partiellement rétro-incompatible sans outil de mise à niveau.   État du développement : Godot 4 constitue la branche principale où arrivent les grandes nouveautés, tandis que Godot 3 sert surtout aux projets déjà en production, aux cibles matérielles modestes ou aux besoins de stabilité à long terme.

> Sources 

>consultéesLes informations proviennent de la documentation officielle de https://docs.godotengine.org/en/stable/tutorials/migrating/upgrading_to_godot_4.html, https://godotengine.org/article/about-godot4-vulkan-gles3-and-gles2/, https://godotengine.org/article/maintenance-release-godot-3-6-3/

##### Audit des citations
Les sources de l'IA disent cela, mais elles mentionnent également les deux principaux avantages mis de l'avant par Godot : les bugs corrigés entre la version 3 et la version 4, ainsi que le fait que la version 4 sera encore supportée, contrairement à la version 3. Cependant, elles mettent aussi bien en évidence les avantages matériels de Godot 4, comme le moteur graphique qui utilise Vulkan au lieu d'OpenGL. Elles ajoutent même que le GDScript a été retravaillé.

De mon côté, ce que j'ai entendu comme différences en regardant des tutoriels concerne surtout les changements apportés aux Nodes et la facilité de prise en main de Godot 4 comparativement à Godot 3. Godot 3 peut toujours être utilisé, mais seulement dans des cas spécifiques, comme sur un ordinateur trop vieux ayant des performances matérielles inférieures à celles des ordinateurs plus récents.

##### Methodologie
La différence réside dans l'objectif de la réponse et dans l'angle abordé. En effet, la réponse de Gemini met davantage l'accent sur les fonctionnalités ajoutées ou modifiées entre Godot 3 et Godot 4, tandis qu'une recherche dans les sources du site Web met plutôt en avant le fait que Godot 3 ne sera plus supporté.

Les vidéos que je regarde de mon côté montrent surtout à quel point Godot 4 est plus facile à prendre en main que Godot 3. Par exemple, il n'est plus nécessaire de déclarer une vélocité dans la méthode move_and_slide().

Dand Godot 3
    ```gdscript
    velocity = move_and_slide(velocity, Vector3.UP)
    ```
alors que dans Godot 4
    ```gdscript
    move_and_slide()
    ```.

Comme vous pouvez l'observer, Godot 4 simplifie beaucoup de méthodes. Ainsi, que ce soit en effectuant des recherches ou en regardant des tutoriels, on se concentre davantage sur cet aspect de simplicité que Godot 4 apporte par rapport à Godot 3.

##### Source pivot 
La documentation officielle de Godot est la source principale utilisée par l'IA. Elle décrit beaucoup plus en détail les changements entre Godot 4 et Godot 3.Par exemple, elle mentionne notamment que OpenGL est encore accessible, mais qu'il est surtout utilisé pour le rendu des jeux mobiles.

![alt_text](render.png)

##### Le corpus pour les notes de cours
Pour nos sources, comme pour l'IA, nous allons majoritairement utiliser la documentation officielle de Godot : https://docs.godotengine.org/en/stable/

Même si les publications sur Reddit ou sur d'autres réseaux sociaux sont intéressantes, nous allons mettre l'accent sur la documentation officielle, puisqu'elle est très bien faite.

##### Quelques sources réseaux sociaux