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

- `Solution.lean` : Contient la fonction `solve` qui doit retourner la reponse.
- `Proof.lean` : Contient le théorème `solve_spec` qui énonce que `solve` vaut la réponse.

Pour chaque problème, suivez les mêmes étapes :

1. Lisez l'énoncé sur le site de Project Euler, puis écrivez `solve` dans `Solution.lean`.
2. Dans `Proof.lean`, écrivez les théorèmes demandés dans la section « La preuve » de l'atelier. Le dernier est toujours `solve_spec`, où vous remplacez le `sorry` de l'énoncé par votre réponse.
3. Vérifiez avec `lake build ProjectEuler.P0001.Proof` (en changeant le numéro) et regardez la sortie de `#print axioms solve_spec`.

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

Les preuves utilisent quelques symboles. Pas besoin de bagage en mathématiques : chacun se lit comme une phrase.

- `a ∧ b` : a **et** b. Pour le prouver, on prouve les deux parties.
- `a ∨ b` : a **ou** b. Pour le prouver, on prouve l'une des deux.
- `¬ a` : a est faux.
- `a → b` : **si** a, **alors** b. Pour le prouver, on suppose a, puis on prouve b.
- `∀ x, …` : **pour tout** x. Comme une boucle qui doit fonctionner pour chaque valeur.
- `∃ x, …` : **il existe** un x. Pour le prouver, on fournit la valeur, comme une fonction qui retourne un exemple.
- `a ∣ b` : a **divise** b (le reste de `b / a` est 0). Attention, c'est la barre verticale `∣`, pas `|`.
- `Nat.Prime p` : p est un nombre premier.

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
