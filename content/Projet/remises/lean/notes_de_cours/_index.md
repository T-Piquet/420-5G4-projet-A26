+++
title = "Notes de cours"
weight = 2
+++

## Introduction

Lean est un langage de programmation et un assistant de preuve. Un programme Lean peut contenir un programme et la preuve que ce programme est correct. Le langage est fonctionnel (comme Haskell).

### Pourquoi Lean

Des tests, comme les tests unitaires, vérifient qu'un programme se comporte bien sur des entrées ou des actions spécifiques. Une preuve valide toutes les entrées possibles. Lean 4 existe pour exactement cela. De plus, on peut ecrire un programme avec Lean et on peu verifier ce meme programme en Lean. Alors, pas besoin de changer de langage.

### Utilités de Lean

Les usages de Lean se répartissent en 5 groupes.

- **Mathématiques** : [Mathlib](https://github.com/leanprover-community/mathlib4) formalise de l'algèbre, de l'analyse, de la topologie et de la théorie des nombres. Des mathématiciens s'en servent pour vérifier des preuves.
- **Vérification de logiciel** : On écrit une fonction, puis on prouve qu'elle respecte une spécification.
- **Programmation générale** : Lean compile vers du machine code et peut appeler du code C dans le projet.
- **Métaprogrammation** : Etendre Lean avec des nouvelles commandes/tactiques (comme Mathlib).
- **Vérificateur pour l'IA** : Un modèle génère une preuve et Lean analyze si elle est valide.

### Lean parmi les autres outils

Lean n'est pas le seul outil qui vérifie des preuves/fonctions. Rocq (anciennement Coq), Agda et Idris 2 appartiennent à cette même famille. Lean se distingue par le fait que le programme, l'énoncé et la preuve sont tous dans le même langage et que l'utilisateur peut écrire ses propres tactiques.

## Contenu des notes

1. [Programmation fonctionnelle](programmation-fonctionnelle/) : Les bases du langage (`#eval`, `def`, fonctions, listes)
2. [Preuves et tactiques](preuves/) : Écrire des théorèmes et les prouver
3. [Lean et C](interop-c/) : Appeler du C depuis Lean et compiler en exécutable

