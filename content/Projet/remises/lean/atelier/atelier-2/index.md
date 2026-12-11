+++
title = "Atelier 2"
weight = 2
math = true
+++

{{% notice style="note" title="Énoncé Project Euler problème 3" %}}
Les facteurs premiers de $13195$ sont $5, 7, 13$ et $29$.

Quel est le plus grand facteur premier du nombre $600851475143$ ?

*Source : [Project Euler problème 3](https://projecteuler.net/problem=3)*

{{% expand title="Énoncé original (anglais)" %}}
The prime factors of $13195$ are $5, 7, 13$ and $29$.

What is the largest prime factor of the number $600851475143$?
{{% /expand %}}
{{% /notice %}}

## Le programme

Essayer tous les nombres jusqu'à 600851475143 serait beaucoup trop long. Utilisez la propriete si `d` divise `n` et que `d` est plus petit que la racine carrée de `n` (alors `n / d` est aussi un diviseur de `n`). Il reste a chercher les diviseurs jusqu'à la racine carrée de `n` (~775146) et d'ajouter pour chacun le diviseur `n / d`.

1. Gardez dans `List.range 775147` les `d` positifs (ex `n % d == 0`)
2. Ajoutez à cette liste les `n / d` (avec `List.map`)
3. Gardez les nombres premiers avec `Pe.isPrime` (FFI)
4. Prenez le plus grand avec `List.foldl max 0`

Vérifiez avec l'exemple de l'énoncé. Les facteurs premiers de 13195 sont 5, 7, 13 et 29, donc la réponse pour ce nombre est 29.

## La preuve

`EstLaReponse n` : « `n` est un facteur premier de 600851475143 et tout facteur premier `p` est plus petit ou égal à `n` ».

`reponse_correcte : EstLaReponse solve` affirme que votre programme respecte cet énoncé.

1. Exécuter le programme : `have h : solve = ... := by native_decide`  (votre réponse à la place de `...`). Le noyau ne peut pas exécuter `Pe.isPrime`, une fonction C dont il ne connaît que le type, donc `native_decide` compile et exécute le programme. On fait confiance au compilateur et au code C.
2. Vérifier le résultat : `rw [h]` et `unfold EstLaReponse`. Calculez les facteurs premiers avec `have facteurs : Nat.primeFactors 600851475143 = {...} := by simp [Nat.primeFactors]` (`#eval Nat.primeFactorsList 600851475143` donne les valeurs), puis `rw [facteurs]` et `decide`.

{{% expand title="Corrigé de l'atelier 2" %}}
`Solution.lean` :

```lean
module

public import Pe

/-!
https://projecteuler.net/problem=3
-/

@[expose] public section

namespace ProjectEuler.P0003

def solve : Nat :=
  let n := 600851475143
  let petits := (List.range 775147).filter (fun d => d > 0 && n % d == 0)
  let candidats := petits ++ petits.map (n / ·)
  (candidats.filter Pe.isPrime).foldl max 0

#eval solve

end ProjectEuler.P0003
```

`Proof.lean` :

```lean
module

public import Mathlib
public meta import ProjectEuler.P0003.Solution

public section

namespace ProjectEuler.P0003

def EstLaReponse (n : Nat) : Prop :=
  n ∈ Nat.primeFactors 600851475143 ∧ ∀ p ∈ Nat.primeFactors 600851475143, p ≤ n

theorem reponse_correcte : EstLaReponse solve := by
  have h : solve = 6857 := by native_decide
  rw [h]
  unfold EstLaReponse
  have facteurs : Nat.primeFactors 600851475143 = {71, 839, 1471, 6857} := by
    simp [Nat.primeFactors]
  rw [facteurs]
  decide

end ProjectEuler.P0003
```
{{% /expand %}}