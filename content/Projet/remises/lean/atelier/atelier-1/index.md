+++
title = "Atelier 1"
weight = 1
math = true
+++

{{% notice style="note" title="Énoncé Project Euler problème 1" %}}
Si l'on énumère tous les nombres naturels inférieurs à $10$ qui sont des multiples de $3$ ou de $5$, on obtient $3, 5, 6$ et $9$. La somme de ces multiples est $23$.

Trouvez la somme de tous les multiples de $3$ ou de $5$ inférieurs à $1000$.

*Source : [Project Euler problème 1](https://projecteuler.net/problem=1)*

{{% expand title="Énoncé original (anglais)" %}}
If we list all the natural numbers below $10$ that are multiples of $3$ or $5$, we get $3, 5, 6$ and $9$. The sum of these multiples is $23$.

Find the sum of all the multiples of $3$ or $5$ below $1000$.
{{% /expand %}}
{{% /notice %}}

## Le programme

3 fonctions qui vous seront utiles :

- `List.range n` donne une liste `[0, 1, ..., n - 1]`
- `List.filter` garde les éléments qui passent un cas specifique (ex: `fun n => n % 3 == 0`)
- `List.sum` additionne tous les éléments d'une liste

En premier, definissez `sommeMultiples (n : Nat) : Nat`. Ensuite completez `solve` `def solve : Nat := sommeMultiples 1000`.

Avec `#eval sommeMultiples 10` vous pouvez vérifier l'exemple de l'énoncé (23).

## La preuve

`EstLaReponse n` est l'énoncé du problème (« la somme des `i` de 0 à 999 tels que 3 divise `i` ou 5 divise `i` vaut `n` »). Le `∑` se lit comme une boucle qui additionne.

`reponse_correcte : EstLaReponse solve` affirme que votre programme respecte cet énoncé. Si `solve` a un bug, la preuve échoue.

1. `unfold EstLaReponse` remplace le nom par sa définition
2. `decide +kernel` : le noyau de Lean exécute le programme, puis vérifie qu'ils donnent le même résultat (pas vraiment une preuve)

{{% expand title="Corrigé de l'atelier 1" %}}
`Solution.lean` :

```lean
module

/-!
https://projecteuler.net/problem=1
-/

@[expose] public section

namespace ProjectEuler.P0001

def sommeMultiples (n : Nat) : Nat :=
  ((List.range n).filter (fun i => i % 3 == 0 || i % 5 == 0)).sum

#eval sommeMultiples 10 -- 23

def solve : Nat :=
  sommeMultiples 1000

#eval solve

end ProjectEuler.P0001
```

`Proof.lean` :

```lean
module

public import Mathlib
public meta import ProjectEuler.P0001.Solution

public section

namespace ProjectEuler.P0001

/-- L'énoncé de Project Euler -/
def EstLaReponse (n : Nat) : Prop :=
  ∑ i ∈ Finset.range 1000 with (3 ∣ i ∨ 5 ∣ i), i = n

theorem reponse_correcte : EstLaReponse solve := by
  unfold EstLaReponse
  decide +kernel

end ProjectEuler.P0001
```
{{% /expand %}}