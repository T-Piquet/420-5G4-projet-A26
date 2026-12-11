+++
title = "Atelier 4"
weight = 4
math = true
+++

{{% notice style="note" title="Énoncé Project Euler problème 808" %}}
$169$ et $961$ sont chacun le carré d'un nombre premier. $169$ est l'inverse de $961$.

On appelle *carré premier réversible* un nombre qui satisfait ces trois conditions :

1. Ce n'est pas un palindrome, et
2. c'est le carré d'un nombre premier, et
3. son inverse est aussi le carré d'un nombre premier.

$169$ et $961$ ne sont pas des palindromes, donc ce sont tous deux des carrés premiers réversibles.

Trouvez la somme des 50 premiers carrés premiers réversibles.

*Source : [Project Euler problème 808](https://projecteuler.net/problem=808)*

{{% expand title="Énoncé original (anglais)" %}}
Both $169$ and $961$ are the square of a prime. $169$ is the reverse of $961$.

We call a number a *reversible prime square* if:

1. It is not a palindrome, and

2. It is the square of a prime, and

3. Its reverse is also the square of a prime.

$169$ and $961$ are not palindromes, so both are reversible prime squares.

Find the sum of the first $50$ reversible prime squares.
{{% /expand %}}
{{% /notice %}}

## Le programme

1. Parcourez les nombres premiers (fournis par `Pe.listPrimes borne`) (c'est un `Array`, convertissez-le avec `.toList`). Le carré à tester est `p * p`.
2. Inverse avec `Pe.reverseNum (p * p)`
3. Tester si l'inverse est le carré d'un nombre premier. Calculez la racine avec `(Float.sqrt n.toFloat).toUInt64.toNat`. Vérifiez les valeurs `r - 1`, `r` et `r + 1` (l'une d'elles, `q`, doit satisfaire `q * q == n` et `Pe.isPrime q`). On fait -1, +0 et +1 car les `Float` peuvent avoir des erreurs d'arrondissement.
4. Gardez les 50 premiers (`List.take 50`) et additionnez les.

Il faut choisir une borne logique pour `Pe.listPrimes`. Si elle est trop petite, vous aurez moins de 50 carrés et la somme sera mauvaise. Pour vérifier, affichez `.length` de la liste avant de prendre les 50 premiers. Essayez d'abord une borne de 10 000 000, puis augmentez la jusqu'à que vous obtenez au moins 50 carrés. Les deux premiers sont 169 et 961.

## La preuve

- `inverse n` écrit `n` à l'envers
- `EstCarrePremierReversible` reprend mot pour mot la définition de l'énoncé Project Euler
- `EstLaReponse n` : « il existe un ensemble `S` de 50 carrés premiers réversibles. Tout carré réversible plus petit qu'un élément de `S` est aussi dans `S` et leur somme vaut `n` »

Prouvez:

1. `exemples` : 169 et 961 respectent la définition. Pour chaque `∃`, donnez la valeur (13 ou 31) et `norm_num [inverse, Nat.ofDigits]` fait les calculs.

Le théorème `exemples` n'est pas dans `Proof.lean`. Ajoutez-le avant `reponse_correcte` :

```lean
theorem exemples : EstCarrePremierReversible 169 ∧ EstCarrePremierReversible 961 := by
  sorry
```

`reponse_correcte` reste à `sorry`. La preuve complète demande de montrer qu'aucun carré premier réversible n'a été oublié sous la borne. C'est trop long et compliqué.

{{% expand title="Corrigé de l'atelier 4" %}}
`Solution.lean` :

```lean
module

public import Pe

/-!
https://projecteuler.net/problem=808
-/

@[expose] public section

namespace ProjectEuler.P0808

def racine (n : Nat) : Nat :=
  (Float.sqrt n.toFloat).toUInt64.toNat

def estCarreDePremier (n : Nat) : Bool :=
  let r := racine n
  [r - 1, r, r + 1].any fun q => q * q == n && Pe.isPrime q

def estCarreReversible (p : Nat) : Bool :=
  let c := p * p
  let inverse := Pe.reverseNum c
  inverse != c && estCarreDePremier inverse

def solve : Nat :=
  let carres := ((Pe.listPrimes 32000000).toList.filter estCarreReversible).map (fun p => p * p)
  (carres.take 50).foldl (· + ·) 0

#eval solve

end ProjectEuler.P0808
```

`Proof.lean` :

```lean
module

public import Mathlib
public meta import ProjectEuler.P0808.Solution

public section

namespace ProjectEuler.P0808

def inverse (n : Nat) : Nat :=
  Nat.ofDigits 10 (Nat.digits 10 n).reverse

/-- La définition de Project Euler d'un carré premier réversible -/
def EstCarrePremierReversible (n : Nat) : Prop :=
  inverse n ≠ n ∧ (∃ p, p.Prime ∧ n = p ^ 2) ∧ (∃ q, q.Prime ∧ inverse n = q ^ 2)

/-- L'énoncé de Project Euler -/
def EstLaReponse (n : Nat) : Prop :=
  ∃ S : Finset Nat, S.card = 50 ∧ (∀ x ∈ S, EstCarrePremierReversible x) ∧
    (∀ x ∈ S, ∀ y, EstCarrePremierReversible y → y < x → y ∈ S) ∧ S.sum id = n

/-- Les exemples de l'énoncé : 169 et 961. -/
theorem exemples : EstCarrePremierReversible 169 ∧ EstCarrePremierReversible 961 := by
  refine ⟨⟨?_, ⟨13, by norm_num, by norm_num⟩, ⟨31, by norm_num, ?_⟩⟩,
          ⟨?_, ⟨31, by norm_num, by norm_num⟩, ⟨13, by norm_num, ?_⟩⟩⟩ <;>
    norm_num [inverse, Nat.ofDigits]

theorem reponse_correcte : EstLaReponse solve := by
  sorry

end ProjectEuler.P0808
```
{{% /expand %}}
