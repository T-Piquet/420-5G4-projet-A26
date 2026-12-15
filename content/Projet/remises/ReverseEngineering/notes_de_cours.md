+++
title = "Notes de cours"
weight = 2
+++

# Le Reverse Engineering

## 1. Qu'est-ce que le reverse engineering

Le reverse engineering, ou rétro-ingénierie en français, est une méthode qui tente
d'expliquer, par déduction et analyse systémique, comment un mécanisme, un dispositif, un
système ou un programme existant accomplit une tâche, sans connaissance précise de la
manière dont il fonctionne. Le reverse engineering s'applique notamment dans les domaines
de l'ingénierie mécanique, informatique, électronique, chimique, biologique et dans celui
du design.

## 2. Différence entre développement classique et reverse engineering

Dans du developpement logiciel classique, un developpeur écrit du code source de facon traditionnel que ce soit dans n'importe quel language comme du c ou du Java. Le code qu'il vien d'écrire sera ensuite compilé pour produire un programme éxecutable en binaire qui va pouvoir être exécuter par l'ordinateur. Au finale, le dévelloppeur connait parfaitement le fonctionnement de son programme puisqu'il a tout concu lui-même.

Dans le reverse engineering, c'est complètement le chemin inverse qui est fait. Il faut d'abord partir du binaire puisequ'on a pas accès au code source puis on va ensuite essayer de comprendre ce que fait le programme. Puisque le code est refait à partir du binaire, la compilation fait perdre énormément d'information comme les nom de variables, les commentaires et la structure du code, il est donc impossible de retrouver exactement le code original. On va plutot obtenir une interprétatie de ce qui est supposer être le code source.

Développement : code source → compilation → binaire
Reverse engineering : binaire → désassemblage / décompilation → compréhension

## 3. Utilité du reverse engineering

Il est utlise d'utiliser le reverse engineering dans plusieurs contexte différents d'informatiques:

**Analyse de malwares** : Il est utiliser en analyse de malware lorsqu'un virus ou ranconlogiciel est décourvert et que les chercheurs en sécurité doivent analyser le ninaire pour comprendre ce que fait le programme, comment il se propage et comment l'arrêter.

**Recherche de vulnérabilités** : Il est utilisé en recherche de vulnérabilité par les experts en sécurité qui analysent les logiciels pour trouver des failles et les corriger avant que des pirates ne les exploitent.

**Interopérabilité** : Il est utilisé pour l'interopérabilité afin que les logiciels qui communiquent avec d'autres ou qui doivent lire les fichiers, puissse comprendre un format ou un protocole non documenter. C'est comme ca que LibreOffice peut ouvrir des fichiers Word.

**Maintenance de vieux logiciels** : Il est utilisé pour la maintenance de vieux logiciel dont l'entreprise qui l'utilise n'a plus accès a son code source parce qu'il a été perdu ou encore parce que le fournisseur n'existe plus. Ca permet de corriger ces programmes ou de les migrers vers une technologie plus récente.

**Jeux vidéo et émulateurs** : Il est utilisé pour les jeux vidéos et émulateurs afin que les créateurs de mods analysent les jeux pour les modifers. Les émulateurs reproduisent le fonctionnement de vielles console en étudiant leur matériels et leur logiciel.

## 4. Le processus du code source jusqu'au binaire

Pour comprendre le reverse engineering, il faut comprendre le processus de créaion d'un programme. Un développeur écrit le code source dans un language qui est lisible par un humain. Ce code est ensuite transformer en code binaire pour être exécuter par un ordinateur.

Pour un language comme le c ou le c++, le processus se fait en plusieurs étapes. En premier, le compilateur traduit le code source en assembleur qui est un language de bas niveau et composer d'instructions simples. Ensuite, l'asssembleur est converti en code machine qui du code binaire que le processeur exécute directement. Finalement, on obtient un fichier binaire.

Pendant ce processus, plusieurs informations comme les nom de variables, les commentaires et les noms de fonctions, sont perdus. Le compilateur peut réorganiser le code pour l'optimiser. La perte d'information est en grande partie ce qui rend le reverse engineering difficile.

Pour les language comme le Java, le C# (.NET) ou le Python, c'est un peu différent. Ils sont compiler en bytecode qui est un format intermédiaire exécuté par une machine virtuelle (JVVM pour Java et CLR pour .NET). Le bytecode conserve beaucoup plus d'informations comme les noms de classe ou encore les noms de méthodes. Il rend donc la décompilation plus facile grâce aux informations en plus. Il y a des outils comme jadx ou ILSpy qui sont capables de reproduire un code qui va être presque identique à celui d'origine.

Code source (C) → Compilateur → Assembleur → Code machine (binaire)
Code source (Java) → Compilateur → Bytecode → Machine virtuelle

## 5. Analyse statique et dynamique

Il y a deux approches principales pour analyser un programme.

**L'analyse statique** consiste à étudier le programme sans l'éxecuter. On utilise un désassembleur qui convertit le code machine en instructions assembleur lisibles pour nous et on utilise un décompilateur qui tente de reconstruire un code qui ressemble à du C. Avec ca, on peut parcourir les fonctions, repérer les chaines de caractère et comprendre la logique générale d'un programme. L'avantage de l'analyse statique c'est qu'on peut analyser tout le code, même ceux qui sont moins executer. Aussi, c'est plus sécuritaire parce qu'on a jamais à lancer le programme, ce qui sert énormément lors de l'analyse d'un malware.

**L'analyse dynamique** consiste à exécuter le prigramme et à observer ce qu'il fait. On utilise un débogueur qui permet de mettre en pause le programme en utilisant des points d'arrêt à des endroit précis, d'éxecuter les instructions une par une et de voir le contenu de la mémoire et du registres. Aussi, on peut surveiller les fichier ouvert ou les connexions du réseau. L'avantage de l'analyse dynamique, c'est qu'on peut voir les vraies valeurs utililsé pendant l'exécution, ce qui rend le travaille plus simple à comparer de juste deviner les valeurs.

Généralement, les deux sont utilisé : l'analyse staitque va nous donner une vue d'ensemble et l'analyse dynamique va nous confirmer ce qu'on a compris.

## 6. Installation de Ghidra

Ghidra est un outils de reverse engineering gratuit et open source, développé par la NSA. Il n'a pas d'installateur classique, il faut télécharger un fichier zip, l'extraire puis lancer directement le programme.

### Prérequis

- **JDK 25 (64 bits)** : A partir de la version 12.2, l'utilisation de Ghidra demande au minimum Java 25. Les version 12.1 et moins fonctionnaient avec un JDK 21, donc plusieurs anciens tutoriels ne sont plus a jour.
- Un **JDK complet**, pas seulement un JRE.
- Distributions gratuites recommandées: Eclipse Temurin (Adoptium) ou Amazon Corretto.
- Python 3 (optionnel) : seulement pour le débogueur et PyGhidra.

### Étapes

1. Installer le JDK 25 et vérifier la version dans un terminal

```bash
java -version
```

2. Aller sur la page _Release_ du dépôt Github de Ghidra et télécharger le fichier `ghidra_<version>_PUBLIC_<date>.zip` dans la section Assets. **Il ne faut pas prendre les fichiers « Source code »**.
   https://github.com/NationalSecurityAgency/ghidra/releases

[Ajouter capture d ecran 1]

3. Extraire le zip dans un dossier. \*\*Il ne faut pas l'extraire par-dessu une ancienne installation de Ghidra

4. Lancer Ghidra:
   - Windows: Faire un double clic sur `ghidraRun.bat`
   - Linux / macOS : `./ghidraRun`

5. Lors du premier lancement, accepter la licence. Si Ghidra ne trouve pas Java, il demande le chemin du JDK.
   [Capture2]

Ces deux pages devraient ouvrir

[Capture3]

## 7. Premiers tests

Ghidra fonctionne par projets : un projet peut contenir plusieurs fichiers binaires à analyser, par exemple un exécutable et ses bibliothèques.

### Créer un programme de test

Comme premier test, le plus simple est de compiler un petit programme en C qu'on connaît déjà. Comme ça, on peut comparer ce que Ghidra retrouve avec le code d'origine.

1. Ouvrir VS Code, puis créer un nouveau dossier par exemple: ghidra-tests, puis créer un nouveau ficher hello.c

2. Copiez le code ci-dessou dans le nouveau fichier créer

```c
// hello.c
#include <stdio.h>

int main() {
    int nombre = 42;
    printf("Bonjour, le nombre est %d\n", nombre);
    return 0;
}
```

3. Dans un terminal wsl, exécuter cette commande pour exécuter le petit programme

```bash
gcc hello.c -o hello
```

Ca devrait avoir créer un nouveau fichier a coté de hello.c

### Créer un projet et importer le fichier

1. Dans Ghidra, dans la fenetre principale, aller dasn **File -> New Project -> Non-Shared Project**. Donner un nom au projet et choisissez un dossier.
2. Importer le binaire de hello.c en cliquant sur **File -> Import File**
3. Ghidra détecte automatiquement le format (ELF pour Linux, PE pour un ` .exe` Windows), l'architecture du processeur et le compilateur. Pour un premier test, on garde les valeurs par défaut.

### Lancer l'analyse automatique

1. Double-cliquer sur le fichier importé, il va s'ouvrir dans le CodeBrowser, l c'est l'outil principale de ghidra.
2. Ghidra propose d'analyser le fichier : répondre **Yes** et garder les options par défaut.
3. La progression s'affiche en bas à droite. Un petit programme prend quelques secondes, un gros peut prendre plusieurs minutes.

Si on a refusé l'analyse, on peut la relancer avec **Analysis -> Auto Analyze**.

### Les fenêtres du CodeBrowser

| Fenêtre                 | Rôle                                             |
| ----------------------- | ------------------------------------------------ |
| **Program Trees**       | Les sections du fichier (`.text`, `.data`, etc.) |
| **Symbol Tree**         | Les fonctions, les imports et les exports        |
| **Listing** (centre)    | Le code désassemblé, en assembleur               |
| **Decompiler** (droite) | Le code reconstruit en pseudo-C                  |
| **Data Type Manager**   | Les types de données (structures, etc.)          |

La plupart du temps, on travaille avec le **Listing** et le **Decompiler**. Quand on clique sur une ligne dans l'un, la partie correspondante est surlignée dans l'autre.

### Trouver la fonction `main`

Dans le **Symbol Tree**, ouvrir **Functions** et double-cliquer sur `main`. Dans le Decompiler, on retrouve à peu près notre code : l'appel à `printf`, la valeur `42` et le texte. Par contre, le nom de la variable `nombre` est perdu : Ghidra lui donne un nom générique comme `local_c`.

### Premières actions utiles

- **Renommer** une variable ou une fonction : sélectionner le nom puis appuyer sur `L`.
- **Voir les chaînes de caractères** : **Search -> For Strings**. Très utile pour repérer rapidement ce que fait un programme.
- **Voir où une fonction ou une donnée est utilisée** (références croisées) : clic droit -> **References -> Show References to**.
- **Ajouter un commentaire** : touche `;` dans le Listing.

## 8. Commandes et outils usuels

<<<<<<< HEAD
Voici quelques commandes linux qui nous donnent beaucoup d'information sur un binaire

### Commandes Linux

| Commande           | Utilité                                                                                                               |
| ------------------ | --------------------------------------------------------------------------------------------------------------------- |
| `file hello`       | Indique le type de fichier (ELF, PE…), l'architecture (32 ou 64 bits) et si les symboles ont été retirés (_stripped_) |
| `strings hello`    | Affiche le texte lisible dans le binaire : messages, chemins, URL, parfois des mots de passe                          |
| `nm hello`         | Liste les symboles (noms de fonctions et de variables), s'ils n'ont pas été retirés                                   |
| `readelf -h hello` | Affiche l'en-tête et la structure d'un fichier ELF                                                                    |
| `objdump -d hello` | Désassemble le code : affiche les instructions en assembleur                                                          |
| `ltrace ./hello`   | Exécute le programme et affiche les appels aux bibliothèques (ex. `printf`, `strcmp`)                                 |
| `strace ./hello`   | Exécute le programme et affiche les appels système (fichiers ouverts, réseau…)                                        |
| `gdb ./hello`      | Débogueur : permet de mettre des points d'arrêt et de suivre l'exécution pas à pas                                    |

`file`, `strings`, `nm`, `readelf` et `objdump` font de l'**analyse statique**. `ltrace`, `strace` et `gdb` exécutent le programme, donc ils font de l'**analyse dynamique**. Il ne faut jamais les utiliser sur un programme suspect en dehors d'une machine virtuelle.

Exemple avec notre programme `hello` :

```bash
file hello
strings hello | grep Bonjour
ltrace ./hello
```

### Outils plus complets

- **Ghidra** : désassembleur et décompilateur gratuit de la NSA (voir sections 6 et 7).
- **IDA Pro** : l'outil commercial de référence. Il existe une version gratuite plus limitée.
- **Binary Ninja** : alternative commerciale, plus moderne.
- **Radare2 / Cutter** : outil open source en ligne de commande ; Cutter est son interface graphique.
- **x64dbg** : débogueur gratuit pour les programmes Windows.
- **jadx** (Java/Android) et **ILSpy** (.NET) : décompilateurs pour les langages compilés en bytecode.

## 9. Les protections contre le reverse engineering

Étant donné que le reverse engineering permet de comprendre ou de modifier un programme, les développeur utilisent plusieurs techniques pour le rendre plus difficile. Il n'en existe pas qui rend impossible le reverse engineering, sa va seulement rendre l'analyse plus lente et plus couteuse.

### Retirer les symboles (_stripping_)

On enlève du binaire les noms de fonctions et de variables. C'est la protection la plus simple :

```bash
strip hello
file hello   # affiche maintenant "stripped"
```

Si on ouvre ce binaire dans Ghidra, la fonction `main` n'a plus de nom : elle s'appelle quelque chose comme `FUN_00101139`.

### L'obfuscation

On transforme le code pour qu'il soit très difficile à lire, sans changer ce qu'il fait. Par exemple : renommer toutes les variables en `a`, `b`, `c`, ajouter du code inutile, compliquer les conditions ou chiffrer les chaînes de caractères. C'est très utilisé en Java, en .NET et en JavaScript (ex. ProGuard pour Android).

### Le packing

Un _packer_ compresse ou chiffre le programme. Le vrai code est décompressé en mémoire seulement au moment de l'exécution. En analyse statique, on ne voit donc presque rien d'utile. UPX est un packer connu ; beaucoup de malwares en utilisent.

### L'anti-débogage

Le programme vérifie s'il est en train d'être débogué (par exemple avec `IsDebuggerPresent` sur Windows ou `ptrace` sur Linux). Si oui, il s'arrête ou change de comportement.

### L'anti-VM

Le programme détecte s'il roule dans une machine virtuelle et refuse de s'exécuter. Les malwares font souvent ça, parce que les analystes travaillent dans des VM.

### Garder la logique importante sur un serveur

La protectin la plus efficace c'est de ne pas mettre le code sensible dans le programme du client. Par exempl, une validation de liscence faite sur un serveur ne peut pas etre lue dans le binaire

=======

## 9. Les protections contre le reverse engineering

> > > > > > > cbfbdb5 (Test d'utilisation de Ghidra)

> > > > > > > cbfbdb5 (Test d'utilisation de Ghidra)

## 10. Reverse engineering et IA

Depuis l'arrivée de l'IA, le reverse engineering est devenu plus rapide et plus accessible.
Auparavant, il fallait analyser le code manuellement, ce qui pouvait prendre des jours, voire
des semaines, et demandait beaucoup d'expertise. Aujourd'hui, l'IA peut expliquer des
fonctions, renommer des variables et même se connecter à des outils d'analyse comme Ghidra
ou IDA Pro. Certaines analyses qui prenaient plusieurs jours se font maintenant en quelques
heures.

## 11. Conclusion

<<<<<<< HEAD
Le reverse engineering consiste à comprendre un programme sans avoir son code source. Comme la compilation fait perdre beaucoup d'information, il faut reconstruire la logique à partir du binaire. On combine l'analyse statique (lire le code avec Ghidra, `strings`, `objdump`) et l'analyse dynamique (l'exécuter avec `gdb`, `ltrace`, `strace`).

C'est une compétence essentielle en cybersécurité : elle sert à analyser des malwares, à trouver des vulnérabilités et à comprendre des logiciels sans documentation. Les protections comme l'obfuscation et le packing la rendent plus difficile, mais pas impossible. Avec l'IA, elle devient plus rapide et plus accessible. Il faut cependant toujours respecter les lois et les licences des logiciels qu'on analyse.

=======

> > > > > > > cbfbdb5 (Test d'utilisation de Ghidra)

<<<<<<< HEAD
Le reverse engineering consiste à comprendre un programme sans avoir son code source. Comme la compilation fait perdre beaucoup d'information, il faut reconstruire la logique à partir du binaire. On combine l'analyse statique (lire le code avec Ghidra, `strings`, `objdump`) et l'analyse dynamique (l'exécuter avec `gdb`, `ltrace`, `strace`).

C'est une compétence essentielle en cybersécurité : elle sert à analyser des malwares, à trouver des vulnérabilités et à comprendre des logiciels sans documentation. Les protections comme l'obfuscation et le packing la rendent plus difficile, mais pas impossible. Avec l'IA, elle devient plus rapide et plus accessible. Il faut cependant toujours respecter les lois et les licences des logiciels qu'on analyse.

=======

> > > > > > > cbfbdb5 (Test d'utilisation de Ghidra)

## 12. Sources

- https://fr.wikipedia.org/wiki/R%C3%A9tro-ing%C3%A9nierie
- https://csi.ift.ulaval.ca/posts/reverse_engineering/
- https://kaizen-solutions.net/kaizen-insights/articles-et-conseils-de-nos-experts/comprendre-et-utiliser-le-reverse-engineering/
