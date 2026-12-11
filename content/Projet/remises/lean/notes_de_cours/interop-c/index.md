+++
title = "Lean et C"
weight = 3
+++

## FFI et C

Lean peut appeler du code C avec un FFI (Foreign Function Interface). 

Du côté Lean, on utilise `@[extern]` en donnant le nom de la fonction.

```lean
@[extern "est_pair"]
opaque estPair (n : UInt32) : Bool

def main : IO Unit := do
  IO.println (estPair 2) -- true
  IO.println (estPair 7) -- false
```

```c
#include <stdint.h>

uint8_t est_pair(uint32_t n) {
    return n % 2 == 0;
}
```

Les types comme `Nat`, `Array` ou `String` ne se traduisent pas en types C. Un `Nat` peut être arbitrairement grand, donc Lean le représente par un pointeur `lean_object*` et la fonction C utilise alors les fonctions de `lean/lean.h`.

## Compilation en machine code

```bash
$ lean -c test.lean test.c
$ lean -c test.c test.lean
$ leanc test.c -o test
$ ./test
```

Lean profite des optimisations d'un compilateur C et se porte facilement sur plusieurs plateformes.