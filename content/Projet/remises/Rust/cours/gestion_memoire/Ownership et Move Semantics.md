+++
title = "Ownership et Move Semantics"
weight = 1 
+++

Ces 2 éléments répondent à la même question : Comment transférer ou détruire des ressources (mémoire heap, descripteurs de fichiers, sockets) sans les copier inutilement ni créer de doubles libérations.
> Les variables sont responsables d'effacer leur propres ressources.. et de ce fait les ressources ne peuvent seulement avoir qu'un seul propriétaire. Il ne faut pas oublier que toutes les variables sont propriétaire de leur ressources à cause des référence [[Lifetimes]]. 

## Ownership

L’ownership est un contrat qui est géré à la compilation :
1. Chaque valeur a **un seul propriétaire** (_owner_) à la fois.
2. Quand ce propriétaire sort de son _scope_, la valeur est **détruite automatiquement** (appel de `Drop` en Rust / destructeur en C++).
3. Si vouz voulez partager sans perdre la propriété, vous passez par l’emprunt (**borrowing** : `&T` ou `&mut T`).

Par exemple dans ce code :

```Rust
fn main() {
    let s1 = String::from("hello"); // s1 possède le buffer Heap
    let s2 = s1;                    // transfert de propriété (move)

    // println!("{}", s1);          // ERREUR : s1 a été déplacé (moved)
    println!("{}", s2);             // OK : s2 est maintenant propriétaire
}
```

La variable `s1` possède le buffer Heap (voir Stack vs Heap), ensuite `let s2 = s1;`  fait en sorte que la propriété (move) appartient à `s2`.
Donc `println!("{}", s1)` essaie d'emprunter `s1` pour l'afficher, et le compilateur refuse parce que `s1` est déjà marquée comme déplacée.

## Move semantics 

Un **move** ne vas pas simplement copier tout le contenu du _heap_. En général, celui-ci copie les **métadonnées légères** (pointeur, taille, capacité — souvent sur le _stack_ ou dans des registres) et va **invalider l’ancienne source** afin qu’elle ne déclenche pas un `free()` en double.

#### En Rust : le _move_ est le comportement par défaut

- Pour les types qui n’implémentent pas `Copy` (ex. `String`, `Vec<T>`, `Box<T>`), l’affectation ou le passage à une fonction est un **move** par défaut.
- Le compilateur vas empêcher physiquement de relire l’ancienne variable après le _move_. (ERREUR : `s1` a été déplacé)
- Pour les petits types (`i32`, `bool`, tuples de `Copy`), Rust implémente `Copy` : la copie bit-à-bit est implicite et l’ancienne variable reste utilisable.


> [!NOTE] En C++
> Copier est par défaut, donc logiquement cela duplique la donnée dans la mémoire et c'est pourquoi qu'il faut faire attention.
> Pour déplacer, il faut utiliser des  `T&&` et `std::move` (qui est juste un _cast_ signalant qu’on peut « piller » la ressource).  
> 
>```cpp
>#include <string>
>#include <utility>
>
>void demo() {
>  std::string a = "hello";
>  std::string b = std::move(a); // 'a' est "vidé" (état valide mais non spécifié)
>    a = "réutilisé";               // OK en C++ si réassigné proprement
> }
>```

### Lien avec les lifetimes et le _stack/heap_

- Le **move** va simplement changer quel _stack frame_ ou quelle variable porte la responsabilité de libérer le _heap_.
- Les **lifetimes** ne vont pas allonger la vie d’une donnée : elles vérifient que les références (`&`) ne survivent jamais à un _move_ ou à un _drop_.


## Référence

[rust-lang.org](https://doc.rust-lang.org/rust-by-example/scope/move.html)