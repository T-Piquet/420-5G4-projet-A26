+++
title = "Notes de cours"
weight = 2
+++


Dans le cadre du cours, nous allons apprendre sur Godot, un des moteurs de jeu les plus populaires dans l'industrie du développement des jeux. Il peut rivaliser avec les autres moteurs de jeux commerciaux. 

Tout d'abord, commençons avec un peu d'histoire sur les moteurs de jeu.

</br>

## Introduction sur les moteurs de jeu
![Photo](/420-5G4/images/NotesCours/moteurs_de_jeux.png)

> Logiciel qui regroupe et gère en temps réel les fonctionnalités principales d'un jeu vidéo liées au graphisme, au son, à la simulation physique, à l'intelligence artificielle et à la communication réseau, et qui est conçu spécifiquement pour la création et le développement de jeux vidéo. </br>
> Source : [Vitrine linguistique de OQLF](https://vitrinelinguistique.oqlf.gouv.qc.ca/fiche-gdt/fiche/39373/moteur-de-jeu)


Les moteurs de jeu sont à la base composée de logiciels qui font des calculs de géométrie et de physique. Ils sont considérés comme de grosses boîtes à outils qui rassemblent plusieurs fonctionnalités communes pour créer des jeux. Ils peuvent être réutilisés pour chaque jeu, sans avoir la nécessité de les recréer, ce qui permet aux développeurs de se concentrer au développement et au contenu de leur jeu.

Dans d'autres mots, ils sont plutôt plusieurs moteurs de jeu spécialisés (graphisme, son, physique, programmation, animations, intelligence artificielle) intégrés ensemble dans un gros moteur de jeu. Certains studios de création de jeux décident de créer leur propre moteur de jeu en combinant des moteurs spécialisés achetés, open sources, ou développés par eux-mêmes.

Les moteurs de jeu ont beaucoup évolué au fil des années.


### Avant l'existence des moteurs de jeu
Dans les années 70 et début 80, avant que les moteurs de jeu existaient, les développeurs devaient associer chaque ligne de code aux matériels informatiques. Il n'y avait pas d'automatisation. Les jeux étaient écrits en code machine ou en assembleur.


### Début des moteurs de jeu 
Ce sont dans les années 1990 que les moteurs de jeu sont apparus avec des jeux de tir à la première personne. Doom est un des premiers jeux dont le code peut être réutilisé pour créer d'autres jeux. On l'appelle le moteur de jeu Doom. Dans le temps, on l'appelait "id Tech 1". Le moteur de jeu populaire Unreal créé par Epic Games était basé sur ce dernier.

Dans les années 2000, les moteurs de jeu sont devenus très utilisés dans le développement des jeux par les grandes entreprises. La technologie s'évoluait rapidement.

Dans les années 2010, ils sont devenus abordables pour le public. Les mêmes outils que les grandes entreprises utilisaient étaient donc faciles d'accès. Beaucoup de petites entreprises ou d'équipes de développeurs se sont mises à développer des jeux. Les moteurs de jeu Godot, Unity et Unreal Engine se sont explosés en popularité.

Dans les années 2020, les moteurs de jeu sont plus performants que jamais grâce à l'évolution de la technologie moderne, du graphisme et à l'intelligence artificielle. 


### Moteurs de jeu
Voici quelques moteurs de jeu les plus connus :
| Open source | Non open source |
| :---:                  | :---:           | 
| Godot                  | Unity           | 
| Bevy                   | Unreal Engine   | 
| Stride                 | Frostbite       | 
| O3DE                   | RenderWare      | 


</br>

## Tableau de comparaison entre moteurs de jeu
| Moteur        | Open source | Licence                 | Langages de programmation | Usage typique                          | Plateformes        | Cout                     |
| :---:         | :---:       | :---:                   | :---:                   | :---:                                   | :---:              | :---:
| Godot         | ✔️        | MIT                       | GDScript, C#, C++       | Projets indépendants, 2D et 3D          | Windows, Linux, macOS, Android, iOS, Web, VR, AR | Gratuit, sans redevance |
| Bevy          | ✔️        | MIT ou Apache 2.0         | Rust (architecture ECS) | Projets en Rust                         | Windows, Linux, macOS, Android, iOS, Web avec limites | Gratuit, sans redevance |
| Stride        | ✔️        | MIT                       | C#                      | 3D et 2D avec éditeur                   | Windows, Linux, macOS, Android, iOS | Gratuit, sans redevance |
| O3DE          | ✔️        | Apache 2.0                | C++, Python, Lua        | 3D, utilisée pour New World              | Windows, Linux, macOS expérimental, Android, iOS expérimental | Gratuit, sans redevance |
| Unity         | ❌        | Propriétaire              | C#                      | Mobile, XR, multiplateforme, 2D et 3D   | Windows, Linux, macOS, Android, iOS, Web, VR, AR | Gratuit sous 200 000$ de revenus, puis Pro à 2 310$ par an et par siège |
| Unreal Engine | ❌        | Propriétaire              | C++, Blueprints         | 3D haut de gamme, titres AAA            | Windows, Linux, macOS, Android, iOS, Web non officiel, VR, AR mobile | Gratuit, puis 5% au-delà de 1 M$ par jeu |

Source : Généré par Perplexity AI

Les redevances, qui sont appelées « royalties » en anglais, sont des revenus générés par les droits d'utilisation des logiciels à la compagnie qui les a créés. Habituellement, elles sont calculées selon l'utilisation ou les revenus générés par les jeux.


</br>

## Qu'est-ce que Godot?
![Photo](/420-5G4/images/Godot_logo.svg)

Godot est un moteur de jeu qui sert principalement à développer des jeux vidéos (2D, 3D). Il est léger, simple et modulaire. Il peut même être utilisé pour créer des applications de bureau, mobile ou Web. Ce qui est développé peut donc être sur n'importe quelle plateforme (ex. Linux, macOS, Windows, Android, iOS, Web HTML5).

Godot est open source sous la [licence MIT](https://docs.godotengine.org/fr/4.x/about/complying_with_licenses.html#doc-complying-with-licenses) sans conditions et sans redevances. Les utilisateurs de Godot sont propriétaires de leurs propres jeux. S'ils décident de vendre leurs jeux, Godot ne reçoit aucun revenu.

Les utilisateurs modifient à leur guise le moteur de jeu Godot pour l'adapter au développement de leurs jeux. Il est amélioré et maintenu par sa communauté. Tout le monde peut contribuer à son amélioration. Il est financé par Godot Foundation, un organisme à but non lucratif. Il ne dépend pas d'une grande entreprise.

Comme un moteur de jeu est composé de plusieurs fonctionnalités, voici une liste brève ce qu'il peut éditer :
- Code
- Animation
- Tilemap
- Shaders
- Débogueur

</br>

## Qui a développé Godot
Le moteur de jeu Godot a été développé par Juan Linietsky et Ariel Manzur, des développeurs logiciels situés à Buenos Aires en Argentine en 2001. Il a été initialement conçu pour des compagnies. Ensuite, en 2014, il a été réécrit et a été publié en logiciel libre.

</br>

## Langages de programmation utilisés
C++, C# et GDScript sont les langages de programmation officiels, les plus utilisées et les plus supportées par la communauté de Godot. La performance est optimale si on les utilise interchangeablement. D'autres langages de programmation peuvent aussi être utilisés pour programmer avec une extension ajoutée l'API GDExtension, mais il n'y a pas beaucoup de support dans la communauté.

__GDScript__ </br>
GDScript est un langage de programmation propre à l'éditeur de Godot. Il est inspiré de Python qui est simple à apprendre. La performance est moyennement rapide, facile à utiliser et puisssante pour développer des jeux vidéos. Elle a été créée pour utiliser le minimum de code pour développer et pour faire le moins d'intégrations, ce qui le rendait moins performant et moins efficace. Avant GDScript, il y avait une liste de problèmes.

__C#__ </br>
L'utilisation de C# est récente dans Godot, donc il se peut qu'il y ait encore des problèmes, mais la communauté est active, et peut recevoir facilement de l'aide. Elle est utilisée pour la performance, similaire à GDScript. Dans certains cas, elle est plus rapide.

__C++__ </br>
C++ peut être utilisé dans Godot avec une extension nommée GDExtension. Elle est plus rapide que C# et GDScript, mais elle n'est pas facile à programmer avec. Avec C++, la compilation doit être faite à chaque changement, ce qui rend le développement plus lent. Programmer dans cette langue demande plus de temps. 

</br>

## Préconnaissances avant d'utiliser?
Pas besoin de connaissances avant d'utiliser Godot. 

Par contre, si l'envie de développer des jeux plus complexes est dans tes plans ou que tu ne connais pas de langages de programmation, c'est recommandé de t'initier à GDScript. Voici [un cours interactif](https://school.gdquest.com/courses/learn_2d_gamedev_godot_4/learn_gdscript/learn_gdscript_app#lets-get-started ) créé par GDQuest, une entreprise sociale regroupant des personnes qui créent des tutoriels informatifs pour bien apprendre Godot aux utilisateurs. Les initiés peuvent également débuter avec des tutoriels offerts sur le site officiel de Godot ou même sur YouTube qui en a pleins.

Si tu connais des langages de programmation tels que C++ ou/et C#, il est également recommandé de commencer à apprendre GDScript pour comprendre comment fonctionne Godot, puisqu'il y a plein de tutoriels avec Godot comparativement aux autres langages de programmation. Ensuite, si tu veux aller plus loin que le langage du moteur de jeu offre, tu pourras intégrer le C++ ou le C#. Il peut être plus simple de coder soi-même les actions. Les trois langages de programmation peuvent être utilisés simultanément dans le développement de ton jeu.


</br>
</br>

## Jeux développés
Godot peut créer presque tous les genres de jeux 2D ou 3D sur ordinateur, mobile, Web, console ou réalité virtuelle.

Les genres de jeux les plus développés regroupent les aventures en pixel art, les jeux d'arcade et les jeux de stratégie. D'autres genres sont aussi développés : 
- 3D
- Course
- Aventure
- RPG
- Stratégie
- Horreur
- Arcade
- Etc.

Voici une [liste sur le site officiel de Godot](https://godotengine.org/showcase/) que vous pouvez consulter.

</br>
</br>

## Installer Godot
Plusieurs types de plateformes acceptent le téléchargement de Godot telles que :
- Windows
- MacOs
- Linux
- Navigateur Web (Godot Editor)

Avant d'installer Godot sur la plateforme choisie, il est recommandé de vérifier la configuration requise de votre appareil dans la [documentation officielle de Godot](https://docs.godotengine.org/fr/4.x/about/system_requirements.html) et selon la version choisie.

</br>

###### __Plusieurs choix de versions à télécharger__ </br>

Tu peux aussi télécharger Godot sur itch.io, Steam et Epic Games si tu as déjà des bibliothèques de jeux.

Sur la plateforme officielle de Godot, tu peux choisir n'importe quelle version à télécharger, des anciennes versions au plus récentes. Tu peux même télécharger plusieurs. Dans chaque version, on voit deux types de versions à télécharger. La première est la version standard de Godot avec GDScript. La deuxième est une version avec GDScript et C#. Cette version prend un peu plus d'espaces sur ton disque.

![Photo](/420-5G4/images/TelechargerGodot/telechargements_godot.png)

</br>
</br>

## Principales sections du moteur de jeu Godot

##### __Gestionnaire de projet__
Lorsque vous venez de télécharger Godot et vous l'ouvrez, le gestionnaire de projets est apparaît. Évidemment, il est également vide. 

![Photo](/420-5G4/images/NotesCours/gestionnaire_projets_vide.png)

Vous avez ces options-ci : 

__*Créer un projet* :__ </br>
Lorsque vous créez un nouveau projet, vous assignez un nom de projet, le chemin du projet et le choix entre trois types de rendu (Forward+, Mobile ou Compatibilité). C'est pour décider sur quel type de plateforme vous désirez que votre application roule dessus. Il peut être changé plus tard. Vous indiquez également le contrôle de version Git ou aucun.

![Photo](/420-5G4/images/NotesCours/creer_nouveau_projet.png)


__*Importer un projet existant* :__ </br> 
À partir de votre ordinateur, vous ouvrez un projet déjà existant et continuez à le développer dans Godot. 


__*Scanner* :__ </br>
L'option *Scanner* est pour que Godot cherche des projets Godot dans un dossier précis. Il est utile si vous cherchez un projet Godot dans un dossier très volumineux rempli de différents types de jeux et de projets.


__*Bibliothèque d'assets* :__ </br>
Par défaut, la bibliothèque d'assets n'est pas connecté à Internet par mesure de confidentialité et de sécurité. Il peut être activé et désactivé au milieu de l'écran dans le gestionnaire vide ou dans les paramètres.

La bibliothèque assets est utile lorsque tu recherches des paquets pour commencer ton projet. Elle n'est pas exhaustive. Tu peux seulement trouver des paquets officiels de Godot. Tu peux trouver des assets gratuits sur des sites non officiels comme [Kenney](https://kenney.nl/) ou [Itch](https://itch.io/).

Lorsque la bibliothèque est en ligne :

![Photo](/420-5G4/images/NotesCours/biblio_assets_gestionnaire.png)


__*Paramètres* :__ </br>
Dans les paramètres, il n'y a pas beaucoup de paramètres, mais l'essentielle est présente. Vous pouvez changer de langue. La liste est exhaustive. Il y a plusieurs choix pour le thème de l'interface et pour l'échelle d'affichage. Le mode réseau est pour permettre Godot d'accéder à Internet. C'est ce paramètre que vous activez pour permettre à la *Bibliothèque d'assets* d'être en ligne. L'option de vérifier les mises à jour ou non est à votre choix également, ainsi que la convention de nommage des répertoires.

![Photo](/420-5G4/images/NotesCours/parametres_gestionnaire.png)

D'autres options sont offertes dans la colonne droite telles que trier, afficher l'édition du projet, l'exécuter, renommer, dupliquer, gérer les étiquettes et supprimer les projets sont à la disposition de l'utilisateur.

</br>

##### __Vue 2D__
Cette vue est l'éditeur d'animation pour créer des projets 2D. Lorsque nous ouvrons Godot pour la première fois, l'utilisateur est dirigé à cette vue. C'est l'espace de travail où on rassemble tous les éditeurs pour construire les interfaces d'un jeu 2D.

Voici un aperçu de la vue 2D :

![Photo](/420-5G4/images/NotesCours/editeur_godot_ouvert.png)

1. __Onglets menus__ </br>

2. __Scène__ </br>
Cette section est un éditeur de scène où on crée les noeuds principaux et les noeuds enfants pour les relier entre eux. C'est dans cette section qu'on crée notre arbre de noeuds.

3. __Système de fichiers__ </br>
La section *Système de fichiers* affiche les fichiers du projet (scripts, assets, sons..).

4. __Écrans principaux__
Raccourcis aux différents écrans principaux. 

5. __Zone d'affichage et d'édition (ViewPort)__ </br>
 Cette section est où tu vois et construis tes interfaces de jeu.

6. __Panneau inférieur (Bottom Panel)__ </br>
Le panneau inférieur est une console composée du terminal, du débogueur, d'un éditeur audio, d'un éditeur d'animation et d'un éditeur shade. C'est où qu'on puisse afficher également les ensembles de tuiles.

7. __Boutons de contrôle__ </br>
Il rassemble des boutons pour démarrer le jeu, suspendre le projet, arrêter le jeu, jouer une scène actuelle ou spécifique et changer le type de plateforme qu'on aimerait que le jeu ou l'application soit compatible avec. 

8. __Inspecteur__ </br>
Cette section est pour changer les propriétés des objets, par exemple, la position, la texture, la collision, et autres.

</br>

##### __Vue 3D__
La vue 3D complémente le 2D où on trouve les éditeurs pour modifier les différents niveaux visuels, les lumières et travailler sur la modélisation pour transformer les animations en 3D.

![Photo](/420-5G4/images/NotesCours/vue_3D.png)

</br>

##### __Script__
Dans cet écran, c'est l'éditeur de code où tu programmes toutes les actions des personnages ou des animations.
![Photo](/420-5G4/images/NotesCours/ecran_script.png)

</br>

##### __Jeu__
Cet écran est pour démarrer le jeu, mais c'est la même chose que si tu cliques sur le raccourci démarrer dans les boutons de contrôles. Lorsque tu le démarres, habituellement une fenêtre apparaît pour jouer le jeu.

![Photo](/420-5G4/images/NotesCours/ecran_jeu.png)

</br>

##### __AssetLib__
Dans cet écran, c'est la même chose que si tu étais dans la bibliothèque assets dans le gestionnaire des projets.
![Photo](/420-5G4/images/NotesCours/ecran_assetlib.png)


</br>

## Commandes utiles à savoir

| Action                 | Commandes Windows     | Commandes macOS      |
| :---:                  | :---:                 | :---:                |
|  Ouvrir éditeur 2D     | Ctrl + F1             | Cmd + Ctrl + 1       |
|  Ouvrir éditeur 3D     | Ctrl + F2             | Cmd + Ctrl + 2       |
|  Ouvrir éditeur script | Ctrl + F3             | Cmd + Ctrl + 3       |
|  Rechercher            | F1                    | Alt + Space          |
|  Ouvrir une scène      | Ctrl + O              | Cmd + O              |
|  Fermer la scène       | Ctrl + Shift + W      | Cmd + W              |
|  Sauvegarder la scène  | Ctrl + S              | Cmd + S              |
|  Retourner en arrière  | Ctrl + Z              | Cmd + Z              |
|  Jouer                 | F5                    | Cmd + B              |
|  Lancer la scène       | F6                    | Cmd + R              |
|  Scène en pause        | F7                    | Cmd + Ctrl + Y       |
|  Arrêter               | F8                    | Cmd + .              |
|  Zoom                  | Ctrl + =              | Cmd + =              |
|  Dezoom                | Ctrl + -              | Cmd + -              |
|  Ajouter noeud enfant  | Ctrl + A              | Cmd + A              |
|  Appliquer collision à une tuile | F           | F                    |
|  Annuler collision à une tuile   | C           | C                    |


</br>

## Concepts clés

##### Arbre de noeud et les noeuds
L'arbre de noeud et les noeuds sont des concepts qu'on utilise toujours dans Godot. Les noeuds forment les personnages, une armure ou autre. L'arbre de noeud est la structure de la scène qui relie tous les petits noeuds (éléments) ensemble.

##### Scènes
Les scènes sont des éléments réutilisables dans le jeu. Il peut être un personnage, un lieu, un niveau ou n'importe quoi.

##### Signaux
Les signaux permettent aux scènes de se communiquer entre eux lorsqu'un événement se passe.


</br>

## Vocabulaires Godot

__Arbre de scène__ </br>
Structure de noeuds qui compose la scène.

__CollisionShape__ </br>
Peut être en 2D ou 3D. C'est la forme physique du noeud.

__Camera__ </br>
Peut être 2D ou 3D. La caméra permet de suivre le personnage lorsqu'on joue sur l'écran si elle est assignée à un personnage qui bouge.

__CharacterBody__ </br>
Peut être 2D ou 3D. Un noeud pour créer un personnage qui bouge.

__GDScript__ </br>
Langage de programmation propre au moteur de recherche Godot.

__Noeud principal__ </br>
Noeud qui est à la tête de tous les noeuds.

__Noeud enfant__ </br>
Noeud qui est en dessous d'un autre noeud.

__Scène__ </br>
Une scène est un ensemble de noeuds. On peut réutiliser la scène autant de fois qu'on veut.

__Sprite2D__ </br>
Un noeud pour afficher les images d'un personnage, d'un décor ou d'un objet quelconque.

__Texture__ </br>
Images assignées à un noeud pour l'afficher physiquement dans l'écran.

__TileMap ou TileMapLayer__ </br>
TileMap est une version dépréciée depuis la version 4.3 de Godot. À la place, TileMapLayer est utilisée. Elle sert à construire des niveaux dans le jeu, par exemple, le terrain et les murs dans le jeu.

__TileSet__ </br>
L'ensemble de tuiles sert à peindre les niveaux dans TileMap ou TileMapLayer.

__Scripts__ </br>
En d'autres mots, dans les langages de programmation, les scripts sont des classes. Ils contiennent les événements des personnages ou des objets dans le jeu. 

__Signal__ </br>
Système de communication entre les noeuds ou les scènes pour déclencher des événements.


</br>
</br>

## Atelier
Après avoir appris un peu sur Godot, on va apprendre à créer un mini jeu avec Godot.

Pour aller à l'atelier, cliquez [ici](http://127.0.0.1:1313/420-5G4/projet/remises/godot_moteur_jeux_my/atelier/#pr%C3%A9requis).

</br>
</br>

##### Références
BACKND. (2025, 7 mai). “What is Your Game Developed With ? ” — The History of Game Engines. Medium. Consulté le 10 décembre 2026, à l’adresse https://medium.com/%40backnd/what-is-your-game-developed-with-the-history-of-game-engines-4a2863d2f8d5

Contributeurs aux projets Wikimedia. (2026, août 7). Moteur de jeu. https://fr.wikipedia.org/wiki/Moteur_de_jeu

Documentation Godot – branche master. (s. d.). Godot Engine Documentation. https://docs.godotengine.org/fr/4.x/

Godot 4.0 (regular vs. .NET version) Pros & Cons of each version ?  (2023, 1 mai). GameDev.tv. https://community.gamedev.tv/t/godot-4-0-regular-vs-net-version-pros-cons-of-each-version/225424

ispmanager.com. (2024, 17 décembre). The history of game engines — from assembly coding to photorealism and AI. DEV Community. https://dev.to/ispmanager/the-history-of-game-engines-from-assembly-coding-to-photorealism-and-ai-d9h

Office québécois de la langue française. (2009). moteur de jeu. Vitreine Linguistique. Consulté le 9 décembre 2026, à l’adresse https://vitrinelinguistique.oqlf.gouv.qc.ca/fiche-gdt/fiche/39373/moteur-de-jeu

Perplexity. (s. d.). Perplexity AI. https://www.perplexity.ai/

Wikipedia contributors. (2026, 10 décembre). Godot (game engine). Wikipedia. https://en.wikipedia.org/wiki/Godot_(game_engine)

__Images__  </br>
ChatGPT. (s. d.). ChatGPT. https://chatgpt.com/ [Image Moteurs de jeux]

Contributeurs aux projets Wikimedia. (2026b, décembre 11). Godot (moteur de jeu). https://fr.wikipedia.org/wiki/Godot_(moteur_de_jeu)#/media/Fichier:Godot_logo.svg

Engine, G. (s. d.). Download for Windows – Godot Engine. Godot Engine. https://godotengine.org/download/windows/

