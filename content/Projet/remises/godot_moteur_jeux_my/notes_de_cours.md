+++
title = "Notes de cours"
weight = 2
+++

</br>
</br>

## Introduction sur les moteurs de jeu
> Logiciel qui regroupe et gère en temps réel les fonctionnalités principales d'un jeu vidéo liées au graphisme, au son, à la simulation physique, à l'intelligence artificielle et à la communication réseau, et qui est conçu spécifiquement pour la création et le développement de jeux vidéo. </br>
> Source : [Vitrine linguistique du OQLF](https://vitrinelinguistique.oqlf.gouv.qc.ca/fiche-gdt/fiche/39373/moteur-de-jeu)


Les moteurs de jeu sont à la base composés de logiciels qui font des calculs de géométrie et de physique. Dans d'autres mots, ils sont plutôt plusieurs moteurs de jeu spécialisés (graphisme, son, physique, programmation, animations, intelligence artificielle) intégrés ensemble dans un gros moteur de jeu.

Ils sont considérés comme des grosses boîtes à outils qui rassemblent plusieurs fonctionnalités communes pour créer des jeux. Ils peuvent être réutiliser pour chaque jeu, sans avoir la nécessité de les recréer, ce qui permet aux développeurs de se concentrer au développement et au contenu de leur jeu.

Certains studios de création de jeux peuvent même décider de créer leur propre moteur de jeu pour développer leur jeu en combinant des moteurs spécialisés achetés ou open sources, ou même de les créer eux-mêmes.


### Avant l'existence des moteurs de jeu
Dans les années 70 et début 80, avant que les moteurs de jeu existaient, les développeurs devaient associer chaque ligne de code aux matériels informatiques. Il n'y avait pas d'automatisation. Les jeux étaient écrits en code machine ou en assembleur.


### Début des moteurs de jeu 
Ce sont dans les années 1990 que les moteurs de jeu sont apparues avec des jeux de tir à la première personne. Doom est un des premiers jeux dont le code peut être réutilisé pour créer d'autres jeux. On l'appelle le moteur de jeu Doom. Dans le temps, on l'appelait "id Tech 1". Le moteur de jeu populaire Unreal créé par Epic Games était basé sur ce dernier.

Dans les années 2000, les moteurs de jeu sont devenus très utilisés dans le développement des jeux par les grandes entreprises. La technologie s'évoluait rapidement.

Dans les années 2010, ils sont devenus abordables pour le public. Les mêmes outils que les grandes entreprises utilisaient étaient donc facile d'accès. Beaucoup de petites entreprises ou d'équipes de développeurs se sont mises à développer des jeux. Les moteurs de jeu Godot, Unity et Unreal Engine se sont explosés en popularité.

Dans les années 2020, les moteurs de jeu sont plus performants que jamais grâce à l'évolution de la technologie moderne, du graphisme et à l'intelligence artificelle. 


### Moteurs de jeu
Voici quelques moteurs de jeu les plus connus :
| Open source | Non open source |
| :---:                  | :---:           | 
| Godot                  | Unity           | 
| Bevy                   | Unreal Engine   | 
| Stride                 | Frostbite       | 
| O3DE                   | RenderWare      | 


</br>
</br>

## Tableau de comparaison entre moteurs de jeu
| Moteur        | Open source | Licence                 | Langages de programmation | Usage typique                          | Plateformes        | Coùt                     |
| :---:         | :---:       | :---:                   | :---:                   | :---:                                   | :---:              | :---:
| Godot         | ✔️        | MIT                       | GDScript, C#, C++       | Projets indépendants, 2D et 3D          | Windows, Linux, macOS, Android, iOS, Web, VR, AR | Gratuit, sans redevance |
| Bevy          | ✔️        | MIT ou Apache 2.0         | Rust (architecture ECS) | Projets en Rust                         | Windows, Linux, macOS, Android, iOS, Web avec limites | Gratuit, sans redevance |
| Stride        | ✔️        | MIT                       | C#                      | 3D et 2D avec éditeur                   | Windows, Linux, macOS, Android, iOS | Gratuit, sans redevance |
| O3DE          | ✔️        | Apache 2.0                | C++, Python, Lua        | 3D, utilisé pour New World              | Windows, Linux, macOS expérimental, Android, iOS expérimental | Gratuit, sans redevance |
| Unity         | ❌        | Propriétaire              | C#                      | Mobile, XR, multiplateforme, 2D et 3D   | Windows, Linux, macOS, Android, iOS, Web, VR, AR | Gratuit sous 200 000$ de revenus, puis Pro à 2 310$ par an et par siège |
| Unreal Engine | ❌        | Propriétaire              | C++, Blueprints         | 3D haut de gamme, titres AAA            | Windows, Linux, macOS, Android, iOS, Web non officiel, VR, AR mobile | Gratuit, puis 5% au-delà de 1 M$ par jeu |

Source : Généré par Perplexity AI

Les redevances, qui sont appelées « royalties » en anglais, sont des revenus générés par les droits d'utilisation des logiciels à la compagnie qui les a créés. Habituellement, elles sont calculées selon l'utilisation ou les revenus générés par les jeux.


</br>
</br>

## Qu'est-ce que Godot?
Dans le cadre du cours, nous allons apprendre sur Godot, un des moteurs de jeu les plus populaires.

Godot est un moteur de jeu qui sert à développer des jeux vidéos 2D et 3D. Les jeux développés avec Godot peuvent être joués sur n'importe quelle plateforme (ex. Linux, macOS, Windows, Android, iOS, web HTML5).

Godot est open source sous la [licence MIT](https://docs.godotengine.org/fr/4.x/about/complying_with_licenses.html#doc-complying-with-licenses) sans conditions et sans redevances. Les utilisateurs de Godot sont donc propriétaires de leurs propres jeux. S'ils décident de vendre leurs jeux, Godot ne reçoit aucun revenus.

Les utilisateurs peuvent aussi modifier à leur guise le moteur de jeu Godot pour l'adapter au développement de leurs jeux. Godot est amélioré et maintenu par sa communauté. Tout le monde peut contribuer à son amélioration. Il est financé par Godot Foundation, un organisme à but non lucratif. Il ne dépend pas d'une grande entreprise.

</br>
</br>

## Qui a développé Godot
Godot a été développé par Juan Linietsky et Ariel Manzur, des développeurs logiciels situés à Buenos Aires en Argentine. 

</br>
</br>

## Langages de programmation utilisées
C++, C#, GDScript

Ce sont les langages de programmation les plus utilisées et les plus supportées par la communauté de Godot. D'autres langages de programmation peuvent aussi être utilisées pour programmer, mais il n'y a pas beaucoup de support dans la communauté.


</br>
</br>

## Pré-connaissances avant d'utiliser?
Pas besoin de connaissances avant d'utiliser Godot. 

Par contre, si l'envie de développer des jeux plus complexes est dans tes plans ou que tu ne connais pas de langages de programmation, c'est recommandé de t'initier à GDScript. Voici [un cours interactive](https://school.gdquest.com/courses/learn_2d_gamedev_godot_4/learn_gdscript/learn_gdscript_app#lets-get-started ) créé par GDQuest, une entreprise sociale regroupant des personnes qui crééent des tutoriels informatifs pour bien apprendre Godot aux utilisateurs.

Si tu connais les langages de programmation tels que C++ ou/et C#, tu auras un gros avantage si tu veux aller plus loin que le moteur de jeu offre. Il peut être plus simple de coder soi-même les actions. Tu peux utiliser les trois langages de programmation dans le développement de ton jeu.

Si tu n'as pas de connaissance en code, il n'y a pas d'inquiétude, il est recommandé de commencer d'apprendre par GDScript. Sur le site de , les initiés peuvent débuter par des tutoriels offerts sur le site officiel de Godot ou sur le site de GDQuest. [INSÉRER LIENS]

</br>
</br>

## Jeux développés

[INSÉRER CAPTURE ÉCRANS DES JEUX SUR GODOT]
</br>
https://godotengine.org/showcase/

</br>
</br>

## Principales sections du moteur de jeu Godot
Voici un aperçu du moteur de jeu Godot après avoir l'installer sur notre ordinateur : 

[INSÉRER IMAGE] - Sections encardés en rouge avec des chiffres (en-bas va expliquer c'est quoi l'encadré)

__Quelques vocabulaires à retenir__
- Scene
- Sprite2D
- TileMap
- TileSet
- Tiles
- CollisionShape
- Camera2D

</br>
</br>

## Godot utilise des noeuds


</br>
</br>

## Références ou commandes utiles à savoir
(Shortcuts)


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

ispmanager.com. (2024, 17 décembre). The history of game engines — from assembly coding to photorealism and AI. DEV Community. https://dev.to/ispmanager/the-history-of-game-engines-from-assembly-coding-to-photorealism-and-ai-d9h

Office québécois de la langue française. (2009). moteur de jeu. Vitreine Linguistique. Consulté le 9 décembre 2026, à l’adresse https://vitrinelinguistique.oqlf.gouv.qc.ca/fiche-gdt/fiche/39373/moteur-de-jeu

Perplexity. (s. d.). Perplexity AI. https://www.perplexity.ai/

Wikipedia contributors. (2026, 10 décembre). Godot (game engine). Wikipedia. https://en.wikipedia.org/wiki/Godot_(game_engine)

__Images__ 
