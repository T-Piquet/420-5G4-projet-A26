+++
title = "Atelier"
weight = 3
+++

## Une introduction pratique au Reverse Engineering logiciel

### Mise en situation
Afin de vous introduire de manière pratique au Reverse Engineering, nous allons "hack" une petite console de gestion. Elle affiche un menu de trois options (« Statut du système », « Aide » et « Quitter »), mais le programme cache un **mode administrateur** qui ne s'active qu'avec un code secret, à entrer **dès le tout début**. Si vous choisissez autre chose en premier, vous êtes enfermé dans le rôle d'utilisateur normal pour le reste de la session.

Puisque vous n'êtes pas en possession du code source, votre mission sera de comprendre comment débloquer ce mode. Sans jamais voir les internes du programme, nous allons retrouver le code secret, en analysant le fichier exécutable.

### Prérequis
- Notions de base en C (variables, boucles, fonctions, pointeurs)
- Un poste Linux (ou une machine virtuelle)
- [Ghidra](https://ghidra-sre.org/) (gratuit et open source)
- `gcc`, `file` et `strings` (paquet `binutils`)

### Le programme à analyser
Voici le code source du programme. Sans y prêter attention (c'est la réponse, après tout), enregistrez le dans un fichier au nom de `menu.c` dans le répertoire de votre choix:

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

{{% expand title="(divulgâchis) Explication du programme (révèle la réponse)" %}}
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
