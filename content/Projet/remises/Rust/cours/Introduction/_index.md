+++
title = "Introduction Rust"
weight = 1
+++

Rust est un langage de programmation développé par Graydon Hoare, un employé de Mozilla, en 2006.

Il est considérer comme le meilleur langage de programmation dans la sécurité mémoire.

Aussi, Rust est un proejt open-source. Donc, toute la communautée peut contribuée à Rust.

De plus, Rust possède déjà un grand nombre de documentation pour guider les nouveaux utilisateur de Rust.



>[!tip]- Installation
> Lien d'installation de Rust : https://rust-lang.org/tools/install/
>
>Lien de la documentation Rust: https://doc.rust-lang.org/book/
>
> Installer l'extension sur vs code: rust-analyzer

## Pourquoi Rust

Rust est fiable face à un grannd nombre de types de bogues durant la compilation.

Rust possède de la documentation, un compilateur et des outils fiables pour la programmation.  

## Rust VS C++
Si on compare Rust et C++, on peut constater les différences ci-dessous:

1. L'allocation de mémoire est automatique avec Rust, mais, en C++, il faut allocé de la mémoire nous mêmes avec des pointeurs.

2. En Rust, la mémoire se libère tout seul lorsque le propriétaire d'une variable sort de sa portée (Voir la partie Règles sur le variables en bas et celle de Stack et Heap). 

En C++. la mémoire se libère lorsqu'on appelle delete ou quand on utilise un pointeur spécifique comme unique_ptr.

3. En Rust, le compilateur assure la sécurité durant le déroulement du code. Cependant, en C++, on a besoin d'outils spécifiques, si on veut détecter durant le déroulement du code.  


## Utilisation de Rust

Rust est utilisé de plus en plus dans le développement de LLM et dans l'intelligence artificielle. Aussi, il est utilisé dans le développement web, le développement de jeu vidéo et dans les applications réseaux.

La performance de la mémoire est meilleur avec Rust et Rust n'a pas besoin d'utilisé un `Garbage Collector`.

De plus, Rust possède moins de temps de débogage dans le développement de jeu vidéo.
Aussi, la mémoire est moins consommé lors de l'éxécution du code.

Rust permet une meilleur sécurité face à des failles de sécurité ou des fuites de mémoire.

Aujourd'hui, plusieurs compagnies ont déjà changé leur codes en Rust parce que Rust est rapide, à bas prix et multiplateforme.


## Basique
Exemple de code en Rust:

```Rust
fn main() {
    println!("Bonjour !");
}
```
Commande de compilation dans le terminal:
```bash
$ rustc main.rs
```
- `rustc` est le compilateur
- `main.rs` est le nom du fichier à compiler

Commande d'exécution:
```bash
$ ./main
```

## Outils
Les
`Rustc` - Un outil de compilation

`Cargo` - Un outil qui gère le projet, les dépendances et la compilation.

`Rustup` - Un outil qui installe et gère les version de Rust.

`Rustfmt` - Un outil qui formatte le code de Rust.

`Clippy` - Un outil qui trouve les problèmes potentiels dans notre code.

`Rustdoc` - Génère de la documentation en code de Rust. 

On peut créer un nouveau projet à partir de la commande:
``` Bash
$ cargo new monProjetRust
```
À la suite de la commande, le dossier est créer avec les fichiers ci-dessous.
1. le dossier src/ avec le fichier main.rs
2. .gitignore
3. Cargo.toml  - Stocke les informations du projet, les dépendances et la configuration
4. Cargo.lock - Stocke les versions des dépendances utilisées du projet.
5. Dossier target/  - Stocke les fichiers compilés du projet

![alt text](photo/imageTerminalNouveauProjet.png)

![alt text](photo/terminalProjetCreation2.png)

L'arborescence du nouveau projet: 

![alt text](photo/arborescence2.png)

## Règle sur les variables
1. Les variabels doivent être attribué avec `let`.
2. Les variables sont immuables. Donc, ils ne peuvent pas être modifié.
Cependant, il y a des exceptions.

`mut` permet de modifié la variable dans un programme. 
Exemple de code en Rust:
```Rust
use std::io::{self, Write};
use rand::RngExt;

fn main(){
    let mut rng = rand::rng();
    let number = rng.random_range(1..=10);
    println!("Devine un chiffre de 1 à 10");
    print!("Tape ton choix: ");
    io::stdout().flush().unwrap();
    let mut guess = String::new();
    io::stdin()
        .read_line(&mut guess)
        .expect("Echec");
    println!("Votre choix: {}",guess);
    println!("Chiffre aléatoire: {}", number);
    if guess.trim().parse::<u32>().unwrap() == number {
        println!("Bravo! Tu as trouvé le chiffre!");
    } else {
        println!("Perdu! Le nombre était {}", number);
    }
}
```
- `use` Fait appel a des libraries
- `let` Déclare la variable
- `mut` Permet le modification de la variable
- `&mut guess` Envoie une référence à une variable pour que la méthode read_line() initalise la réponse de l'utilisateur dans le String.

```Bash
Devine un chiffre de 1 à 10
Tape ton choix: 3
Votre choix: 3

Chiffre aléatoire: 9
Perdu! Le nombre etait 9.
```

Il existe un moyen de dupliquer la valeur d'une variable dans une autre variable sans de pointeurs.
On peut utilisé la méthode `clone()` pour faire le clone.
```Rust
fn main(){
    let a = String::from("unJeu");
    let b = a.clone();
}
```
Résultat:
```Bash
a = "unJeu"
b = "unJeu"
```

>[!tip]-Rust permet l'encodage en `UTF-8`.
>Donc, on peut aussi inclure des emojis dans nos variables.
>Cependant, l'émoji est une variable `char`.
>
>Voici un exemple:
>```Rust
>fn main(){
>    let emojiRire = '😂';
>   println!("Emoji: {}",emojiRire)
>}
>```
>Résultat:
>```Bash
>Emoji: 😂
>```


Source:
https://rust-lang.org/

https://rust-lang.org/learn/

https://rustlings.rust-lang.org/

https://code.visualstudio.com/docs/languages/rust

https://www.coursera.org/articles/rust-programming-language

https://blog.jetbrains.com/rust/2025/12/16/rust-vs-cpp-comparison-for-2026/

https://microsoft.github.io/RustTraining/c-cpp-book/ch01-introduction-and-motivation.html
