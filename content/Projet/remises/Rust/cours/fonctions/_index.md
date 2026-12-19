+++
title = "Fonctions"
weight = 6
+++

## Les fonctions en Rust
Une fonction agit de la même façon en Rust et C++.
On peut ajouter des paramètres pour chaque fonction et les définir avec leurs types.
Cependant, on utilise `fn` pour créer la fonction.

Certaines fonctions peuvent retourner une valeur avec ce bout de code : `-> typeValeur`.

```Rust
fn nomFonction(nomVar1: type1, nomVar2: type2) -> TypeVariableRetour {
    ....
}

fn une_autre_fonction(){
    ....
}

fn main() {


    une_autre_fonction();
}
```
Exemples de méthodes et fonctions:

```Rust
fn addition(a: i32, b: i32) -> i32 {
    a + b
}

fn main() {
    let resultat = addition(3, 4);
    println!("Résultat: {}", resultat);
}
```

```Bash
Résultat: 7
```

La `;` permet de gérer la valeur dans une fonction. 
```Rust 
fn addition1(a: i32, b: i32) -> i32 {
    a + b      // pas de ; : une valeur est retournée
}

fn addition2(a: i32, b: i32) -> i32 {
    a + b;     // avec ; : une valeur est jetée
}
```
