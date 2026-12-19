+++
title = "Stack et Heap"
weight = 4
+++

## Stack vs Heap

Pour comprendre pourquoi Rust est si populaire grâce à sa gestion de mémoire, il est très important de comprendre comment l'allocation de mémoire fonctionne parce que le code d'une application, les algorithmes, les fonctions, et la structure des données ont un impact sur les performances de l'application. 
Le **Stack (pile)** et le **Heap (tas)** sont deux mécanismes fondamentaux de gestion de la mémoire. Ce n'est pas simplement une différence entre deux endroits où stocker des variables. C'est une différence dans la manière dont la mémoire est allouée, organisée, utilisée et libérée.

![Segments mémoire d'un programme : code, données, heap et stack](memoire_segments.jpg)

### Comprendre la mémoire d'un programme 
Premièrement, lorsqu'un programme est lancé, le système d'exploitation fournit un  espace adresse virtuel à cette application. Il est possible de voir l'espace utilisé en regardant le moniteur système présent dans la majorité des système d'exploitations.

![Moniteur système montrant la mémoire utilisée par Obsidian](memoire_processus.png)
> Par exemple, dans cette capture d'écran l'application Obsidian utilise environ 500 MiB de mémoire. 

|Région|Fonction|
|---|---|
|Text / Code|Instructions exécutables du programme.|
|Data|Variables globales et statiques initialisées.|
|BSS|Variables globales et statiques non initialisées explicitement.|
|Heap|Mémoire allouée dynamiquement.|
|Stack|Mémoire utilisée pour les appels de fonctions et les données locales.|


# **2. Le Stack (la pile)**

Le Stack est une région de mémoire qui fonctionne selon le principe LIFO :
**Last In, First Out** (dernier entré, premier sorti).

Chaque appel de fonction reçoit un bloc de mémoire appelé stack frame : ses paramètres, ses variables locales, et l’adresse où revenir une fois terminé. Les frames s’empilent au fur et à mesure que les fonctions en appellent d’autres, dernier arrivé, premier sorti (LIFO), et chacun est libéré automatiquement à l’instant où sa fonction retourne. Pas de `free`, pas de garbage collector. Le frame cesse simplement d’exister.

C’est pour ça que le stack est rapide. Allouer un frame, c’est un simple déplacement de pointeur (on descend le stack pointer du nombre d’octets nécessaire au frame), et le libérer, c’est ce même déplacement à l’envers. Aucune comptabilité à tenir, aucun bloc libre à chercher, car la durée de vie de tout ce qui est sur le stack est liée à l’appel qui le possède.

## **Comment fonctionne son allocation ?**


```rust
fn main() {
    let x = 10;
    let y = 20;

    calculate(x, y);
}

fn calculate(a: i32, b: i32) {
    let result = a + b;
}
```

Lorsqu'on appelle `main()`, il y a un _stack frame_ (cadre de pile) qui est créé et celui ci contient les informations nécessaires à l'exécution de la fonction : variables locales, informations de retour et autres données temporaires.

**Étape 1 — main()**

Le programme réserve de l'espace pour les variables locales :

| STACK         |
| ------------- |
| main : x = 10 |
| main : y = 20 |

**Étape 2 — calculate()**

Une nouvelle fonction est appelée. Un nouveau stack frame est créé :

| STACK         |
| ------------- |
| a = 10        |
| b = 20        |
| result = 30   |
| main : x = 10 |
| main : y = 20 |

**Étape 3 — calculate() termine**

Le stack frame de la fonction calculate() est retiré et ses variables deviennent non disponibles.

**Étape 4 — main() termine**

La même chose arrive aussi au main et ses variables et finalement la mémoire de ces cadres peut être réutilisée.

## **Pourquoi le Stack est rapide ?**

Principalement parce que :
1. L'allocation et la libération sont généralement très simples.
2. Le fonctionnement est prévisible.
3. Les données locales sont souvent proches en mémoire.
4. Le processeur peut exploiter efficacement cette organisation.

> [!attention]+
> Toutes les variables locales ne sont pas nécessairement physiquement stockées sur la pile. Le compilateur peut les placer dans des registres ou optimiser leur existence.

# **3. Le Heap (le tas)**

Le Heap fonctionne différemment du Stack. Contrairement au Stack, il permet d'allouer de la mémoire de manière dynamique, ce qui veut dire que le programme peut demander de la mémoire pendant son exécution, lorsque la quantité nécessaire n'est pas connue à l'avance. Elle reste réservée jusqu’à ce que quelque chose la rende explicitement. En C, ça veut dire `malloc` et `free` :

## **Comment fonctionne son allocation ?**

Par exemple en Rust :

```Rust
fn main() {
    let number = 42;

    let data = Box::new(100);
}
```

Ici :
- `number` est un entier stocké directement dans son emplacement (généralement sur le Stack).
- `Box::new(100)` demande une allocation sur le Heap.
- `data` contient un pointeur vers cette allocation.

Visualisation :
![Un pointeur sur la pile pointe vers la valeur allouée dans le tas](stack_heap_box.png)

[conzit.com](https://conzit.com/post/mastering-ownership-in-rust-how-variables-define-memory-safety)

Le Stack contient le pointeur et le Heap contient la valeur allouée dynamiquement.
Quand `data` sort de sa portée (scope), Rust libère automatiquement l'allocation associée à la `Box`.

## **Pourquoi utiliser le Heap ?**

Le Heap est utile lorsqu'on ne connait pas la taille des données en avance, lorsqu'on doit conserver des données au déla de portée d'une fonction, mais surtout l'utilisation  de grandesndes structures de données.

Par exemple :

```Rust
fn main() {
    let numbers = vec![10, 20, 30, 40, 50];
}
```

Un `Vec` possède généralement :
- Un pointeur vers son allocation.
- Une longueur (`len`).
- Une capacité (`capacity`).

La structure `Vec`  est généralement sur le Stack ici, tandis que son contenu est sur le Heap.
# **4. Stack vs Heap : comparaison technique**

| Caractéristique | Stack                          | Heap                              |
| --------------- | ------------------------------ | --------------------------------- |
| Allocation      | Généralement automatique       | Dynamique                         |
| Libération      | À la fin du scope / frame      | Selon le mécanisme de gestion     |
| Organisation    | LIFO                           | Allocation flexible               |
| Performance     | Généralement très rapide       | Généralement plus coûteuse        |
| Taille          | Limitée                        | Généralement beaucoup plus grande |
| Accès           | Direct aux données locales     | Souvent via pointeur              |
| Fragmentation   | Pas de fragmentation classique | Peut être fragmenté               |
| Gestion         | Cadres d'appels et compilateur | Allocateur mémoire                |

# **5. Pourquoi Rust est intéressant ?**

En C ou C++, vous pouvez gérer manuellement la mémoire, ce qui est considéré soit une bonne chose ou une mauvaise chose d'après vos connaissances. 

Par exemple, en C :

```
int* number = malloc(sizeof(int));

*number = 42;

free(number);
```

Dans ce code, vous demandez de la mémoire avec `malloc()` et ensuite vous devez la libérer avec `free()` et cela peux causer plusieurs problèmes :

### **Problème 1 : Memory leak**

Oublier de libérer la mémoire... La mémoire reste allouée inutilement et continue de remplir la RAM de votre système.

```
int* number = malloc(sizeof(int));

*number = 42;

// Oubli de free()
```

### **Problème 2 : Use after free**

Continuer à utiliser une adresse après avoir libéré la mémoire.. cause un bug ou un crash de l'application.

```
int* number = malloc(sizeof(int));

*number = 42;

free(number);

printf("%d", *number); // Undefined behavior
```

### **Problème 3 : Double free**

Vous libérez deux fois la même allocation.. possibilité de crashs, corruption.

```
int* number = malloc(sizeof(int));

free(number);
free(number);
```

## **La solution de Rust : Ownership**

Et c'est là que Rust rentre en jeu, Il introduit un système appelé **Ownership (propriété)** dont l'objectif est de garantir la sécurité mémoire sans avoir besoin d'un garbage collector traditionnel.

Il repose sur trois règles fondamentales :
1. Chaque valeur possède un propriétaire (_owner_).
2. Il ne peut y avoir qu'un seul propriétaire à la fois.
3. Lorsque le propriétaire sort de son scope, la valeur est détruite et ses ressources sont libérées.

En regardant cette fonction main :

```
fn main() {
    let data = Box::new(42);

    println!("{}", data);
}
```

Lorsque qu'elle termine, `data` sort de son scope, ensuite Rust exécute automatiquement son mécanisme de destruction (`Drop`) et  la mémoire Heap associée à la Box est libérée.
Il n'y a donc pas d'utilisation de `free()`, pas de garbage collector.
C'est le compilateur qui vérifie les règles avant même que le programme soit exécuté.

# **6. Borrowing : partager sans transférer la propriété**

Mais ce n'est pas tout ! Rust va encore plus loin avec le borrowing (emprunt) :
Si vous imaginez que vous possèdez une donnée et que vous souhaitez permettre à plusieurs fonctions de la consulter, vous n'avez pas besoin de transférer sa propriété.

```
fn display(data: &String) {
    println!("{}", data);
}

fn main() {
    let message = String::from("Hello NEXUS");

    display(&message);

    println!("{}", message);
}
```

Dans le code si dessus :
- `message` possède la String,
- `display()` emprunte la String avec `&String`.
- La fonction peut consulter la donnée.
- La propriété reste à `main()`.

Rust impose également des règles concernant les références mutables et immutables pour prévenir les accès concurrents dangereux.

> C'est une des raisons pour lesquelles Rust est particulièrement intéressant pour les systèmes et les 
logiciels bas niveau.



## Références

[geekforgeeks.org](https://www.geeksforgeeks.org/dsa/stack-vs-heap-memory-allocation/)