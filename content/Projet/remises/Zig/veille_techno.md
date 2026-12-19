+++
title = "Veille technologique"
weight = 1
+++

# Réponse d'une veille technologique

Avant de nous lancer aux notes de cours, regardons qu'est qu'un modèle LLM peut nous dire sur Zig.  Nous allons aussi comparer ces résultats à d'autres sources d'une recherche manuelle directe pour évaluer l'information générée automatique sur ce sujet technique.

## Premier prompt LLM et réponse du modèle (Claude)
Pour la réponse LLM, j'ai choisi le modèle qui est considéré le plus puissant à ce jour, Claude.  Il est accessible en web: https://claude.ai/new<br>
Voici le prompt envoyé:
> Explique-moi, en termes simples, qu'est-ce que Zig et quelles connaissances sont nécessaires pour comprendre le langage.

Voici sa réponse directe:
> [!info] Réponse
> **Zig en termes simples**
>
> **Zig** est un langage de programmation « système », créé par Andrew Kelley (première version publique vers 2016). C'est un cousin moderne du C : il vise la même chose (écrire des programmes rapides, proches de la machine) mais en corrigeant beaucoup de pièges du C.
>
> **L'idée centrale**
>
> Imaginez le C comme un outil puissant mais sans protections : il fait exactement ce que vous écrivez, même si c'est dangereux. Zig garde cette puissance et ce contrôle, mais rend les **choses explicites** et **prévisibles** :
>
> - **Pas de comportement caché** : pas de mémoire allouée en coulisses, pas de code qui s'exécute sans que vous le voyiez (pas de surcharge d'opérateurs, pas de « magie »).
> - **Gestion de la mémoire manuelle mais claire** : vous choisissez qui alloue la mémoire en passant explicitement un « allocateur » aux fonctions qui en ont besoin.
> - **Gestion des erreurs intégrée** : les erreurs sont des valeurs de retour que le compilateur vous oblige à traiter (try, catch), plutôt que des exceptions ou des codes oubliés.
> - `**comptime**` : la fonctionnalité signature de Zig. Elle permet d'exécuter du code pendant la compilation. Cela remplace à la fois les macros du C et les génériques/templates d'autres langages, avec un seul mécanisme.
> - **Compatibilité avec le C** : vous pouvez appeler des bibliothèques C directement, et même utiliser Zig comme compilateur C (zig cc), très pratique pour la compilation croisée.
>
> **À quoi sert-il ?**
>
>Systèmes d'exploitation, pilotes, jeux vidéo, moteurs, outils en ligne de commande, WebAssembly, logiciels embarqués, ou tout programme où la performance et le contrôle comptent. Des projets connus l'utilisent, comme le runtime **Bun** ou le terminal **Ghostty**.
>
>**Connaissances utiles pour le comprendre**
>
>**Indispensable (les bases) :**
> - Notions générales de programmation : variables, conditions, boucles, fonctions, types.
>
>**Très utile, mais s'apprend en chemin :**
> - **La mémoire** : la différence entre la pile (stack) et le tas (heap), et ce qu'est un pointeur. C'est le concept le plus important pour apprécier Zig.
> - **Les types de données de bas niveau** : entiers de tailles différentes (8, 16, 32, 64 bits), tableaux, tranches (slices).
> - **Un peu de C** : pas obligatoire, mais connaître C rend Zig presque immédiat, car beaucoup de concepts sont les mêmes.
>
>**Pour aller plus loin :**
>- Compilation et édition de liens (comment un programme passe du code à l'exécutable).
>- Concurrence et programmation système (fichiers, réseau, processus).
>
>**Un point d'attention**
>
>Zig est encore **jeune** : il n'a pas atteint la version 1.0 à ma connaissance, donc le langage et sa bibliothèque standard peuvent changer d'une version à l'autre, et les ressources d'apprentissage vieillissent vite. Vérifiez la version de la documentation que vous consultez.
>
>**Par où commencer ?**
>
>Si vous venez de Python ou JavaScript, le plus grand saut est **la gestion manuelle de la mémoire**. Si vous venez de C, C++ ou Rust, vous serez en terrain connu. Dans tous les cas, la documentation officielle (ziglang.org) et le site Ziglings (petits exercices à corriger) sont de bons points de départ.

Prenais en note que j'ai seulement effacer deux informations:
1. Claude a montré un exemple de 'Hello, world!'.  J'ai l'ai effacé, car on le fera nous-même dans les notes de cours.
2. Claude m'a demandé si je veux le comparer à d'autres langues.  Ce n'était pas nécessaire pour cette section.  La comparaison sera fait dans la partie théorique.  C'est possible qu'il va montrer un peu de biais, c'est ce que je veux éviter à la comparaison.

## Sources pour les notes de cours
Pour nous aider à la comparaison, nous allons utiliser **quatres** de nos sources des notes de cours trouvées par une recherche Internet
- Wikipedia: explique l'historique, le syntax et les caractéristiques
- Site officiel: donne une aperçu approfondie et des exemples de codes
- Site de guide: nous guide plus sur le code
- Dev.to: article qui décrit le bon et le mal de Zig

## Analyse de la réponse et comparaison
Claude nous donne une bonne idée à qu'est-ce que c'est Zig.  Il explique bien en général l'origine, les caractéristiques, les connaissances utiles et l'avertissement.  Par contre, à cause qu'il explique en général, Claude ne va pas très loin et ses informations sont vagues et ambiguë. Il est assez vague, dans la section <u>*À quoi sert-il ?*</u>, sur l'impact que Zig amène.  Il est trop élusive à la section <u>*Pour aller plus loin*</u>.  Il n'explique pas bien comment commencer dans la section <u>_Par où commencer_</u>.  Ce qui est impressionnant, c'est que Claude dit qu'il n'a pas consulté de sources pour donner sa réponse, ses informations viennent de ses connaissances d'entraînement.  Par contre, il est susceptible d'avoir faire des erreurs.  Il nous recommende de consulter le site officiel.
<br>
En comparant aux sources du cours, ces sources sont précises et plus complètes que Claude.  Ils sont facilement accessibles pour une recherche Internet.  Ces sources donnent des explications techniques et des exemples concrets.  Ils nous montrent comment les caractéristiques sont intégrés dans le code.

## Sources réseaux sociaux/youtube
>[!tip]- zig va changer la programmation pour toujours
><iframe width="850" height="530" src="https://www.youtube.com/embed/pnnx1bkFXng" title="YouTube video player" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe>
Dans cette vidéo, on comprends pourquoi ça vaut la peine d'apprendre Zig.  Zig est un langage de programmation de systèmes qui peut être facilement apprendre par les nouveaux programmeurs en comparant à C et à Rust.  C est considéré peu sécuritaire en raison de l'absence de la protection automatique de mémoire, alors que Rust est considéré dur à cause de sa gestion stricte de la mémoire.  Dans Zig, tu peux développer ta propre gestion, donc créer tes propres allocateurs et tes propres règles.  Aussi, la vidéo nous montre qu'on est aussi responsable de la gestion des erreurs et Zig fournit des `runtime panics`.  En bref, si un nouveau programmeur aimerait avoir un goût d'un logiciel plus sécuritaire, Zig est recommandé.

>[!tip]- Développer un jeu avec Zig est en fait très bon
><iframe width="850" height="530" src="https://www.youtube.com/embed/-xIFpg7sBVs" title="YouTube video player" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe>
Cette vidéo explique comment développer un jeu avec Zig.  Alors que tu as besoin des librairies faits par plusieurs personnes dans la communauté, coder avec Zig fait preuve d'être facile à cause de sa simplicité.  Tu as le contrôle absolue de tous les codes que tu as créé, il n'y a pas de code secret qui s'exécute en arrière quand tu exécute ton code.  Le code Zig est considéré plus lisable que les autres codes de langages programmation.  Par contre, le langage est toujours jeune et peut faire des fautes.  Par exemple, ne dit pas un erreur quand exécuter, mais quand compiler le code.

## Conclusion
Cette veille technologique nous permets de comprendre l'idée générale de Zig et ses aspects techniques.  Les sources choisies pour les notes nous offres des explications et exemples concrets des aspects techniques et du code Zig.  L'article choisi nous démontre le pour et contre de Zig.  Les vidéos nous montrent pourquoi des personnes préfèrent Zig et recommandent d'en apprendre

Notre veille fournit ainsi une base solide pour la partie plus théorique des notes du cours.