+++
title = "Atelier"
weight = 3
math = true
+++


## Objectifs

Dans cet atelier, vous résolvez 4 problèmes de [Project Euler](https://projecteuler.net) avec Lean 4. Pour chacun, vous ecrivez le programme qui calcule la réponse et une preuve que ce programme retourne cette réponse correctement.

## Installation

### Ce qu'il vous faut

- [Docker](https://docs.docker.com/get-docker/) installé et démarré.
- [Visual Studio Code](https://code.visualstudio.com/) avec l'extension *Dev Containers*.
- Git.

Sans Docker, il est possible d'installer Lean avec `elan` (voir [Installer Lean avec elan](../notes_de_cours/programmation-fonctionnelle/#installer-lean-avec-elan)), mais les instructions ci-dessous supposent le conteneur.

### Récupérer le projet

```sh
git clone https://github.com/Vikmanou/Lean-420-5G4-projet-A26.git
cd Lean-420-5G4-projet-A26
code .
```

### Ouvrir le projet dans un conteneur

{{% expand title="Faire l'atelier sans conteneur" %}}
Il est possible d'installer Lean avec `elan`.

Vous pouvez simplement installer l'extension Lean a partir de VSCode (cree par Microsoft). Mais notez que le reseau du college bloque cette installation. Je recommende fortement cette approche si vous n'etes pas sur le reseau du college, car l'installation du container peut prendre pres de 30 minutes.
{{% /expand %}}

Dans VS Code, lancez le dev container. Ce dev container inclu Lean, Mathlib et les fonctions C du projet.

### Vérifier que tout fonctionne

Ouvrez `ProjectEuler/P0001/Solution.lean`. Apres quelques secondes, l'Infoview devrait s'afficher et doit affiche `0` à la ligne `#eval solve`.

S'assurer que `lake build` fonctionne dans le terminal.

## Comment fonctionne un atelier

Chaque problème a son dossier dans `ProjectEuler/` avec deux fichiers.

- `Solution.lean` : Contient la fonction `solve` qui calcule la réponse
- `Proof.lean` : contient `EstLaReponse`, l'énoncé de Project Euler écrit en Lean, et le théorème `reponse_correcte : EstLaReponse solve`, qui affirme que votre programme le respecte.

Pour chaque problème, suivez les mêmes étapes :

1. Lisez l'énoncé, puis écrivez `solve` dans `Solution.lean`
2. Dans `Proof.lean`, remplacez `sorry` de `reponse_correcte` par des tactiques
3. Vérifiez avec `lake build ProjectEuler.P0001.Proof` (en changeant le numéro)

La preuve vérifie que le résultat de votre programme respecte l'énoncé du problème. Si `solve` a un bug la preuve échoue.

Laissez les lignes `module`, `public section` et `@[expose]` telles quelles.

### Les fonctions C du projet

Le fichier `Pe.lean` expose des fonctions C (voir [Lean et C](../notes_de_cours/interop-c/)). Pour les utiliser, ajoutez `public import Pe` en haut de `Solution.lean` sous la ligne `module`.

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

Pour les tactiques, voir [Preuves et tactiques](../notes_de_cours/preuves/#tactiques). Les plus utilisées ici sont `decide`, `native_decide`, `norm_num` et `simp`.

## Les ateliers

Les ateliers vont du plus facile au plus difficile.

- [Atelier 1](atelier-1/)
- [Atelier 2](atelier-2/)
- [Atelier 3](atelier-3/)
- [Atelier 4](atelier-4/)

Dans chaque atelier, `EstLaReponse` est l'énoncé de Project Euler écrit en Lean et `reponse_correcte : EstLaReponse solve` prouve que votre programme le respecte. Si `solve` a un bug, la preuve échoue.