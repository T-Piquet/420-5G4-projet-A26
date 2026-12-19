+++
title = "Atelier"
weight = 3
+++

## Atelier pratique : gestion de la mémoire en Rust

**Dépôt GitHub :** <https://github.com/R3D70RD/atelier-rust-gestion-memoire>

Cet atelier vous fait expérimenter les mécanismes de gestion de la mémoire de
Rust présentés dans les notes de cours : **stack et heap**, **ownership**,
**move semantics**, **borrowing** et **lifetimes**. Les exercices sont courts,
guidés par le compilateur et vérifiés par des assertions.

Durée estimée : **2 h à 2 h 30** pour une personne qui découvre Rust.

## Objectifs

À la fin de l'atelier, vous serez capable de :

- expliquer la différence entre le stack et le heap ;
- reconnaître un *move* et corriger un code qui réutilise une valeur déplacée ;
- utiliser `&T` et `&mut T` correctement ;
- comprendre pourquoi le compilateur refuse un emprunt qui entre en conflit
  avec une mutation ;
- corriger une référence qui pointerait vers une variable locale détruite ;
- annoter des lifetimes sur une fonction et sur une structure ;
- observer l'ordre de libération des ressources avec le trait `Drop`.

## Prérequis

Aucune connaissance préalable de Rust n'est nécessaire, mais il faut être à
l'aise avec un langage compilé (C, C++, Java, etc.).

Deux façons de faire l'atelier :

1. **Docker** (recommandé, rien à installer à part Docker) ;
2. **Rust local** avec [rustup](https://rustup.rs/).

### Avec Docker

```bash
git clone https://github.com/R3D70RD/atelier-rust-gestion-memoire.git
cd atelier-rust-gestion-memoire
docker build -t atelier-rust-memoire .
docker run --rm -it -v "$PWD":/atelier -w /atelier atelier-rust-memoire
```

### Avec Rust local

```bash
git clone https://github.com/R3D70RD/atelier-rust-gestion-memoire.git
cd atelier-rust-gestion-memoire
rustc --version   # 1.70 ou plus récent
```

Aucune dépendance externe n'est nécessaire : le projet est un *workspace*
Cargo avec deux paquets, `exercices` et `corrige`.

## Structure du dépôt

```text
.
├── exercices/src/bin/   # code de départ, avec des TODO et des erreurs volontaires
├── corrige/src/bin/     # solutions complètes
├── Dockerfile           # environnement prêt à l'emploi
├── Makefile             # raccourcis pour lancer les exercices
└── Cargo.toml           # workspace Cargo
```

## Exercices

| # | Exercice | Thème | Temps suggéré |
|---|----------|-------|---------------|
| 1 | [`ex01_stack_heap`](https://github.com/R3D70RD/atelier-rust-gestion-memoire/blob/main/exercices/src/bin/ex01_stack_heap.rs) | Stack, heap, `Box`, tailles | 15 min |
| 2 | [`ex02_move`](https://github.com/R3D70RD/atelier-rust-gestion-memoire/blob/main/exercices/src/bin/ex02_move.rs) | Move semantics, passage par valeur | 20 min |
| 3 | [`ex03_emprunt`](https://github.com/R3D70RD/atelier-rust-gestion-memoire/blob/main/exercices/src/bin/ex03_emprunt.rs) | Emprunt `&T` et `&mut T` | 20 min |
| 4 | [`ex04_conflit_emprunt`](https://github.com/R3D70RD/atelier-rust-gestion-memoire/blob/main/exercices/src/bin/ex04_conflit_emprunt.rs) | Conflit emprunt / mutation | 20 min |
| 5 | [`ex05_reference_invalide`](https://github.com/R3D70RD/atelier-rust-gestion-memoire/blob/main/exercices/src/bin/ex05_reference_invalide.rs) | Référence vers une variable locale | 20 min |
| 6 | [`ex06_lifetime_fonction`](https://github.com/R3D70RD/atelier-rust-gestion-memoire/blob/main/exercices/src/bin/ex06_lifetime_fonction.rs) | Lifetime sur une fonction | 25 min |
| 7 | [`ex07_lifetime_struct`](https://github.com/R3D70RD/atelier-rust-gestion-memoire/blob/main/exercices/src/bin/ex07_lifetime_struct.rs) | Lifetime sur une structure | 25 min |
| B | [`bonus_drop`](https://github.com/R3D70RD/atelier-rust-gestion-memoire/blob/main/exercices/src/bin/bonus_drop.rs) | Ordre de libération, RAII | 10 min |

Chaque fichier contient les consignes, des indices et des assertions qui
vérifient votre travail. Certains fichiers **ne compilent pas volontairement** :
c'est l'erreur du compilateur qu'il faut lire et corriger.

## Commandes

Avec `make` :

```bash
make list                        # liste les exercices
make ex01_stack_heap             # lance l'exercice 1
make corrige-ex01_stack_heap     # lance le corrigé de l'exercice 1
make check                       # compile tout le corrigé
make corrige                     # lance tous les corrigés
```

Sans `make` :

```bash
cargo run -p exercices --bin ex01_stack_heap
cargo run -p corrige  --bin ex01_stack_heap
```

## Corrigé

Le dossier `corrige/src/bin/` contient une solution par exercice. Essayez
d'abord par vous-même : les exercices sont conçus pour que l'erreur du
compilateur vous guide.

```bash
make corrige
```

## Règles du jeu

- Ne pas utiliser `.clone()` pour contourner un problème de propriété : c'est
  justement le sujet de l'atelier.
- Ne pas utiliser `unsafe`.
- Lire les messages du compilateur en entier : ils expliquent *pourquoi* le
  code est refusé.
- Si vous êtes bloqué plus de 15 minutes, relisez la section correspondante des
  [notes de cours](../cours/gestion_memoire/) et comparez avec le corrigé.

## Correspondance avec les notes de cours

| Notes | Exercices |
|-------|-----------|
| [Stack et Heap](../cours/gestion_memoire/stackheap/) | 1 |
| [Ownership et Move Semantics](../cours/gestion_memoire/ownership-et-move-semantics/) | 2, 3 |
| Emprunt et références | 3, 4 |
| [Lifetimes](../cours/gestion_memoire/lifetimes/) | 5, 6, 7 |
| `Drop` et RAII | Bonus |

## Sources

- [The Rust Programming Language — Ownership](https://doc.rust-lang.org/book/ch04-00-understanding-ownership.html)
- [Rust by Example — Scope and move](https://doc.rust-lang.org/rust-by-example/scope/move.html)
- [Rust by Example — Lifetimes](https://doc.rust-lang.org/rust-by-example/scope/lifetime.html)
- [Rustonomicon — Lifetimes](https://doc.rust-lang.org/nomicon/lifetimes.html)
