+++
title = "Lean et C"
weight = 3
math = true
+++

## FFI et C

Lean peut appeler du code C avec un FFI (Foreign Function Interface). 

Du côté Lean, on utilise `@[extern]` en donnant le nom de la fonction.

`test.lean` :

```lean
@[extern "est_pair"]
opaque estPair (n : UInt32) : Bool

def main : IO Unit := do
  IO.println (estPair 2) -- true
  IO.println (estPair 7) -- false
```

`pair.c` :

```c
#include <stdint.h>

uint8_t est_pair(uint32_t n) {
    return n % 2 == 0;
}
```

Les types comme `Nat`, `Array` ou `String` ne se traduisent pas en types C. Un `Nat` peut être arbitrairement grand, donc Lean le représente par un pointeur `lean_object*` et la fonction C utilise alors les fonctions de `lean/lean.h`.

| Lean | C |
|---|---|
| `Bool` | `uint8_t` |
| `UInt32`, `UInt64` | `uint32_t`, `uint64_t` |
| `Nat`, `Array`, `String` | `lean_object*` |

## Compilation en machine code

```bash
$ lean -c test.c test.lean     # Lean vers C
$ leanc test.c pair.c -o test  # compiler le C généré et le C écrit à la main
$ ./test
true
false
```

`pair.c` contient la fonction `est_pair`. `leanc` est le compilateur C fourni avec Lean. Il ajoute `lean/lean.h` et le runtime de Lean.

Lean profite des optimisations d'un compilateur C et se porte facilement sur plusieurs plateformes.

## Le FFI du projet

Dans le projet des ateliers, les fonctions C sont dans `ffi/pe.c` et leurs déclarations Lean dans `Pe.lean`. Lake compile `pe.c` et le lie au module `Pe` (voir `lakefile.lean`). Avec `precompileModules := true`, `#eval` peut appeler ces fonctions dans l'éditeur.

Lean ne peut pas exécuter une fonction C directement. Une preuve qui dépend d'une fonction C utilise `native_decide` (voir l'[atelier 2](../../atelier/atelier-2/)).

### Ajouter une fonction

Exemple : la somme des chiffres d'un nombre.

1. Ajouter la fonction dans `ffi/pe.c` :

```c
lean_obj_res pe_somme_chiffres(b_lean_obj_arg n_) {
    uint64_t n = lean_uint64_of_nat(n_);
    uint64_t somme = 0;
    while (n > 0) {
        somme += n % 10;
        n /= 10;
    }
    return lean_uint64_to_nat(somme);
}
```

2. Déclarer dans `Pe.lean` (avant `end Pe`) :

```lean
@[extern "pe_somme_chiffres"]
opaque sommeChiffres (n : @& Nat) : Nat
```

3. Lancez `lake build Pe` (ou le bouton Restart File). Puis vous pouvez utiliser `Pe.sommeChiffres n` dans un fichier `Solution.lean` qui contient `public import Pe`.

`lean_uint64_of_nat` fonctionne seulement pour les nombres plus petits que $2^{64}$.