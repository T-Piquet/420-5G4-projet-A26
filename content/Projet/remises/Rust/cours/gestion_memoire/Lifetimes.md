+++
title = "Lifetimes"
weight = 3
+++

# Durées de vie (Lifetimes)

Une référence est comme un lien ou un raccourci vers une donnée. Rust s'assure que ce lien ne pointe jamais vers du vide (une donnée déjà supprimée). La durée de vie, c'est simplement la zone de code où ce lien reste sûr à utiliser.
Ces régions peuvent être complexes, parce qu'ils correspondent à des chemins d'exécution dans le programme, pour que Rust soit content il faut lui redonner une nouvelle valeur valide avant de la réutiliser. 
Les types qui contiennent des références (ou prétendent) peuvent également être marqué avec des durées de vie afin que Rust puisse les empêcher d'être invalidé aussi.

--- 

Il faut savoir que dans un corps de fonction, Rust ne vous laisse pas facilement et explicitement nommer le vies impliquées. C’est parce que ce n’est généralement pas vraiment nécessaire de parler de vies dans un contexte local; après Rust à toutes les informations et peut tout travailler de manière optimale. L'avantage de ce mode automatique de Rust c'est que vous n'avez pas grand débogage à faire, le code que vous écrivez va tout simplement fonctionner si la complication est correcte. 

Cependant, une fois que vous franchissez la limite de la fonction, vous devez commencer à parler de lifetimes. 

Chaque déclaration de `let` introduit implicitement une portée. Habituellement, ça n’a pas vraiment d’importance. Cependant, ç'est important pour les variables qui se réfèrent les unes aux autres.

Dans ce code 

```Rust
let x = 0;
let y = &x;
let z = &y;
```

Le vérificateur d'emprunt essaie toujours de minimiser l'étendue de la vie, de sorte qu'il développera la syntaxe à ce qui suit:

```Rust
fn main() {
    let x: i32 = 0;
    'b: {
        let y: &i32 = &x;
        'c: {
            let z: &&i32 = &y;
        }
    }
}

```

Faire passer des références à des portées extérieures fera en sorte que Rust inférera une plus grande durée de vie:

```Rust
let x = 0; 
let z; 
let y = &x; 
z = y;
```

```Rust
fn main() {
    let x: i32 = 0;
    let z: &i32;
    {
        // La réference de `x` doit vivre jusqu'à 'z' est utilisé ou éléminé
        let y: &i32 = &x;
        z = y;
    }
    println!("{}", z);
}
```

## Exemples

### Une fonction qui retourne une référence (`'a`)

```Rust
fn plus_long<'a>(x: &'a str, y: &'a str) -> &'a str {
    if x.len() > y.len() {
        x
    } else {
        y
    }
}

fn main() {
    let s1 = String::from("bonjour");
    let resultat;
    {
        let s2 = String::from("salut");
        resultat = plus_long(&s1, &s2);
        println!("Plus long : {resultat}"); // Valide ici : s1 et s2 existent encore
    }
    // println!("{resultat}"); // Erreur si utilisé ici : s2 est détruit et `resultat` pourrait pointer vers lui
}
```

Ici  `'a` représente l'intersection des durées de vie de `x` et `y`. Cette référence ne peux pas mourir avant la plus courte durée de l'un des 2 autres variables.

### 2. Struct avec une référence

Si une `struct` stocke une référence à la place d'une valeur possédée (`owned`), celle-ci doit déclarer un paramètre de lifetime.

```Rust
struct Extrait<'a> { // réference
    texte: &'a str,
}

fn main() {
    let phrase = String::from("Rust garantit la sûreté mémoire sans garbage collector.");
    let premier_mot = phrase.split_whitespace().next().unwrap();

    let extrait = Extrait { texte: premier_mot };
    println!("Extrait : {}", extrait.texte);
}
```

À cause de l'annotation `'a`, `Extrait<'a>` ne peut pas vivre plus longtemps que la donnée en référence par `phrase`.

### 3. Utiliser 2 lifetimes

Si vous utilisez un seul lifetime tout le temps, cela peut causer des contraintes inutiles, donc c'est toujours mieux de séparer les lifetimes pour avoir plus de flexibilité. 

```Rust
fn premiere_entree<'a, 'b>(prioritaire: &'a str, _secours: &'b str) -> &'a str {
    prioritaire
}

fn main() {
    let a = String::from("donnée principale");
    let res: &str;
    {
        let b = String::from("donnée temporaire");
        res = premiere_entree(&a, &b);
    } // `b` meurt ici, mais `res` dépend seulement de `'a` (`a`), donc tout va bien
    println!("Résultat : {res}");
}
```

### 4. Lifetime `'static`

Lorsque vous utilisez le lifetime `'static`, cela indique à votre code que la référence peut vivre pendant toute la durée d'exécution du programme. 

```Rust
fn main() {
    // Les littéraux de chaîne (&str) sont stockés dans le binaire et ont la lifetime `'static`
    let message: &'static str = "Message disponible tout au long du programme";
    println!("{message}");
}
```

> [!attention]+ Faire attention!
> Mieux vaut l'utiliser pour les données partagées entre threads que de l'utiliser dans toutes les parties de votre code. Cela évite de forcer `'static` juste pour contourer une erreur du borrow checker sur une variable locale. 

### Référence

[rust-lang.org](https://doc.rust-lang.org/nomicon/lifetimes.html)