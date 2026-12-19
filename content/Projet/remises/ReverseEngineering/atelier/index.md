+++
title = "Atelier"
weight = 3
+++

> [!INFO] **Durée estimée :** Environ 2 heures pour une personne débutante.

## Le Reverse Engineering Logiciel en Pratique

### Mise en situation

Afin de vous introduire de manière pratique au Reverse Engineering, nous allons "hack" une petite console de gestion. Elle affiche un menu de trois options (« Statut du système », « Aide » et « Quitter »), mais le programme cache un **mode administrateur** qui ne s'active qu'avec un code secret, à entrer **dès le tout début**. Si vous choisissez autre chose en premier, vous êtes enfermé dans le rôle d'utilisateur normal pour le reste de la session.

Puisque vous n'êtes pas en possession du code source, votre mission sera de comprendre comment débloquer ce mode. Sans jamais voir les internes du programme, nous allons retrouver le code secret, en analysant le fichier exécutable.

### Prérequis

- Notions de base en C (variables, boucles, fonctions, pointeurs)
- Un poste Linux (ou une machine virtuelle)
- [Ghidra](https://ghidra-sre.org/) (gratuit et open source)
- `gcc`, `file` et `strings` (paquet `binutils`)

> [!NOTE] **Avertissement.** Ce guide est écrit pour **Linux**. Les commandes (`gcc`, `file`, `strings`) et le format du programme (ELF) sont propres à ce système. Sur Windows ou macOS, il faudra adapter ces étapes (ou utiliser une machine virtuelle Linux).

### Le programme à analyser

Voici le code source du programme. Sans y prêter attention (c'est la réponse, après tout), enregistrez-le dans un fichier au nom de `menu.c` dans le répertoire de votre choix:

```c
#include <stdio.h>

int main(void)
{
    int type_utilisateur = 0;
    int premier = 1;
    int choix;

    printf("1) Statut  2) Aide  0) Quitter\n");

    while (scanf("%d", &choix) == 1) {
        /* Le tout premier choix decide du role pour toute la session. */
        if (premier) {
            premier = 0;
            if (choix == 4242) {
                type_utilisateur = 1;
                printf("Mode administrateur active!\n");
                continue;
            }
        }

        if (choix == 0)
            break;
        else if (choix == 1)
            printf("Statut : tout fonctionne normalement.\n");
        else if (choix == 2)
            printf("Aide : choisissez une option du menu.\n");
        else if (choix == 3 && type_utilisateur == 1)
            printf("Panneau admin : acces total au systeme.\n");
        else
            printf("Option inconnue.\n");
    }

    printf("Au revoir.\n");
    return 0;
}
```

{{% expand title="(Divulgâchis - révèle la réponse) Explication du programme" %}}
Le programme affiche un menu et lit les choix de l'utilisateur dans une boucle. Il garde en mémoire une variable `type_utilisateur`. Un type `0` désigne un utilisateur standard et `1`, un utilisateur administrateur.

Cependant, il y a un piège. L'application comporte un code secret et le **tout premier choix** décide du rôle pour le reste de la session.

Sans les privilèges administrateur, il est impossible d'accéder au panneau admin (l'option cachée 3). Le programme répond « Option inconnue », comme n'importe quel autre choix invalide.
{{% /expand %}}

### Compilation

On compile **sans optimisation** (`-O0`) pour que le pseudo-code reste lisible, et **sans symboles** (`-s`) pour simuler un programme réel dont on n'a pas les noms de fonctions.

```bash
gcc -O0 -s -o menu menu.c
```

Vérifiez que le programme fonctionne :

```bash
./menu
```

---

## Étape 1 - Premier contact avec le binaire

Avant de sortir Ghidra, il est important de tâter le terrain. Pour en savoir davantage sur notre fichier `menu`, nous allons commencer par les outils les plus simples.

### Commande 'file' (qu'est-ce que c'est comme fichier?)

La commande `file` regarde l'intérieur d'un fichier pour deviner de quel type il s'agit :

```bash
file menu
```

Vous devriez obtenir quelque chose comme :

```
menu: ELF 64-bit LSB pie executable, x86-64, ... dynamically linked, ... stripped
```

Ce que ça nous dit sur notre fichier :

- **ELF 64-bit** : c'est un exécutable Linux, en 64 bits.
- **x86-64** : il est fait pour les processeurs Intel/AMD. C'est important, parce que Ghidra a besoin de le savoir pour lire les instructions.
- **stripped** : les noms de fonctions et de variables ont été retirés à la compilation (c'est notre option `-s`). On ne verra donc pas de noms parlants dans Ghidra, seulement des noms génériques basés sur l'adresse (du genre `FUN_001011a9`).

### Commande 'strings' (Y a-t-il du texte lisible?)

La commande `strings` affiche toutes les suites de caractères lisibles qui se trouvent dans un binaire. C'est rapide, et ça donne souvent des indices.

```bash
strings menu
```

À travers le bruit de la sortie, on peut y reconnaître des morceaux familiers :

```
1) Statut  2) Aide  0) Quitter
Mode administrateur active!
Statut : tout fonctionne normalement.
Aide : choisissez une option du menu.
Panneau admin : acces total au systeme.
Option inconnue.
Au revoir.
```

Ce sont les chaînes de caractères de notre programme. Déjà, il est possible d'inférer plusieurs détails concernant notre application:

- Un "**Mode administrateur**" permettant potentiellement d'accéder à un "**Panneau admin**".
- Le programme traite des options. Certaines peuvent être invalides, d'où le message "**Option inconnue**".

_Et..._

- Notre **code secret** ne fait pas partie des chaînes de caractères.

Il est temps de passer à l'étape suivante, car `strings` ne nous dira jamais _comment_ le programme prend ses décisions. Pour ça, il nous faut lire sa logique.

---

## Étape 2 - Ghidra

Rendu open source en 2019 par la NSA ("National Security Agency" aux États-Unis), Ghidra est un outil de reverse engineering gratuit et open source. Il est capable de:

1. **Désassembler** un programme (transformer les octets en instructions machine)
2. **décompiler** (retrouver un pseudo-code C à partir de ces instructions).

Ce guide a été écrit avec la version `12.2` de Ghidra. L'interface pourrait légèrement varier si vous utilisez une version ultérieure, mais la méthode présentée reste la même.

### 0. Installation

L'installation de Ghidra peut être faite à partir du gestionnaire de paquets de votre distribution. (ex: `apt` pour Ubuntu, `pacman` pour Arch, etc.)

La page [GitHub](https://github.com/NationalSecurityAgency/ghidra#install) du projet offre également une façon d'installer le binaire du logiciel directement.

### 1. Lancer Ghidra

Selon votre installation, lancez Ghidra:

```bash
./ghidraRun
```

Ou...

```bash
ghidra
```

La première fois, Ghidra affiche une licence à accepter. Ensuite, vous devriez voir une page vide comme ceci:
![Ghidra Début](./ghidra_debut.png)

### 2. Créer un projet

Avant de commencer à importer le nécessaire, il faut créer un projet:

1. Menu **File > New Project...**
2. Choisissez **Non-Shared Project**, puis **Next**.
3. Choisissez un dossier et donnez un nom au projet (par exemple `atelier_re`), puis **Finish**.

{{% expand title="Étapes" %}}
1. Sélectionner le type de notre projet:
   ![Sélection du type de projet](./ghidra_creation_projet_1.png)

2. Choisir un répertoire:
   ![Choix du répertoire du projet](./ghidra_creation_projet_2.png)
{{% /expand %}}

### 3. Importer le fichier `menu`

1. Menu **File > Import File...**
2. Sélectionnez le fichier `menu` (le binaire compilé, pas `menu.c`!).
3. Ghidra détecte tout seul le **format** (ELF) et l'**architecture** (x86, 64 bits). C'est similaire à ce qu'on avait vu avec la commande `file`. Ne rien changer et cliquer sur **OK**.
4. Une fenêtre de résumé (_Import Results Summary_) s'affiche. Cliquez sur **OK**.
   ![Résultats de l'import du menu](./ghidra_import_menu.png)

Le fichier `menu` devrait maintenant apparaître dans votre projet.

### 4. Lancer l'analyse

1. Double-cliquez sur `menu` dans le gestionnaire de projet. Ça ouvre le **CodeBrowser**, la fenêtre principale de Ghidra.
2. Ghidra demande s'il doit analyser le fichier maintenant. Répondez **Yes**.
3. Une fenêtre d'options s'ouvre. Gardez les options par défaut et cliquez sur **Analyze**.

![Fenêtre d'analyse](./ghidra_analyse.png)

Le processus peut prendre quelque temps. Pendant l'analyse, Ghidra retrouve les fonctions, les chaînes de caractères et les liens entre les deux.

### 5. Un coup d'œil à la fenêtre

![Survol du Code Browser](./ghidra_code_browser.png)
À travers la panoplie de panneaux présentés par le CodeBrowser, nous allons nous concentrer sur ces trois :

- **Listing** (au centre) : les instructions en assembleur, ligne par ligne.
- **Decompile** (à droite) : le pseudo-code C, c'est la partie la plus utile pour nous.
- **Symbol Tree** (à gauche) : la liste des fonctions, des chaînes et des autres éléments trouvés.

---

## Étape 3 - Trouver le point d'entrée avec les références croisées

Notre programme compilé, revenons sur notre message de tout à l'heure : "Mode administrateur activé!". Le code qui gère la condition d'affichage de notre message se trouve forcément près de notre message dans la logique.

### 1. Retrouver notre chaîne de caractères

Dans le CodeBrowser, ouvrez le menu **Window > Defined Strings**. Ghidra affiche toutes les chaînes qu'il a trouvées dans le programme, avec leur adresse. C'est l'équivalent de `strings`, la commande que nous avons faite tout à l'heure.

Dans le champ de filtre en bas du panneau, tapez `administrateur`. Vous devriez y trouver votre chaîne de caractères, associée à son adresse.

```
00102027    "Mode administrateur active!"
```

![Ghidra - Fenêtre 'Defined Strings'](./ghidra_defined_strings.png)

> _Les adresses de votre fenêtre peuvent différer de la démonstration._

### 2. Aller à la chaîne

Double-cliquez sur la ligne. Le **Listing** se déplace à l'endroit où la chaîne est stockée dans le fichier. Remarquez que Ghidra lui a donné un nom (du genre `s_Mode_administrateur_active!_00102027`) et qu'il indique, juste au-dessus, une ligne qui commence par **XREF**.

### 3. Suivre la référence croisée (XREF)

Une **référence croisée** ("cross-reference", ou **XREF**) permet de savoir quelle partie du programme utilise cette donnée. Ici, la ligne XREF ressemble à ceci :
![Référence croisée](./ghidra_xref.png)

Concentrons-nous sur cet affichage : `XREF[2]` nous dit que la chaîne est utilisée à deux endroits, tous deux dans la fonction `FUN_00101159` (aux adresses `001011b0` et `001011b7`). Double-cliquez sur la première ligne : Ghidra saute directement dans le code qui utilise la chaîne.

Si, malgré l'avertissement, vous avez porté attention au code de tout à l'heure, peut-être que l'affichage de l'écran de décompilation commence à vous sembler familier...

## Étape 4 - Lire et nettoyer le pseudo-code

Grâce aux références croisées, nous commençons à avoir une idée des structures composant notre programme. Cependant, le code est encore obfusqué. Les noms de variables et de fonctions sont génériques.

Afin d'aider notre compréhension, nous allons lire chaque partie de la fonction et la nettoyer.

{{% expand title="Ghidra - Écran de décompilation" %}}
![Ghidra - Écran de décompilation](ghidra_ecran_decompile.png)
{{% /expand %}}

### 1. Renommer les variables

Le travail de Reverse Engineering est très complexe et demande beaucoup d'inférence entre les concepts du programme analysé. Dans l'optique de la démonstration, cette étape sera simplifiée.

| Variable       | Renommage          | Raisonnement                                                                              |
| -------------- | ------------------ | ----------------------------------------------------------------------------------------- |
| `FUN_00101159` | `main`             | Elle contient le puts du menu, la boucle et return 0.                                     |
| `local_1c`     | `choix`            | C'est la cible du `scanf()`. Il contient donc le choix de l'utilisateur.                  |
| `local_18`     | `type_utilisateur` | Il passe à 1 dans le bloc « Mode administrateur » et il est testé avant le panneau admin. |
| `local_14`     | `premier`          | Il est à 1 au départ et mis à 0 dans la condition.                                        |

> [!TIP] Pour renommer un élément dans le **Decompile** :
>
> 1. Cliquez sur son nom.
> 2. Appuyez sur la touche **L** (ou clic droit > **Rename Variable** / **Rename Function**).
> 3. Tapez le nouveau nom, puis **Entrée**.

Après le renommage, le pseudo-code devient beaucoup plus parlant :

```c
type_utilisateur = 0;
premier = 1;
puts("1) Statut  2) Aide  0) Quitter");
while (iVar1 = __isoc23_scanf(&DAT_001020d1,&choix), iVar1 == 1) {
  if ((premier == 0) || (premier = 0, choix != 0x1092)) {
    ...
```

### 2. Dévoiler le secret du programme

La ligne la plus intéressante est le `if` qui ouvre la boucle :

```c
if ((premier == 0) || (premier = 0, choix != 0x1092)) {
```

Comment lire la condition, de gauche à droite :

1. `premier == 0` : ce n'est **pas** le premier choix. Le `||` est alors déjà vrai et on entre directement dans le menu normal.
2. Sinon, c'est le premier choix. La virgule exécute deux choses à la suite : `premier = 0` (le premier tour est maintenant passé), puis la comparaison `choix != 0x1092`.
   - Si `choix` est **différent** de `0x1092`, on entre dans le menu normal (0, 1, 2, 3 ou « Option inconnue »).
   - Si `choix` est **égal** à `0x1092`, la condition est fausse et on tombe dans le `else` à la fin de la boucle :

```c
else {
  type_utilisateur = 1;
  puts("Mode administrateur active!");
}
```

Enfin! **Le secret est la valeur `0x1092`**. Cela explique aussi le piège de la mise en situation : une fois `premier` à `0`, la comparaison avec `0x1092` n'est plus jamais refaite. C'est un mécanisme de sécurité contre les essais multiples.

### 3. Convertir la valeur en décimal

Contrairement à un nombre décimal, `0x1092` est écrit en **hexadécimal** (préfixe `0x`). Il faut donc en déduire la valeur :

1. Dans le **Decompile**, faites un clic droit sur `0x1092`.
2. Choisissez **Set Equate...**. Ghidra propose la valeur dans plusieurs formats, dont le décimal.

![Ghidra - "Set Equate"](ghidra_set_equate.png)

> [!TIP] On peut aussi la convertir avec Python :
>
> ```bash
> python3 -c "print(0x1092)"
> ```

Le code secret est donc **4242**.

---

## Étape 5 - Faire craquer le menu

Suivant notre analyse, nous savons que le code `4242` active le mode administrateur **seulement** s'il est entré en premier, avant toute option. C'est du bon travail, mais maintenant on doit s'en assurer en exécutant le programme.

### 1. Le bon scénario

Lancez le programme, puis entrez `4242` en tout premier choix, suivi de `3` (l'option cachée) et de `0` pour quitter :

```bash
./menu
```

![Exécuter le programme en administrateur](execution_crack.png)

Le mode administrateur est activé et le panneau admin est accessible. Notre code secret est le bon!

### 2. Le contre-test

Pour confirmer que le secret ne fonctionne qu'au **tout premier choix**, relancez le programme et entrez une autre option avant `4242` :

```bash
./menu
```

![Exécuter le programme en administrateur](execution_crack_verif.png)

Le programme traite `4242` comme n'importe quelle option invalide, et le panneau admin reste inaccessible. C'est exactement ce que la variable `premier` laissait prévoir dans le pseudo-code.

---

## Conclusion

Sans jamais avoir lu le code source, nous avons retrouvé le code secret du programme. Maintenant, comparons le pseudo-code avec le vrai programme [`menu.c`](#le-programme-à-analyser):

| Statut        | Élément                           | Détail                                                                                                                                                      |
| ------------- | --------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Retrouvé**  | Structure, chaînes et secret      | La boucle, les `if`/`else`, les chaînes de caractères et la valeur du secret.                                                                               |
| **Perdu**     | Noms de fonctions et de variables | C'est nous qui les avons déduits.                                                                                                                           |
| **Reformulé** | La condition du premier choix     | `if (premier) { premier = 0; if (choix == 4242) ... }` a été réécrite par le compilateur et Ghidra en `(premier == 0) \|\| (premier = 0, choix != 0x1092)`. |

La décompilation ne redonne donc jamais le code d'origine, mais une version **équivalente en comportement**. C'est notre travail en tant que Reverse Engineer de savoir l'interpréter.

### Ce qu'il faut retenir

1. **Commencer simple** : `file` et `strings` donnent des indices en quelques secondes.
2. **Partir de ce qu'on connaît** : une chaîne de caractères et ses références croisées mènent directement au code intéressant.
3. **Renommer pour comprendre** : donner des noms parlants aux variables transforme un pseudo-code illisible en logique claire.
4. **Toujours vérifier** : une hypothèse n'est valide qu'une fois testée sur le programme réel.
