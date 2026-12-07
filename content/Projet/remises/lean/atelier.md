+++
title = "Atelier"
weight = 3
math = true
+++

## Objectifs

Dans cet atelier, vous résolvez 6 problèmes de [Project Euler](https://projecteuler.net) avec Lean 4. Pour chacun, vous faites deux choses : Ecrire le programme qui calcule la réponse et prouver que ce programme retourne cette réponse correctement.

## Installation

### Ce qu'il vous faut

- [Docker](https://docs.docker.com/get-docker/) installé et démarré.
- [Visual Studio Code](https://code.visualstudio.com/) avec l'extension *Dev Containers*.
- Git.

Sans Docker, il est possible d'installer Lean avec `elan` (voir les notes de cours), mais les instructions ci-dessous supposent le conteneur.

### Récupérer le projet

```sh
git clone https://github.com/Vikmanou/Lean-420-5G4-projet-A26.git
cd Lean-420-5G4-projet-A26
code .
```

### Ouvrir le projet dans un conteneur

{{% expand title="Faire l'atelier sans conteneur" %}}
Il est possible d'installer Lean avec `elan`.

Vous pouvez simplement installer l'extension Lean a partir de VSCode (cree par Microsoft). Mais notez bien que le reseau du college bloque cette installation. Je recommende fortement cette approche si vous n'etes pas sur le reseau du college, car l'installation du container peut prendre pres de 30 minutes.
{{% /expand %}}

Dans VS Code, lancez le dev container. Ce dev container inclu Lean, Mathlib et les fonctions C du projet.

### Vérifier que tout fonctionne

Ouvrez `ProjectEuler/P0001/Solution.lean`. Apres quelques secondes, l'Infoview devrait s'afficher et doit affiche `0` à la ligne `#eval solve`.

S'assurer que `lake build` fonctionne dans le terminal.

## Comment fonctionne un atelier

Chaque problème a son dossier dans `ProjectEuler/` avec deux fichiers.

- `Solution.lean` : contient la fonction `solve`, qui calcule la réponse.
- `Proof.lean` : contient l'énoncé de Project Euler écrit en Lean. Vous y prouvez que votre réponse le respecte.

Pour chaque problème, suivez les mêmes étapes :

1. Lisez l'énoncé sur le site de Project Euler, puis écrivez `solve` dans `Solution.lean`.
2. Dans `Proof.lean`, remplacez chaque `sorry` des énoncés par votre réponse, puis remplacez chaque preuve `sorry` par des tactiques.
3. Vérifiez avec `lake build ProjectEuler.P0001.Proof` (en changeant le numéro).

La preuve ne parle pas de votre programme : elle vérifie que la réponse respecte l'énoncé du problème. Si la réponse est fausse, la preuve échoue.

Laissez les lignes `module`, `public section` et `@[expose]` telles quelles.

### Les fonctions C du projet

Le fichier `Pe.lean` expose des fonctions C écrites à l'avance (section FFI des notes de cours). Pour les utiliser, ajoutez `public import Pe` en haut de `Solution.lean`, sous la ligne `module`.

- `Pe.isPrime n` retourne `true` si `n` est un nombre premier
- `Pe.reverseNum n` retourne `n` avec ses chiffres inversés (`169` devient `961`)
- `Pe.listPrimes n` retourne un `Array` des nombres premiers plus petits que `n`
- `Pe.getSmallestPrimeFactorsSieve n` retourne un `Array` où la case `k` contient le plus petit facteur premier de `k`, pour `k` jusqu'à `n`
- `Pe.distinctPrimeFactors spf n` retourne les facteurs premiers distincts de `n`, à partir du tableau `spf` de la fonction précédente

**Vous pouvez ajouter des fonctions au FFI si vous etes bloques.**

### Lire un énoncé Lean

Les preuves utilisent quelques symboles nouvelles. Rien de complique.

- `a ∧ b` : a **et** b
- `a ∨ b` : a **ou** b
- `¬ a` : a est faux
- `a → b` : **si** a, **alors** b
- `∀ x, ...` : **pour tout** x. Comme une boucle qui doit fonctionner pour chaque valeur.
- `∃ x, ...` : **il existe** un x. Pour le prouver, on fournit la valeur, comme une fonction qui retourne un exemple.
- `a ∣ b` : a **divise** b (le reste de `b / a` est 0). (C'est  `∣`, pas `|`)
- `Nat.Prime p` : p est un nombre premier

Pour les tactiques, voir la section Tactics des notes de cours. Les plus utilisées ici sont `decide`, `native_decide`, `norm_num` et `simp`.

## Atelier 1

{{% notice style="note" title="Énoncé Project Euler problème 1" %}}
Si l'on énumère tous les nombres naturels inférieurs à $10$ qui sont des multiples de $3$ ou de $5$, on obtient $3, 5, 6$ et $9$. La somme de ces multiples est $23$.

Trouvez la somme de tous les multiples de $3$ ou de $5$ inférieurs à $1000$.

*Source : [Project Euler problème 1](https://projecteuler.net/problem=1)*

{{% expand title="Énoncé original (anglais)" %}}
If we list all the natural numbers below $10$ that are multiples of $3$ or $5$, we get $3, 5, 6$ and $9$. The sum of these multiples is $23$.

Find the sum of all the multiples of $3$ or $5$ below $1000$.
{{% /expand %}}
{{% /notice %}}

### Le programme

Voici 3 fonctions qui vous seront utiles :

- `List.range n` donne la liste `[0, 1, ..., n - 1]`
- `List.filter` garde les éléments qui passent un cas specifique. Par exemple `fun n => n % 3 == 0`.
- `List.sum` additionne tous les éléments d'une liste

Écrivez d'abord `sommeMultiples (n : Nat) : Nat`, puis `def solve : Nat := sommeMultiples 1000`. Avec `#eval sommeMultiples 10`. Vous pouvez vérifier l'exemple de l'énoncé (23).

### La preuve

`Proof.lean` contient l'énoncé du problème écrit en Lean :

```lean
theorem reponse_correcte :
    ∑ i ∈ Finset.range 1000 with (3 ∣ i ∨ 5 ∣ i), i = sorry
```

Le `∑` se lit comme une boucle. Pour chaque `i` de 0 à 999, si 3 divise `i` ou 5 divise `i`, on ajoute `i`. Il décrit le problème.

1. Remplacez le `sorry` par votre réponse du #eval
2. Prouvez-le avec `decide +kernel` (le noyau de Lean calcule la somme et vérifie qu'elle vaut votre réponse)
3. `#print axioms reponse_correcte`

{{% expand title="Corrigé de l'atelier 1" %}}
`Solution.lean` :

```lean
module

/-!
https://projecteuler.net/problem=1
-/

@[expose] public section

namespace ProjectEuler.P0001

/-- Somme des multiples de 3 ou de 5 plus petits que `n`. -/
def sommeMultiples (n : Nat) : Nat :=
  ((List.range n).filter (fun i => i % 3 == 0 || i % 5 == 0)).sum

#eval sommeMultiples 10   -- 23, comme dans l'énoncé

def solve : Nat :=
  sommeMultiples 1000

#eval solve

end ProjectEuler.P0001
```

`Proof.lean` :

```lean
module

public import Mathlib

public section

namespace ProjectEuler.P0001

theorem reponse_correcte :
    ∑ i ∈ Finset.range 1000 with (3 ∣ i ∨ 5 ∣ i), i = 233168 := by
  decide +kernel

end ProjectEuler.P0001
```
{{% /expand %}}

## Atelier 2

{{% notice style="note" title="Énoncé Project Euler problème 3" %}}
Les facteurs premiers de $13195$ sont $5, 7, 13$ et $29$.

Quel est le plus grand facteur premier du nombre $600851475143$ ?

*Source : [Project Euler problème 3](https://projecteuler.net/problem=3)*

{{% expand title="Énoncé original (anglais)" %}}
The prime factors of $13195$ are $5, 7, 13$ and $29$.

What is the largest prime factor of the number $600851475143$?
{{% /expand %}}
{{% /notice %}}

### Le programme

Essayer tous les nombres jusqu'à 600851475143 serait beaucoup trop long. Utilisez la propriete si `d` divise `n` et que `d` est plus petit que la racine carrée de `n`, alors `n / d` est aussi un diviseur de `n`. Il reste seulement de chercher les diviseurs jusqu'à la racine carrée de `n` (~775146) et d'ajouter pour chacun le diviseur `n / d`.

1. Gardez dans `List.range 775147` les `d` positifs (ex `n % d == 0`)
2. Ajoutez à cette liste les `n / d` (avec `List.map`)
3. Gardez les nombres premiers avec `Pe.isPrime` (FFI)
4. Prenez le plus grand avec `List.foldl max 0`

Vérifiez avec l'exemple de l'énoncé. Les facteurs premiers de 13195 sont 5, 7, 13 et 29, donc la réponse pour ce nombre est 29.

### La preuve

1. `facteurs` : Remplacez le `sorry` par les facteurs premiers de `#eval Nat.primeFactorsList 600851475143` (sous la forme `{71, ...}`). Prouvez avec `simp [Nat.primeFactors]`.
2. `reponse_correcte` dit que votre réponse est un facteur premier et que tout facteur premier `p` est plus petit ou égal. Remplacez les deux `sorry` par votre réponse, puis prouvez avec `rw [facteurs]` (remplace l'ensemble par sa valeur) suivi de `decide`.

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

public section

namespace ProjectEuler.P0003

/-- Les facteurs premiers de 600851475143. -/
theorem facteurs : Nat.primeFactors 600851475143 = {71, 839, 1471, 6857} := by
  simp [Nat.primeFactors]

theorem reponse_correcte :
    6857 ∈ Nat.primeFactors 600851475143 ∧
    ∀ p ∈ Nat.primeFactors 600851475143, p ≤ 6857 := by
  rw [facteurs]
  decide

end ProjectEuler.P0003
```
{{% /expand %}}

## Atelier 3

{{% notice style="note" title="Énoncé Project Euler problème 46" %}}
Christian Goldbach a proposé que tout nombre impair composé peut s'écrire comme la somme d'un nombre premier et du double d'un carré.

$$\begin{align}
9 = 7 + 2 \times 1^2\\
15 = 7 + 2 \times 2^2\\
21 = 3 + 2 \times 3^2\\
25 = 7 + 2 \times 3^2\\
27 = 19 + 2 \times 2^2\\
33 = 31 + 2 \times 1^2
\end{align}$$

Il s'avère que la conjecture était fausse.

Quel est le plus petit nombre impair composé qui ne peut pas s'écrire comme la somme d'un nombre premier et du double d'un carré ?

*Source : [Project Euler problème 46](https://projecteuler.net/problem=46)*

{{% expand title="Énoncé original (anglais)" %}}
It was proposed by Christian Goldbach that every odd composite number can be written as the sum of a prime and twice a square.

$$\begin{align}
9 = 7 + 2 \times 1^2\\
15 = 7 + 2 \times 2^2\\
21 = 3 + 2 \times 3^2\\
25 = 7 + 2 \times 3^2\\
27 = 19 + 2 \times 2^2\\
33 = 31 + 2 \times 1^2
\end{align}$$

It turns out that the conjecture was false.

What is the smallest odd composite that cannot be written as the sum of a prime and twice a square?
{{% /expand %}}
{{% /notice %}}

### Le programme

Un nombre composé est un nombre qui n'est pas premier (et qui est plus grand que 1).

Decoupez le travail en deux fonctions.

1. Une fonction `estSommePremierEtDoubleCarre (n : Nat) : Bool` qui répond à la question « existe-t-il un `k` tel que `2 * k * k < n` et que `n - 2 * k * k` soit premier ? ». `List.any` teste si au moins un élément d'une liste passe un cas. Parcourez `List.range n` pour les valeurs de `k`.
2. La fonction `solve`, qui cherche le premier `n` impair non premier et pour lequel la fonction précédente répond `false`. `List.find?` retourne le premier élément qui passe un cas. Terminez avec `.getD 0` pour obtenir un `Nat`.

Vérifiez votre fonction sur les exemples de l'énoncé.
