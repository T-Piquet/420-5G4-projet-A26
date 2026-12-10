+++
title = "Preuves et tactiques"
weight = 2
+++

## Preuves

### Une première preuve

`2 + 2 = 4` est un énoncé et il est vrai. Pour le prouver, on donne à Lean un témoin.

```lean
theorem deux_plus_deux : 2 + 2 = 4 := rfl
```

`rfl` (pour *reflexivity*) signifie « les deux côtés se calculent à la même valeur ».

Si l'énoncé est faux, Lean souligne la preuve en rouge et met un X à gauche.

![Dans l'éditeur, deux_plus_deux : 2 + 2 = 4 est accepté, alors que deux_plus_trois : 2 + 3 = 4 est souligné en rouge](image.png)

Le mot `theorem` introduit un énoncé avec un nom. Le mot `example` l'introduit anonymement.

```lean
example : 2 + 2 = 4 := rfl
```

### `Bool` et `Prop`

Lean a deux façons de dire « vrai ou faux ».

- `Bool` (`true` ou `false`) est une valeur qu'on calcule. Les programmes utilisent `==`, `&&` et `||`.
- `Prop` est un énoncé qu'on prouve. Les énoncés utilisent `=`, `∧` et `∨`.

Dans les ateliers, `solve` calcule avec des `Bool` et `EstLaReponse` est un `Prop`. Les symboles des énoncés sont expliqués dans [Lire un énoncé Lean](../../atelier/#lire-un-énoncé-lean).

### Les propositions sont des types

Une *proposition* est un énoncé qui peut être vrai ou faux. Lean la traite comme un type. Prouver un énoncé c'est de fabriquer une valeur du bon type.

#### Exemple

Une fonction qui inverse les deux éléments d'une paire. Les chevrons `⟨ , ⟩` construisent une paire et `.1` et `.2` donnent son premier et son deuxième élément.

```lean
def swap (pair : Nat × String) : String × Nat :=
  ⟨pair.2, pair.1⟩
```

**« si `p` et `q` sont vrais, alors `q` et `p` sont vrais ».**

```lean
theorem t_swap (p q : Prop) (h : p ∧ q) : q ∧ p :=
  ⟨h.2, h.1⟩
```

*Le symbole `∧` se lit comme « et » et `Prop` est le type des propositions.*

- `(p q : Prop)` dit de quelles propositions on parle. `p` et `q` sont deux propositions.
- `(h : p ∧ q)` est l'hypothèse. `h` est une preuve de « `p` et `q` ». C'est `pair` dans `swap` (la valeur qu'on reçoit).

Le résultat, après le `:`, est ce qu'on doit fournir. Une preuve de `q ∧ p`.

**« pour toutes propositions `p` et `q`, si on me donne une preuve de `p ∧ q`, je retourne une preuve de `q ∧ p` ».**

Les chevrons servent aussi pour `∃`. Pour prouver « il existe un `x` tel que ... », on donne la valeur de `x` et la preuve pour cette valeur.

```lean
example : ∃ x : Nat, x * x = 9 := ⟨3, rfl⟩
```

## Tactiques

Pour un énoncé simple, on peut écrire la preuve nous meme comme plus haut. Dès que la preuve grossit, c'est plus difficile. Le mode tactique avec `by` permet de construire la preuve par étapes.

```lean
theorem id_prop (p : Prop) : p → p := by
  intro h
  exact h
```

Après `by`, l'Infoview affiche l'état de la preuve. Les hypothèses sont en haut du symbole `⊢` et ce qu'il reste à prouver (le *but*) est en dessous. Une tactique modifie cet état jusqu'à ce qu'il n'y ait plus de but.

`sorry` remplace une preuve (ou implementation) qu'on n'a pas encore écrite (comme `pass` dans Python).

### Tactiques de base

- `intro` : Introduit une hypothèse ou une variable (pour `→` et `∀`)
- `exact` : Fournit le terme qui ferme le but
- `rfl` : Ferme un but d'égalité quand les deux côtés se calculent à la même valeur
- `unfold` : Remplace un nom par sa définition
- `have` : Prouve un résultat intermédiaire et lui donne un nom
- `rw [h]` : Si `h : a = b`, remplace `a` par `b` dans le but
- `simp` : Simplifie le but avec un grand ensemble de règles. `simp [f]` ajoute la définition de `f` aux règles
- `constructor` : Sépare un but `a ∧ b` en deux buts (`a` et `b`)
- `refine ⟨?_, ?_⟩` : Comme les chevrons, mais chaque `?_` devient un but à prouver plus tard

```lean
example (n : Nat) (h : n = 2) : n + n = 4 := by
  rw [h]
```

### Plusieurs buts

Pour prouver « A **et** B », il faut prouver A, puis ensuite prouver B. `constructor` fait cela en remplacant le but `A ∧ B` par deux buts séparés (`A` et `B`). L'Infoview les affiche l'un sous l'autre.

```lean
example : 1 + 1 = 2 ∧ 2 + 2 = 4 := by
  constructor
  -- 2 buts : « 1 + 1 = 2 » et « 2 + 2 = 4 »
  · rfl -- prouve le premier : 1 + 1 = 2
  · rfl -- prouve le deuxième : 2 + 2 = 4
```

![alt text](image-1.png)

![alt text](image-2.png)

Chaque `·` commence la preuve d'un seul but dans l'ordre. C'est comme une liste à puces avec une puce par but.

Quand tous les buts se prouvent avec la même tactique, on peut éviter de la répéter avec `<;>`. `constructor <;> rfl` veut dire « fais `constructor`, puis fais `rfl` sur **chacun** des buts créés ».

```lean
example : 1 + 1 = 2 ∧ 2 + 2 = 4 := by
  constructor <;> rfl
```

### Prouver en calculant

Quand l'énoncé est une valeur précises, Lean peut le vérifier en calculant.

- `decide` : Calcule si l'énoncé est vrai (lent, donc pour des petites valeurs seulement)
- `decide +kernel` : Le noyau de Lean fait le calcul
- `native_decide` : Compile le programme et l'exécute. Très rapide, mais on fait confiance au compilateur et au code C

Le noyau de Lean ne sait pas exécuter une fonction C (`@[extern]`). Dès que `solve` utilise une fonction du FFI il faut utiliser `native_decide`.

```lean
example : 10 % 3 = 1 := by decide
```

### Mathlib4

Mathlib4 est la bibliothèque mathématique de la communauté Lean. Elle contient des définitions, des théorèmes et des tactiques.

```lean
import Mathlib

example : Nat.Prime 13 := by norm_num
```

Les tactiques de Mathlib utilisées dans les ateliers :

- `norm_num` : Évalue des expressions numériques et vérifie si un nombre est premier
- `interval_cases i` : Si `i` est borné (ex: `i < 4`), crée un but pour chaque valeur possible (`i = 0`, `i = 1`, ...)