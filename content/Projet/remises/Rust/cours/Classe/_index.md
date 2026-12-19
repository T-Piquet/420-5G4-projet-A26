+++
title = "Structure"
weight = 7
+++

Dans Rust, on peut créé une classe de données nommé `Struct`(structure). 
Celui-ci garde les propriétés de base d'un objet dans ses accolades. 

On peut utilisé une structure en utilisant une instance et en indiquant le nom de notre structure.

On peut aussi ajouté des méthodes et des fonctions à partir du bloc `impl`(implémentation). 

Voici un example:
```Rust
struct Etudiant {
    actif: bool,
    nom: String,
    prenom: String,
    courriel: String,
    age: u64,
}

impl Etudiant {
    fn bonjour(&self){
        println!("Bonjour, mon nom est {} {}",self.prenom, self.nom);
    }
}
fn main() {
    let etudiant1 = Etudiant {
        actif: true,
        nom: String::from("Cartier"),
        prenom: String::from("Jacques"),
        courriel: String::from("marco123@exemple.com"),
        age: 16,
    };
    etudiant1.bonjour();
    println!("Âge: {}", etudiant1.age);
    println!("Actif: {}", etudiant1.actif);
    println!("Courriel: {}", etudiant1.courriel);
}
```

```Bash
Bonjour, mon nom est Jacques Cartier
Âge: 16
Actif: true
Courriel: marco123@exemple.com
```
Aussi, dans le bout de code sur `etudiant1.bonjour()`, la déclaration `&self` permet d'emprunté au lieu de prendre la propriété.


En rust, nous avons aussi le bloc `enum` comme en C++.
L'usage principal est le même. Cependant, il y a des différences en rust.
Chaque option dans un bloc `enum` peut posséder des données à l'intérieur.

Aussi, il y a un bloc `match` qui regarde quelles valeurs sont utilisées et exécute le code qui correspond à la valeur.

Cependant, si on enlève la ligne de code sur (une couleur, par exemple: Vert), le code ne vas compilé.

Voici un exemple:
```Rust
enum FeuDeCirculation {
    Rouge(u32),
    Jaune,
    Vert
}
fn main(){
    let feu = FeuDeCirculation::Rouge(30);
    match feu {
        FeuDeCirculation::Rouge(secondes) => println!("Arrêt pour {} secondes", secondes),
        FeuDeCirculation::Jaune => println!("Ralentir"),
        FeuDeCirculation::Vert => println!("Go"),
    } 
}
```

```Bash
Arrêt pour 30 secondes
```


En rust, nous avons aussi le bloc `trait`.

Lorsque differents types de données ont besoin le même types de fonctionnement, on utilise le bloc `trait` pour permettre d'ajouter des méthodes pour chaque types de données.
Cependant, chaque type de données doit déclaré la méthode et il doit créé sa propre version.

Voici un exemple:
```Rust
trait Salutation {
    fn bonjour(&self);
}

struct Etudiant {
    nom: String,
}

struct Professeur {
    nom: String,
}

impl Salutation for Etudiant {
    fn bonjour(&self) {
        println!("Salut, je m'appelle {}.", self.nom);
    }
}

impl Salutation for Professeur {
    fn bonjour(&self) {
        println!("Bonjour, je m'appelle {} et je  suis votre professeur.", self.nom);
    }
}

fn main() {
    let etudiant1 = Etudiant { nom: String::from("Jacques") };
    let prof1 = Professeur { nom: String::from("Marie") };
    etudiant1.bonjour();
    prof1.bonjour();
}
```

```Bash
Salut, je m'appelle Jacques.
Bonjour, je m'appelle Marie et je  suis votre professeur.
```


Source: https://www.youtube.com/watch?v=jybMuZSE_t8
