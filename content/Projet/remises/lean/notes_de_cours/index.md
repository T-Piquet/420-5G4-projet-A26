+++
title = "Notes de cours"
weight = 2
+++

## Introduction

Lean est un langage de programmation et un assistant de preuve. Un programme Lean peut contenir un programme et la démonstration que ce programme est correct. Le langage est fonctionnel (comme Haskell).

### Pourquoi Lean

Des tests comme les tests unitaires vérifient qu'un programme se comporte bien sur des entrées ou des actions spécifiques. Une preuve formelle valide toutes les entrées possibles. Lean 4 existe pour exactement cela. De plus, on peut ecrire un programme avec Lean et on peu verifier ce meme programme en Lean. Alors, pas besoin de changer de langage.

### Utilités de Lean

Les usages se répartissent en 5 groupes.

- **Mathématiques** : [Mathlib](https://github.com/leanprover-community/mathlib4) formalise de l'algèbre, de l'analyse, de la topologie et de la théorie des nombres. Des mathématiciens s'en servent pour vérifier des preuves longues ou délicates.
- **Vérification de logiciel** : On écrit une fonction, puis on prouve qu'elle respecte une spécification. *AWS en est un exemple populaire qui utilise cette implementation. L'équipe de Cedar a construit un modèle de Cedar en Lean et ont prouvés des propriétés de sûreté. Le code est en Rust mais il est testé avec Lean.*
- **Programmation générale** : Lean compile vers du machine code et peut appeler du code C dans le projet.
- **Métaprogrammation** : Etendre Lean avec des mouvelles nouvelles commandes/tactiques (comme Mathlib).
- **Vérificateur pour l'IA** : Un modèle génère une preuve et Lean analyze si elle est valide.

### Lean parmi les autres outils

Lean n'est pas le seul outil qui vérifie des preuves/fonctions. Rocq (anciennement Coq), Agda et Idris 2 appartiennent à cette même famille. Lean se distingue par le fait que le programme, l'énoncé et la preuve sont tous dans le même langage et que l'utilisateur peut écrire ses propres tactiques.


## Syntaxe

### Premiers pas

#### Essayer Lean

Il y a trois façons d'écrire du Lean:

- [L'éditeur en ligne](https://live.lean-lang.org/)
- Visual Studio Code (ou un fork) avec [l'extension Lean 4](https://marketplace.visualstudio.com/items?itemName=leanprover.lean4).
- En ligne de commande le toolchain de Lean.

Pour ce projet, on utilisera l'extension Lean 4 avec un peu de commandes.

#### Lire l'éditeur

Un fichier Lean porte l'extension `.lean`. L'extension VSCode donne un nouveau panneau qui sert a visualizer les resultats et le statut du code en temps reel. Le panneau montre le resultat de la ligne ou se trouve le curseur. Ce panneau est la principale source d'information durant le developpement.

Il se pourra que le container n'installe pas l'extension Lean, alors installez l'extension Lean directement: https://marketplace.visualstudio.com/items?itemName=leanprover.lean4.

![Éditeur VSCode avec le fichier demo.lean à gauche et le panneau Lean InfoView à droite qui affiche le résultat 4 pour #eval 2 + 2](infoview.png)


{{% expand title="Si vous ne voyez pas l'Infoview" %}}
Cliquez sur l'icône `∀` de Lean dans la barre en haut à droite de l'éditeur, puis sur *Toggle InfoView*.

![Menu de l'extension Lean avec l'entrée Toggle InfoView](toggle-infoview.png?width=325px)
{{% /expand %}}

#### Premières commandes

2 commandes servent au deboggage et visualizer les donnees. `#eval` et `#check`. Ce sont essentiellement des questions posées à Lean. Pas vraiment des instructions d'un programme.

```lean
#eval 2 + 3            -- 5
#eval "Bon" ++ "jour"  -- "Bonjour"
#check 2 + 3           -- 2 + 3 : Nat
#check "Bonjour"       -- "Bonjour" : String
```

#### Variables et fonctions

```lean
def a : Nat := 4
#eval a
```

`def` introduit une définition et lui donne un nom. `:` introduit le type. Le `:=` relie le nom à sa valeur.

Le symbole `:` se lit « est de type », donc `2 + 3 : Nat` veut dire « 2 + 3 est de type `Nat` ». Notez que le type vient après le nom, et non avant comme en `int x`.

Contrairement à l'assignation dans d'autre langages, Lean est un langage immuable. Les variables ne peuvent pas etre modifiees.

`def` peut aussi définir. Les paramètres s'écrivent entre parenthèses.

```lean
def double (n : Nat) : Nat := n + n
#eval double 21   -- 42
```

Definit « double » qui recoit un premier parametre « n » qui « est de type Nat ». « double » « est de type Nat ». « double » execute « n + n ».

### Fonctionnelle

Comme les données en Lean sont immuables, on crée des nouvelles données en utilisant des fonctions.

#### Fonction anonyme

En haut, avec `double`, on a vu comment implementer une fonction. Il y a aussi des fonctions anonymes qui sont crees avec `fun`.

```lean
#eval [1, 2, 3].map (fun x => x * x) -- [1, 4, 9]
```

### Preuves

#### Une première preuve

`2 + 2 = 4` est un énoncé et il est vrai. Pour le prouver, on donne à Lean un témoin.

```lean
theorem deux_plus_deux : 2 + 2 = 4 := rfl
```

`rfl` (pour *reflexivity*) signifie « les deux côtés se calculent à la même valeur ».

Si l'énoncé est vrai ou faux, Lean le montre a gauche.

![alt text](image.png)

```lean
example : 2 + 2 = 5 := by rfl
```

Le mot `theorem` introduit un énoncé. Le mot `example` l'introduit anonymement.

#### Les propositions sont des types

Une *proposition* est un énoncé qui peut être vrai ou faux. Lean la traite comme un type. Prouver un énoncé, c'est de fabriquer une valeur du bon type.

##### Exemple

Une fonction qui inverse les deux éléments d'une paire. Les chevrons `⟨ , ⟩` construisent une paire, et `.1` et `.2` donnent son premier et son deuxième élément.

```lean
def swap (pair : Nat × String) : String × Nat :=
  ⟨pair.2, pair.1⟩
```

**« si `p` et `q` sont vrais, alors `q` et `p` sont vrais ».**

```lean
theorem t_swap (p q : Prop) (h : p ∧ q) : q ∧ p :=
  ⟨h.2, h.1⟩
```

*Le symbole `∧` se lit comme « et », et `Prop` est le type des propositions.*

- `(p q : Prop)` dit de quelles propositions on parle. `p` et `q` sont deux propositions.
- `(h : p ∧ q)` est l'hypothèse. `h` est une preuve de « `p` et `q` ». C'est `pair` dans `swap` (la valeur qu'on reçoit).

Le résultat, après le `:`, est ce qu'on doit fournir. Une preuve de `q ∧ p`.

**« pour toutes propositions `p` et `q`, si on me donne une preuve de `p ∧ q`, je retourne une preuve de `q ∧ p` ».**

## Tactics

Pour un énoncé simple, on peut écrire la preuve nous meme comme plus haut. Dès que la preuve grossit, c'est plus difficile. Le mode tactique avec `by` permet de construire la preuve par étapes.

```lean
theorem id_prop (p : Prop) : p → p := by
  intro h
  exact h
```

Après `by`, l'Infoview affiche l'état de la preuve. Les hypothèses sont en haut du symbole `⊢` et ce qu'il reste à prouver est en dessous. Une tactique modifie cet état jusqu'à ce qu'il n'y ait plus de but.

### Quelques tactiques

- `intro` : Introduit une hypothèse ou une variable
- `exact` : Fournit le terme qui ferme le but
- `rfl` : Ferme un but d'égalité quand les deux côtés se calculent à la même valeur
- `simp` : Applique un grand ensemble de règles de réécriture pour simplifier le but
- `omega` : Décide l'arithmétique simple sur les entiers
- `decide` : Evalue une proposition qu'on peut calculer
- `rw` : Remplace une expression par une autre
- `cases` : Sépare un cas selon les constructeurs d'un type
- `induction` : Preuve par induction

```lean
example (a b : Nat) : a + b = b + a := by omega -- decide que l'addition est commutative
```

### Écrire sa propre tactique

Une macro suffit pour une tactique simple. Celle-ci essaie `rfl`, puis `assumption`, puis `omega`.

```lean
macro "my_tactic" : tactic =>
  `(tactic| first | rfl | assumption | omega)

example (n : Nat) (h : n > 3) : n > 2 := by my_tactic
```

### Mathlib4

Mathlib4 est la bibliothèque mathématique de la communauté Lean. Elle contient des définitions, des théorèmes et surtout des tactiques.

```lean
import Mathlib

example (a b : Nat) : (a + b) ^ 2 = a ^ 2 + 2 * a * b + b ^ 2 := by
  ring
```

Les tactiques les plus utiles :

- `ring` : Prouve des égalités qui se vérifient par calcul algébrique
- `linarith` et `nlinarith` : Prouvent des inégalités à partir d'hypothèses
- `norm_num` : Evalue des expressions numériques
- `positivity` : Prouve qu'une expression est positive
- `aesop` : Cherche une preuve par recherche automatique

## FFI et C

Lean peut appeler du code C (Foreign Function Interface). 

Du côté Lean, on utilise `@[extern]` en donnant le nom du symbole C.

```lean
@[extern "est_pair"]
opaque estPair (n : UInt32) : Bool

def main : IO Unit := do
  IO.println (estPair 2) -- true
  IO.println (estPair 7) -- false
```

```c
#include <stdint.h>

uint8_t est_pair(uint32_t n) {
    return n % 2 == 0;
}
```

Les types comme `Nat`, `Array` ou `String`, ne se traduisent pas en types C. Un `Nat` peut être arbitrairement grand, donc Lean le représente par un pointeur `lean_object*` et la fonction C utilise alors les fonctions de `lean/lean.h`.

## Compilation en machine code

```bash
$ lean -c test.lean test.c
$ lean -c test.c test.lean
$ leanc test.c -o test
$ ./test
```

Lean profite des optimisations d'un compilateur C et se porte facilement sur plusieurs plateformes.

## Sources

- [Manuel de référence de Lean](https://lean-lang.org/doc/reference/latest/)
- [Dépôt Lean4](https://github.com/leanprover/lean4)
- [lean4-samples](https://github.com/leanprover-community/lean4-samples/blob/main/HelloWorld/README.md)
- [Tsoding Daily, « I tried Lean and instantly got PhD in Math »](https://www.youtube.com/watch?v=l9hUGoN6BLM)
- [Victor Taelin sur X](https://x.com/VictorTaelin)
- [Functional Programming in Lean](https://lean-lang.org/functional_programming_in_lean/) et [Theorem Proving in Lean 4](https://lean-lang.org/theorem_proving_in_lean4/) (livres officiels)
