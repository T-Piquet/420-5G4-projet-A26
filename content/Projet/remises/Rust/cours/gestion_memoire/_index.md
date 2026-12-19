+++
title = "Gestion memoire"
weight = 10
+++

## Propriété (Ownership)

Règles:
1. Chaque valeur a un propriétaire.
2. Un seul propriétaire à la fois.
3. Le propriétaire disparaît -> la valeur est libérée (la valeur précédent disparaît de notre mémoire).

## Transfert de propriété
Dans Rust, certaines variables peuvent avoir leurs valeurs transféré vers une autre variable et la variable initial disparaît.

Ex:
``` Rust
fn main() {
    let nom1 = String::from("Waheed");
    let nom2 = nom1;
    println!("Nom2: {}", nom2);
    // println!("Nom1: {}", nom1);  
    // Erreur la valeur a été transféré
}
```
Dans cette exemple, la variable `nom2` contient la valeur `Rust`.
Cependant, il est impossible d'avoir accès à la valeur nom1, car celui-ci perd sa valeur et disparaît.

## L'emprunt (borrowing) et la référence
La variable `&` permet d'agir comme un pointeur dans le langage de programmation C++.
Donc, on utilise la variable `&` pour faire référence à `nom1` sans occuper des emplacements dans la mémoire.  

``` Rust
fn main() {
    let nom1 = String::from("Waheed");
    let nom2 = &nom1;
    println!("Nom1: {}", nom1);
    println!("Nom2: {}", nom2);
     
}
```
```Bash
Nom1: Waheed
Nom2: Waheed
```

Dans l'exemple en haut, on peut constaté que la variable `nom1` est encore utilisable, car on a emprunté la variable avec `&`.

Source:
https://anssi-fr.github.io/rust-guide/fr/unsafe/memory.html