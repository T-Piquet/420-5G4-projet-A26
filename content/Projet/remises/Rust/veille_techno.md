+++
title = "Veille technologique"
weight = 1
+++

## 1. Premier prompt LLm utilisé
Pour commencer, ntore recherche, nous avons choisi de comparer les résultats fournis par un modèle LLM(Claude). Nous avons ensuite fait notre propre recherche manuellement.

>[!info]
>Explique, en termes simple et structuré, comment Rust est plus efficace pour la sécurité de la mémoire dans un projet au lieu  d'autres languages de programmation dans les projets de type  système d'exploitation ou dans  le backend d'un projet .
## Réponse du modèle (Claude):
Version :Sonnet 5.5

>[!info]-
>Rust et la sécurité mémoire : pourquoi c'est plus efficace
>1. Le problème de départ
>
>Dans des langages comme C et C++, le programmeur gère lui-même la mémoire (allocation, libération, accès). Une seule erreur peut causer :
>
>Use-after-free : utiliser une zone mémoire déjà libérée
>Buffer overflow : écrire au-delà d'un tableau
>Double free : libérer deux fois la même mémoire
>Data race : deux threads qui modifient la même donnée en même temps
>Pointeur nul / dangling pointer : pointer vers du vide
>
>Ces bogues sont à l'origine d'une grande partie des failles de sécurité (Microsoft et Google estiment environ 70 % de leurs vulnérabilités graves).
>
>2. L'approche de Rust : les règles sont vérifiées à la compilation
>
>Rust ne s'appuie ni sur le programmeur (comme C/C++) ni sur un ramasse-miettes à l'exécution (comme Java, Go ou Python). Il impose des règles que le compilateur vérifie avant même que le programme existe.
>
>Les 3 piliers
>
>a) L'ownership (propriété)
>Chaque valeur a un seul propriétaire. Quand il sort de portée, la mémoire est libérée automatiquement. Résultat : pas de fuite, pas de double free.
>
>b) Le borrowing (emprunt)
>On peut prêter une valeur :
>
>soit plusieurs lecteurs en même temps,
>soit un seul écrivain,
>mais jamais les deux simultanément.
>
>Cela élimine les data races et les accès invalides.
>
>c) Les lifetimes (durées de vie)
>Le compilateur vérifie qu'une référence ne survit jamais à la donnée qu'elle pointe. Résultat : pas de dangling pointer.
>
>À cela s'ajoutent les vérifications des bornes de tableaux et l'absence de pointeur nul (on utilise Option<T> à la place).
>
>3. Comparaison avec les autres langages
>Critère	C / C++	Java / Go / Python	Rust
>Gestion mémoire	Manuelle	Ramasse-miettes	Vérifiée à la >compilation
>Bogues mémoire	Possibles, fréquents	Rares	Impossibles en code « safe »
>Data races	Possibles	Possibles (Java, Go)	Bloquées par le compilateur
>Performance	Excellente	Bonne, mais pauses du GC	Excellente (comparable au C)
>Coût à l'exécution	Aucun	GC + mémoire supplémentaire	Aucun
>
>L'avantage clé : Rust offre la sécurité des langages à GC avec la >performance du C.
>
>4. Application aux systèmes d'exploitation
>
>Dans un OS, on a besoin de contrôle total du matériel, sans runtime ni ramasse-miettes. Seuls C, C++ et Rust le permettent.
>
>Pas de GC : indispensable pour le noyau, les pilotes, l'embarqué, le temps réel.
>Sécurité : un bogue mémoire dans le noyau compromet tout le système.
>Exemples réels : Rust est intégré au noyau Linux (pour les pilotes), utilisé dans Windows, Android (réduction nette des failles mémoire après adoption) et dans des OS entièrement en Rust comme Redox.
>Le bloc unsafe permet de faire les opérations bas niveau nécessaires, mais il reste limité et isolé, donc facile à auditer.
>5. Application au backend
>Concurrence sûre : pour les serveurs qui gèrent des milliers de requêtes simultanées, le compilateur empêche les data races (« fearless concurrency »).
>Performances prévisibles : pas de pauses du ramasse-miettes, donc une latence stable (utile pour les API à fort trafic).
>Faible consommation : moins de mémoire et de CPU, donc des coûts d'infrastructure réduits.
>Fiabilité : le système de types (Result, Option) oblige à gérer les erreurs explicitement.
>Écosystème : frameworks comme Axum, Actix ou Rocket, et runtime asynchrone Tokio.
>6. Limites à connaître
>Courbe d'apprentissage plus raide (le « combat avec le borrow checker »).
>Compilation plus lente que Go, par exemple.
>Écosystème plus jeune que Java ou Python pour certains domaines.
>unsafe existe : la sécurité n'est garantie que si ce code est correct.
>Rust ne protège pas des bogues logiques (seulement des bogues mémoire et de concurrence).
>7. En résumé
>
>Rust déplace la détection des erreurs mémoire de l'exécution (où elles deviennent des failles) vers la compilation (où elles deviennent de simples erreurs à corriger), sans sacrifier la performance.
>
>Quand le choisir ?
>
>OS, pilotes, embarqué, composants critiques en sécurité → Rust est un excellent choix.
>Backend à forte charge ou à faible latence → très pertinent.
>Prototype rapide, script, CRUD simple → Python, Go ou Node.js peuvent être plus productifs.
>
>Si vous le souhaitez, je peux illustrer ces concepts avec un petit exemple de code Rust comparé à du C.
>
>Dans les projets de type système d'exploitation, explique,   comment est-ce que Rust remplace le ramasse-miettes(garbage collector).
>
>Comment Rust remplace le ramasse-miettes dans un OS
>1. Pourquoi un OS ne peut pas utiliser de ramasse-miettes
>
>Un ramasse-miettes (GC) est un programme qui tourne pendant l'exécution pour repérer et libérer la mémoire inutilisée. Dans un OS, c'est inutilisable pour plusieurs raisons :
>
>Le GC lui-même a besoin d'un OS : il demande de la mémoire, des threads, etc. Or, c'est justement l'OS qu'on construit.
>Pauses imprévisibles : le GC peut figer le programme un instant. Inacceptable pour un noyau, un pilote ou du temps réel.
>Consommation supplémentaire : le GC utilise du CPU et de la mémoire en plus.
>Contrôle insuffisant : un noyau doit décider précisément où et quand la mémoire est utilisée (registres matériels, DMA, tables de pages).
>2. L'idée de Rust : décider à la compilation, pas à l'exécution
>
>Un GC répond à la question « cette mémoire est-elle encore utilisée ? » en cours d'exécution.
>
>Rust répond à la même question pendant la compilation, grâce à des règles strictes. Le compilateur sait exactement quand chaque donnée n'est plus nécessaire et insère lui-même l'appel de libération au bon endroit.
>
>Le GC fait le ménage pendant la fête. Rust a planifié le ménage avant la fête, et l'a écrit dans le programme.
>
>3. Le mécanisme : ownership + RAII
>
>Ownership : chaque valeur a un seul propriétaire. Quand le propriétaire sort de portée, la valeur est détruite.
>
>RAII (Resource Acquisition Is Initialization) : la libération d'une ressource est liée à la fin de vie de la variable. Rust appelle automatiquement drop().
>
>rust
>fn exemple() {
>    let tampon = Vec::new();   // mémoire allouée
>    // ... utilisation ...
>}                              // <- le compilateur insère ici la >libération
>
>Il n'y a ni free() à écrire à la main (comme en C), ni GC qui passe plus tard : la libération est déterministe, toujours au même endroit.
>
>4. Comparaison
>Critère	Avec GC (Java, Go)	Rust
>Moment de la libération	Imprévisible	Précis, connu à la compilation
>Travail à l'exécution	Oui (le GC tourne)	Aucun
>Pauses	Possibles	Aucune
>Mémoire supplémentaire	Oui	Non
>Utilisable sans OS	Non	Oui (#![no_std])
>5. Ce qui rend cela possible dans un noyau
>
>#![no_std] : Rust peut être compilé sans bibliothèque standard, donc sans dépendre d'un OS. Il ne reste que le noyau du langage (core), qui n'alloue rien tout seul.
>
>Allocateurs personnalisés : le développeur de l'OS écrit son propre allocateur (par exemple pour gérer les pages mémoire), et Rust l'utilise pour tout ce qui est alloué.
>
>Types intelligents sans GC :
>
>Box<T> : allocation unique, libérée à la sortie de portée.
>Rc<T> / Arc<T> : comptage de références quand plusieurs propriétaires sont nécessaires (libération quand le compteur tombe à zéro, sans passage d'un GC).
>Drop : permet de libérer aussi des ressources non mémoire (verrous, fichiers, périphériques).
>
>unsafe limité : pour les accès matériels, on isole le code dangereux dans de petits blocs, et on l'enveloppe dans une interface sûre.
>
>6. Ce que Rust ne fait pas à votre place
>Il n'élimine pas toutes les fuites : des cycles avec Rc ou mem::forget peuvent en créer (mais c'est considéré comme « sûr » et rare).
>Le comptage de références (Rc/Arc) a un petit coût à l'exécution, contrairement à l'ownership simple.
>Il faut apprendre à penser en termes de propriété et de durée de vie.
>7. En résumé
>
>Rust ne « nettoie » pas la mémoire pendant l'exécution : il prouve à la compilation quand chaque donnée peut être libérée, puis écrit lui-même la libération dans le programme.
>
>Résultat pour un OS : la sécurité d'un langage à GC, mais avec un comportement prévisible, sans pauses, sans runtime, et utilisable directement sur le matériel.



## Audit des citations:
L'explication du modèle explique bien la différence entre Rust et les autres langages de programmations.
Cependant, le modèle prend les informations de l'article et il se base sur les informations de comparaison écrite dans les sites de blog. Le modèle résume les faits dans son explication mais, il ne donne pas des sources lors de son explication. Il les donne après une demande.

## Comparaison méthodologique:
https://strapi.io/blog/rust-vs-other-programming-languages-what-sets-rust-apart

En comparant avec uen recherche manuelle, j'ai trouvé un article qui explique la différence entre les langages de programmation et Claude.


## 3. Deuxième question:
>[!info]
>Explique, en termes simple et structuré, les 3 pilliers de Rust dans le domaine de la sécurité de mémoire: la propriété (Ownership), l'emprunt(borrowing) et la durée de vie (lifetimes).

## Voici la réponse du modèle (Claude)
> [!info] Les 3 piliers de la sécurité mémoire en Rust
> Rust garantit la sécurité mémoire **à la compilation**, sans ramasse-miettes (garbage collector). Les trois concepts ci-dessous travaillent ensemble pour y parvenir.
>
> ---
>
> ## 1. La propriété (Ownership)
>
> **Idée centrale :** chaque valeur a un seul propriétaire à la fois. Quand le propriétaire sort de sa portée, la valeur est automatiquement libérée.
>
> **Les 3 règles :**
> 1. Chaque valeur a un propriétaire.
> 2. Il ne peut y avoir qu'un seul propriétaire à la fois.
> 3. Quand le propriétaire disparaît, la valeur est détruite (libération automatique).
>
> ```rust
> fn main() {
>     let a = String::from("bonjour");
>     let b = a;              // la propriété est DÉPLACÉE vers b
>     // println!("{}", a);   // ❌ Erreur : a n'est plus valide
>     println!("{}", b);      // ✅ OK
> }                           // b sort de portée → mémoire libérée
> ```
>
> **Ce que ça évite :** les fuites mémoire, les libérations doubles (*double free*) et l'utilisation après libération (*use-after-free*).
>
> ---
>
> ## 2. L'emprunt (Borrowing)
>
> **Idée centrale :** au lieu de transférer la propriété, on peut **prêter** une valeur via une référence (`&`), sans en devenir propriétaire.
>
> **Les règles :**
> - Soit **plusieurs références immuables** (`&T`) en même temps,
> - Soit **une seule référence mutable** (`&mut T`),
> - Mais **jamais les deux simultanément**.
>
> ```rust
> fn main() {
>     let mut texte = String::from("salut");
>
>     let r1 = &texte;        // ✅ lecture
>     let r2 = &texte;        // ✅ plusieurs lectures possibles
>     println!("{} {}", r1, r2);
>
>     let r3 = &mut texte;    // ✅ une seule écriture (r1 et r2 ne sont plus utilisées)
>     r3.push_str(" le monde");
> }
> ```
>
> **Analogie :** c'est comme un document partagé. Plusieurs personnes peuvent le *lire* en même temps, mais si quelqu'un doit le *modifier*, il doit être le seul à y accéder.
>
> **Ce que ça évite :** les *data races* (accès concurrents conflictuels) et les modifications inattendues de données partagées.
>
> ---
>
> ## 3. Les durées de vie (Lifetimes)
>
> **Idée centrale :** le compilateur vérifie qu'une référence **ne vit jamais plus longtemps** que la donnée qu'elle pointe. Cela empêche les références « pendantes » (*dangling references*).
>
> ```rust
> fn main() {
>     let r;
>     {
>         let x = 5;
>         r = &x;             // ❌ Erreur : x ne vivra pas assez longtemps
>     }                       // x est détruit ici
>     // println!("{}", r);   // r pointerait vers de la mémoire invalide
> }
> ```
>
> Parfois, le compilateur a besoin d'aide pour comprendre les liens entre références. On utilise alors des **annotations de durée de vie** (`'a`) :
>
> ```rust
> // Le résultat vit au maximum aussi longtemps que les deux arguments
> fn plus_long<'a>(x: &'a str, y: &'a str) -> &'a str {
>     if x.len() > y.len() { x } else { y }
> }
> ```
>
> **Important :** les annotations ne *changent* pas la durée de vie des données, elles *décrivent* les relations pour que le compilateur puisse les vérifier. Dans la majorité des cas, Rust les déduit seul (« élision des durées de vie »).
>
> **Ce que ça évite :** les pointeurs invalides (*dangling pointers*).
>
> ---
>
> ## Vue d'ensemble
>
> | Pilier | Question à laquelle il répond | Problème évité |
> |---|---|---|
> | **Ownership** | *Qui est responsable de cette donnée ?* | Fuites, double free |
> | **Borrowing** | *Qui peut y accéder, et comment ?* | Data races, modifications conflictuelles |
> | **Lifetimes** | *Combien de temps cette référence est-elle valide ?* | Références pendantes, use-after-free |
>
> ## En résumé
>
> Ensemble, ces trois mécanismes forment le **borrow checker** de Rust : un « contrôleur » intégré au compilateur qui refuse de compiler tout code risquant de corrompre la mémoire. Le résultat : des performances proches du C/C++, mais avec une sécurité mémoire garantie, sans coût à l'exécution.
