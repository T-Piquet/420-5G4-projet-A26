+++
title = "Programmation fonctionnelle"
weight = 1
+++

## Premiers pas

### Essayer Lean

Il y a trois façons d'écrire du Lean:

- [L'éditeur en ligne](https://live.lean-lang.org/)
- Visual Studio Code avec [l'extension Lean 4](https://marketplace.visualstudio.com/items?itemName=leanprover.lean4).
- En ligne de commande avec le toolchain de Lean.

Pour ce projet, on utilisera l'extension Lean 4 avec un peu de commandes.

<a id="installer-lean-avec-elan"></a>

{{% expand title="Installer Lean avec elan" %}}
`elan` installe et gère les versions de Lean (comme `rustup` pour Rust ou nvm pour node).

Sur Linux et macOS :

```bash
curl https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh -sSf | sh
```

Sur Windows (PowerShell) :

```powershell
curl -O --location https://raw.githubusercontent.com/leanprover/elan/master/elan-init.ps1
powershell -ExecutionPolicy Bypass -f elan-init.ps1
del elan-init.ps1
```

La version de Lean d'un projet est fixée dans son fichier `lean-toolchain`. `elan` télécharge automatiquement la bonne version.
{{% /expand %}}

### Lire l'éditeur

Un fichier Lean porte l'extension `.lean`. L'extension VSCode donne un nouveau panneau qui sert a visualizer les resultats et le statut du code en temps reel. Le panneau montre le resultat de la ligne ou se trouve le curseur. Ce panneau est la principale source d'information durant le developpement.

Il se pourra que le container n'installe pas l'extension Lean, alors installez l'extension Lean directement: https://marketplace.visualstudio.com/items?itemName=leanprover.lean4.

![Éditeur VSCode avec le fichier demo.lean à gauche et le panneau Lean InfoView à droite qui affiche le résultat 4 pour #eval 2 + 2](infoview.png)

{{% expand title="Si vous ne voyez pas l'Infoview" %}}
Cliquez sur l'icône `∀` dans la barre en haut à droite de l'éditeur, puis sur *Toggle InfoView*.

![Menu de l'extension Lean avec l'entrée Toggle InfoView](toggle-infoview.png?width=325px)
{{% /expand %}}

### Premières commandes

2 commandes servent au deboggage et visualizer les donnees. `#eval` et `#check`. Ce sont essentiellement des questions posées à Lean. Pas vraiment des instructions d'un programme.

```lean
#eval 2 + 3 -- 5
#eval "Bon" ++ "jour" -- "Bonjour"
#check 2 + 3 -- 2 + 3 : Nat
#check "Bonjour" -- "Bonjour" : String
```

## Variables et fonctions

```lean
def a : Nat := 4
#eval a
```

`def` introduit une définition et lui donne un nom. `:` introduit le type. Le `:=` relie le nom à sa valeur.

Le symbole `:` se lit « est de type », donc `2 + 3 : Nat` veut dire « 2 + 3 est de type `Nat` ». Notez que le type vient après le nom et non avant (comme en `int x`).

Contrairement à l'assignation dans d'autre langages, Lean est un langage immuable (comme Rust). Les variables ne peuvent pas etre modifiees (sauf si declaree avec `mut`, mais on ne le vera pas).

`def` peut aussi définir des fonctions. Les paramètres s'écrivent entre parenthèses.

```lean
def double (n : Nat) : Nat := n + n
#eval double 21   -- 42
```

Definit « double » qui recoit un premier parametre « n » qui « est de type Nat ». « double » « est de type Nat ». « double » execute « n + n ».

### Variables

`let` donne un nom à une valeur à l'intérieur d'une fonction. Il n'y a pas de `return` dans Lean. La dernière ligne est la valeur retourné.

```lean
def aireRectangle (largeur hauteur : Nat) : Nat :=
  let aire := largeur * hauteur
  aire
#eval aireRectangle 3 4 -- 12
```

### Opérateurs utiles

- `%` : Reste de la division (`10 % 3` = `1`)
- `/` : Division entière (`7 / 2` = `3`)
- `==` et `!=` : Comparaisons qui retournent un `Bool`
- `&&` et `||` : « et » et « ou » entre deux `Bool`
- `++` : Concatène deux listes ou deux chaînes

`Nat` ne contient pas de nombres négatifs donc `3 - 5` = `0`.

## Fonctionnelle

Comme les données en Lean sont immuables, on crée des nouvelles données en utilisant des fonctions.

### Fonction anonyme

En haut, avec `double`, on a vu comment implementer une fonction. Il y a aussi des fonctions anonymes qui sont crees avec `fun`.

```lean
#eval [1, 2, 3].map (fun x => x * x) -- [1, 4, 9]
```

Le `·` est un raccourci pour une fonction anonyme simple. `(· * 2)` est la même chose que `fun x => x * 2`.

```lean
#eval [1, 2, 3].map (· * 2) -- [2, 4, 6]
```

### Listes

Une liste s'écrit `[1, 2, 3]`. Une fonction ne modifie jamais une liste. Elle doit retourner une nouvelle liste.

- `List.range n` : La liste `[0, 1, ..., n - 1]`
- `xs.filter f` : Garde les éléments pour lesquels `f` retourne `true`
- `xs.map f` : Applique `f` à chaque élément
- `xs.sum` : Additionne les éléments
- `xs.foldl f init` : Combine les éléments un par un en partant de `init` (`[3, 7, 5].foldl max 0` = `7`)
- `xs.take n` : Garde les `n` premiers éléments
- `xs.any f` : `true` si au moins un élément respecte `f`
- `xs.find? f` : Le premier élément qui respecte `f` (voir `Option` plus bas)

`xs.filter f` est la même chose que `List.filter f xs`. Le point appelle une fonction du type de `xs`.

On enchaîne ces fonctions plutôt que d'écrire une boucle.

```lean
-- La somme des carrés des nombres pairs plus petits que n
def sommeCarresPairs (n : Nat) : Nat :=
  let pairs := (List.range n).filter (fun k => k % 2 == 0) -- les nombres pairs
  let carres := pairs.map (fun k => k * k) -- les carrés des nombres pairs
  carres.sum
#eval sommeCarresPairs 10 -- 120
```

### Tableaux (`Array`)

Un `Array` s'écrit `#[1, 2, 3]`. Les fonctions C du projet retournent des `Array`. `.size` donne sa taille et `.toList` le convertit en liste.

```lean
#eval #[1, 2, 3].size -- 3
#eval #[1, 2, 3].toList -- [1, 2, 3]
```

### `Option`

Lean n'a pas de `null`. Une fonction qui peut ne rien trouver retourne une `Option` : `some valeur` ou `none`. `.getD` donne la valeur ou une valeur par défaut si c'est `none`.

```lean
#eval [1, 2, 3, 4].find? (fun n => n > 2) -- some 3
#eval ([1, 2].find? (fun n => n > 5)).getD 0 -- 0
```