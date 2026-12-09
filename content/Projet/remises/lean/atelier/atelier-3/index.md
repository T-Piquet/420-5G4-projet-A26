+++
title = "Atelier 3"
weight = 3
math = true
+++

{{% notice style="note" title="Énoncé Project Euler problème 47" %}}
Les deux premiers nombres consécutifs à avoir deux facteurs premiers distincts sont :

$$\begin{align}
14 &= 2 \times 7\\
15 &= 3 \times 5.
\end{align}$$

Les trois premiers nombres consécutifs à avoir trois facteurs premiers distincts sont :

$$\begin{align}
644 &= 2^2 \times 7 \times 23\\
645 &= 3 \times 5 \times 43\\
646 &= 2 \times 17 \times 19.
\end{align}$$

Trouvez les quatre premiers entiers consécutifs qui ont chacun quatre facteurs premiers distincts. Quel est le premier de ces nombres ?

*Source : [Project Euler problème 47](https://projecteuler.net/problem=47)*

{{% expand title="Énoncé original (anglais)" %}}
The first two consecutive numbers to have two distinct prime factors are:

$$\begin{align}
14 &= 2 \times 7\\
15 &= 3 \times 5.
\end{align}$$

The first three consecutive numbers to have three distinct prime factors are:

$$\begin{align}
644 &= 2^2 \times 7 \times 23\\
645 &= 3 \times 5 \times 43\\
646 &= 2 \times 17 \times 19.
\end{align}$$

Find the first four consecutive integers to have four distinct prime factors each. What is the first of these numbers?
{{% /expand %}}
{{% /notice %}}

## Le programme

Décomposer chaque nombre en facteurs premiers un par un serait lent. Le FFI fournit un fonction qui le fait.

1. Calculez une fois `let spf := Pe.getSmallestPrimeFactorsSieve limite` (`limite := 200000`).
2. Pour un nombre `n`, `Pe.distinctPrimeFactors spf n` donne un `Array` de ses facteurs premiers distincts. Sa taille s'obtient avec `.size`.
3. Écrivez une fonction `quatre (n : Nat) : Bool` qui vérifie que cette taille vaut 4.
4. Avec `List.find?`, cherchez le premier `n >= 2` pour lequel `quatre n`, `quatre (n + 1)`, `quatre (n + 2)` et `quatre (n + 3)` sont vrais.

L'énoncé donne des exemples faciles. Les deux premiers entiers consécutifs avec deux facteurs premiers distincts sont 14 (2 x 7) et 15 (3 x 5). Pour le tester, remplacez les 4 par des 2 et les 4 appels par 2. Le résultat doit être 14.

## La preuve

`QuatreDeSuite n` : « `n`, `n + 1`, `n + 2` et `n + 3` ont chacun quatre facteurs premiers distincts ». `n.primeFactors.card` compte les facteurs premiers distincts de `n`.

`EstLaReponse n` a deux parties : `QuatreDeSuite n` **et** aucun nombre `m` plus petit ne vérifie `QuatreDeSuite m`.

1. Exécutez le programme comme à l'[atelier 2](../atelier-2/) : `have h : solve = ... := by native_decide`, puis `rw [h]`.
2. `unfold EstLaReponse QuatreDeSuite`, puis `constructor` pour separer les deux parties
3. Partie 1 : `intro i hi`, puis `interval_cases i <;> simp [Nat.primeFactors]` (vérifie les 4 nombres)
4. Partie 2 :`native_decide` pour compiler

{{% expand title="Corrigé de l'atelier 3" %}}
`Solution.lean` :

```lean
module

public import Pe

/-!
https://projecteuler.net/problem=47
-/

@[expose] public section

namespace ProjectEuler.P0047

def solve : Nat :=
  let limite := 200000
  let spf := Pe.getSmallestPrimeFactorsSieve limite
  let quatre (n : Nat) : Bool := (Pe.distinctPrimeFactors spf n).size == 4
  ((List.range limite).find? fun n =>
    n ≥ 2 && quatre n && quatre (n + 1) && quatre (n + 2) && quatre (n + 3)).getD 0

#eval solve

end ProjectEuler.P0047
```

`Proof.lean` :

```lean
module

public import Mathlib
public meta import ProjectEuler.P0047.Solution

public section

namespace ProjectEuler.P0047

def QuatreDeSuite (n : Nat) : Prop :=
  ∀ i < 4, (n + i).primeFactors.card = 4

/-- L'énoncé de Project Euler -/
def EstLaReponse (n : Nat) : Prop :=
  QuatreDeSuite n ∧ ∀ m < n, ¬ QuatreDeSuite m

theorem reponse_correcte : EstLaReponse solve := by
  have h : solve = 134043 := by native_decide
  rw [h]
  unfold EstLaReponse QuatreDeSuite
  constructor
  · intro i hi
    interval_cases i <;> simp [Nat.primeFactors]
  · native_decide

end ProjectEuler.P0047
```
{{% /expand %}}