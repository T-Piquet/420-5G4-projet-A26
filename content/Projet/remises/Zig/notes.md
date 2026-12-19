+++
title = "Notes de cours"
weight = 2
+++

# Théorie et pratique de Zig

## 1. Introduction
Zig est un langage de programmation polyvalent développé par Andrew Kelley qui a été conçu d'améliorer et de remplacer le langage **C**.  La raison pourquoi le langage est développé est simplement parce que Andrew Kelley était insatisfait des autres langages, Go, Rust et C++.  C'est considéré comme un langage de niveau bas à cause de sa simplicité.  Zig est un langage qui est toujours jeune.  Il n'a pas encore atteint version **1.0**.  Selon le site officiel, au temps que j'écris les notes de cours, il est en version **0.17**.

### 1.1. Caractéristiques de Zig
Voici les principales caractéristiques de Zig:
- **Aucun fonction caché**: Dans Zig, il y a aucun allocation de mémoire caché et aucun flux de contrôle caché.  C'est-à-dire que le code exécute qu'est-ce que tu as écrit.
- **`comptime`**: Éxecute le code pendant la compilation.  Il y a aucun macro ni de préprocessus.  Il permets aussi de vérifier les erreurs.
- **Gestion manuelle des mémoires**: Tu gères et crées toi-même les allocateurs de mémoires
- **Gestion d'erreurs** En Zig, les erreurs sont des valeurs et sont gérés avec `try` et `catch`.  Zig a aucun exception, tu crées les exceptions.
- **Compatibilité avec C**: Zig a accès directement aux bibliothèques C.  Il peut être utiliser comme un compilateur de C.

### 1.2. Utilisation de Zig
Comme avec C++, Zig est utilisé pour créer:
- Des systèmes d'exploitation
- Des moteurs de jeux vidéo
- Des navigateurs Web (avec navigateur minimaliste ou WebAssembly)
- Des logiciels embarqués

C'est aussi utilisé pour créer <u>des pilotes</u> et <u>des outils en ligne de commande</u>.
Un exemple d'un logiciel qui est codé avec Zig est *Ghostty*, un terminal open source.

## 2. Premier programme
Avant de commencer avec les notions, soyons un peu familier avec le langage.  Commencons avec un programme classique "Hello, World":
```Zig
const std = @import("std");

pub fn main() void {
    std.debug.print("Hello, World!\n", .{});
}
```
Nous allons utiliser VSCode pour faire du code Zig. Ce n'est pas nécessaire de créer un conteneur Docker.
- Installer l'extention <u>Zig Language</u> de *ziglang* dans VSCode.  
- Créer un fichier .zig pour que VSCode puisse installer Zig
- VSCode vous demandera d'installer ZLS (Zig Language Server), appuyer sur oui
    ![](../notif.png)
- Après, dans un terminal VSCode, écrivez:
    ```powershell
    mkdir [nom du dossier]
    cd [nom du dossier]
    zig init
    ```
    `zig init` télécharge les fichiers nécessaires pour coder avec Zig
    >[!warning]Attention
    >Si vous ne pouvez pas faire la commande `zig init` dans le terminal, vous devrez redémarrer l'ordinateur pour que Zig puisse bien intégrer dans VSCode
- Le terminal devrait afficher ceci:
![](../zig-download.png?width=40vw)

Après d'avoir copier le code de "Hello, World" dans un fichier et de l'exécuter, le terminal devrait montrer que Zig est en train de charger l'exécution et affiche le résultat
![](../code-execute.png?width=40vw)
>[!info]
>Vous n'êtes pas obligés d'écrire ce code au terminal.  Vous pouvez juste appuyer sur le bouton 'Exécuter le code' de VSCode

>[!warning]Conflit avec Antivirus
>Alors que Zig est un outil légitime, il peut être signaler par les antivirus.  Pour éviter cela sans à désactiver votre antivirus, mettez le dossier `/zig`, trouvé dans `/AppData/Local`, dans la liste des exceptions et, si vous êtes dans Windows, désactiver le contrôle intelligent des applications

### Explication du code
```zig
const std = @import("std");
```
Cet instruction nous permet d'utiliser du code de la librairie standard.  On indique qu'on veut importer `std` et on mets cet importation en valeur pour utiliser ses fonctions.  On utilise <u>@</u>, car `import` est une fonction intégré du compilateur.

```zig
pub fn main() void {
    std.debug.print("Hello, World!\n", .{});
}
```
Le point d'entrée pour Zig s'appelle `main` comme dans C++. Il utilise `{}` pour délimiter les blocs de code et `;` pour signaler la fin d'une instruction.  Le mot-clé `fn` indique que le bloc de code est une fonction, alors que  `pub` indique que la fonction est publique

```zig
std.debug.print("Hello, World!\n", .{});
```
`print` est le flux de sortie de la librairie standard et fonctionne comme le `print` de Java ou Python.  Par contre, il faut avoir deux paramètres pour que Zig puisse afficher *Hello, World!*.  Le premier paramètre de print est qu'est-ce qui va afficher dans le terminal.  C'est la formation de texte de print.  Le deuxième paramètre, `.{}`, te permets de mettre les variables dans l'affichage du print.  C'est important que vous écrivez `.{}`, car il pointe au compilateur l'adresse mémoire des éléments à leur destination.  Une fois que vous avez mis ta variable dans le deuxième paramètre, tu peux la formatter dans le premier argument à l'aide des accolades et, à l'intérieur des accolades, un caractère qui indiquent le type de la variable.  
|Type dans print|Définition|
|---|---|
|`{d}`|Performe un formatage décimal pour les types numériques|
|`{c}`|Format les octets en caractères ascii et format les caractères nomales|
|`{s}`|Produit du string|

Exemple
```zig
const x: i16 = 5
std.debug.print("Le chiffre du jour est: {d}", .{x})
```
Ce code devrait sortir
```
Le chiffre du jour est: 5
```
`.{}` a pointé au compilateur que l'adresse mémoire de x devrait être à {d}
C'est possible de mettre plusieurs variables dans le deuxième paramètre et d'avoir le même type dans le premier.  Il affiche les variables selon l'ordre.  Par exemple dans 
```zig
std.debug.print("Mes lettres préférés: {c} et {c}", .{x, y})
```
Le code va afficher `x` dans le premier `{c}` et `y` dans le deuxième.<br>
La raison pourquoi `print` est dans `std.debug` est que Zig utilise les expressions dans `print` pour comprendre mieux comment votre programme fonctionne.<br>
Désormais, on ne vera pas comment un utilisateur peut écrire. Car le code du input est un peu complexe.  Pour ce cours, on va juste voir la surrface de Zig. 

## 3. Notions de bases
Pour ce cours, nous allons juste voire 6 notions pour apprendre la base de Zig
### 3.1. Types et valeurs
Zig utilise aussi les types de base, mais un peu compliqué.  Par exemple, au lieu de généraliser les entiers en un seul type, Zig les sépares en plusieurs types selon sa longeur.

|Type de donnée|Utilisation|Équivalent en C|
|---|---|---|
|`i8`|Entier en 8 bits|`int8_t`|
|`i16`|Entier en 16 bits|`int`|
|`i32`|Entier en 32 bits|`int32_t`|
|`f16`|Nombre à virgule flottante en 16 bits|`_Float16`|
|`f32`|Nombre à virgule flottante en 32 bits|`float`|
|`f64`|Nombre à virgule flottante en 64 bits|`double`|
|`u8`|Entier non signé en 8 bits (aussi utilisé pour les caractères)|`uint8_t`|
|`u16`|Entier non signé en 16 bits|`uint16_t`|
|`u32`|Entier non signé en 32 bits|`uint32_t`|

Si on veux utiliser les types plus familier, comme char et long, il faut mettre un préfixe `c_` avant le nom du type.  Cela appelle la bibliothèque de C pour obtenir le type de donnée.
|Type de donnée|Utilisation|Équivalent en C|
|---|---|---|
|`c_char`|Caractère unique de C|`char`|
|`c_long`|Grand entier signé de C|`long`|
|`c_short`|Entier court de C|`short`|
|`c_int`|Entier signé de C|`int`|
|`c_uint`|Entier non signé de C|`unsigned int`|

Bien sûr, il utilise aussi les types bool et void.
|Type de donnée|Utilisation|
|---|---|
|`bool`|Retourne `true` ou `false`|
|`void`|Indique qu'il y a aucun valeur à retourner|

Pour déclarer un type, au lieu de le mettre en avant de la variable, il faut le mettre après.  Par exmple: 
```
var x: i16 = [...]
```
Il faut mettre le **:** pour déclarer le type de la variable.
Chaque variable que tu crées en Zig doit être obligatoirement initiée quand tu la déclare.  Pour la laisser vide, il faut utiliser la valeur `undefined`.<br>
Vous pouvez remarquer qu'au début de la déclariation d'une variable dans l'exemple que j'ai mis un mot clé qui s'apelle `var`.  Ce mot clé indique si la variable que je viens de déclarer peut être modifier durant mon programme.
|Mot clé|Description|
|---|---|
|`var`|La variable peut être modifiable|
|`const`|La variable ne peut pas être modifier|

### 3.2. Opérateurs
Zig applique les opérateurs standards qu'on est familier<br>
**Opérateurs arithmétiques**
|Nom|Opérateur|Syntax|
|---|---|---|
|Addition|+|a + b ou a += b|
|Soustraction|-|a - b ou a -= b|
|Négation|-|-a|
|Multiplication|*|a * b ou a *= b|
|Division|/|a / b ou a /= b|

Par contre, deux des opérateurs de logiques sont un peu différents<br>
**Opérateurs logiques**
|Nom|Opérateur|Syntax|
|---|---|---|
|Logique ET|and|a and b|
|Logique OU|or|a or b|
|Non booléen|!|!a|
|Égalité|==|a == b|
|Inégalité|!=|a != b|
|Plus grand que|>|a > b|
|Plus grand ou égal que|>=|a >= b|
|Plus petit que|<|a < b|
|Plus petit ou égal que|<=|a <= b|

### 3.3. Conditions
#### if
Zig utilise l'expréssion standard de if: `if(...){...}`.  Il déclenche si l'opération du code fait l'encontre à la condition de `if`
```zig
if(a==b){
    //code si on fait l'encontre de la condition
}
```
#### if else
C'est la même chose pour `if ... else ...`
```zig
if(a!=b){
    //code si la condition est vraie
}else{
    //code si la condition est fausse
}
```

### 3.4. Boucles
#### while
Zig utilise la condition habituelle du boucle `while`
```zig
while(i<100){
    [...]
}
```

#### for
Cependant, la condition pour `for` est différent
```zig
for(items)|item|{
    [...]
}
```
Les parenthèse après le `for` indique le tableau qu'on aimerait itérer. Les `|_|` indiquent les éléments du tableau qu'on aimerait capturer.  Il peut avoir un deuxième paramètre: `for(tab, 0..)|value, key|{}`.  Le deuxième paramètre indique l'index.  Dans les parenthèses, le deuxième paramètre indique quel index l'itération commence.

### 3.5. Fonctions
Pour déclarer une fonction, il faut écrire la syntax `fn` pour indiquer à Zig que c'est une fontion.  Toutes les fonctions sont privées par défaut.  Donc si vous écriver `fn fonction1() void{...}`, Zig le considère comme une fonction privée, seulement le fichier qui contient cette fonction peut l'utiliser.  Pour le rendre accessible à tous les fichiers, il faut mettre le mot clé `pub` au début de la déclaration de la fonction.  Cela rend les fonctions publiques et c'est possible de l'importer avec `@import`.<br>
Comme avec les variables, on déclare le type de la fonction à la fin.  Juste avant le `{`<br>
Exemple:
```zig
//Fichier 1 test.zig

//Fonction privé
fn multiplication(x:i32, y:i32) i32{
    [...]
}

//Fonction publique
pub fn division(x:i32, y:i32) i32{
    [...]
}
```
```zig
//Fichier 2 main.zig

const std = @import("std")
const math = @import("test.zig")

pub fn main() void{
    //const produit = math.multiplication(8, 8);  //Zig retournera une erreur de compilation, car main.zig n'a pas accès à la fonction multiplication
    const quotient = math.division(64, 8);
    std.debug.print("{d}", .{quotient});    //La fonction division retourne un 8, la valeur est sauvegarder dans quotient et la valeur est affiché dans le terminal par print()
}
```
Bien sûr, pour qu'une fonction retourne son résultat, on écrit `return`.

### 3.6. Tableaux
Pour déclarer un tableau, c'est comme d'habitude, mais avec une petite nouvelle touche
```zig
const a = [5]u8{'h','e','l','l','o'};   //Déclarer un tableau avec une taillé définit
const b = [_]u8{'w','o','r','l','d'};   //Déclare sans définir la taille
```

Pour savoir la taille d'un tableau avec la taille pas définit, on appelle `len`
```zig
const tab = [_]u8{'s','h','a','w','n'};
const length = tab.len;     //Retourne 5
```
C'est grâce aux tableaux qu'on peut faire un string
```zig
const chaine:[]const u8 = "string";
```

## 4. Comparaison avec C++
Comme si c'est un langage lié à C, c'est normal qu'il est comparé avec d'autres langages de programmation de systèmes.  On ne va pas comparer à toutes les langues.  On va plutôt le comparer à une langue de programmation qu'on est familier dans ce cours le C++.
### Comparaison
|Catégorie|Zig|C++|
|---|---|---|
|Simplicité|Un design minimaliste qui évite tous les caractèristiques complexe|A une plus grande nombre de caractéristiques|
|Niveau|Bas|Intermédiaire|
|Gestion mémoire|Créer tes propres allocateurs explicites|Contrôle total et gérer le cycle de vie via RAII de l'allocateurs|
|Transparence|Cache aucun flux de contrôle ni d'allocation|Utilise des mécanismes implicites et utilise des tas de mémoire derrière l'utilisateur|
|Utilisation|Est utilisé pour des tâches minimalistes|Est utilisé pour plusieurs projets complexes|
|Communauté|Restreinte|Massive|

En synthèse, Zig offre un programme qui n'a aucun caractèristique complexe et ne cache rien à ses utilisateurs.  Cependant, il n'est pas fait pour des mécanismes complexe, comme le contrôle total de l'allocateur, et donc n'est pas utilisé pour des grosses compagnies.


## Sources
Pour savoir plus de notions de Zig, visitez ses sources
- Wikipédia: https://en.wikipedia.org/wiki/Zig_(programming_language)
- Site officiel de Zig: https://ziglang.org/intro/
- Site de guide: https://zig.guide/
- Dev.to: https://dev.to/arshtechpro/zig-the-honest-systems-language-you-have-been-ignoring-45ei
- Learning Zig - Karl Seguin: https://www.openmymind.net/learning_zig/language_overview_1/
- Debugging Zig applications: https://pedropark99.github.io/zig-book/Chapters/02-debugging.html
- Zig Programming Language Reference: https://ziglang.org/documentation/master/