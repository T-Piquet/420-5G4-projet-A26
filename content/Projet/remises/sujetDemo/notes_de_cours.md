+++
title = "Notes de cours"
weight = 2
+++

## Introduction

En développement logiciel, on passe la plupart de son temps à coder, à monter des API ou à choisir le bon framework sans trop se soucier de ce qui se passe tout en bas de la pile, sur le processeur (CPU). Pourtant, deux programmes qui font exactement la même chose sur papier peuvent avoir des vitesses d'exécution complètement différentes, juste à cause de la façon dont ils interagissent avec le matériel et la mémoire.

Comprendre comment fonctionne un CPU, ce n'est pas juste pour les ingénieurs en électronique : c'est un atout concret en développement pour écrire du code plus performant.

Dans ces notes de cours, on va d'abord revenir brièvement sur l'origine des premiers microprocesseurs et faire le tour des grandes familles actuelles (x86-64 (AMD), ARM et RISC-V). Ensuite, on verra comment les principales composantes internes d'un CPU interagissent entre elles, avant d'approfondir le cœur du sujet : la gestion de la mémoire, la hiérarchie des caches et les politiques d'écriture. À la fin de ta lecture, tu auras toutes les connaissances pour faire l'atelier sur les CPUs.

---

## 1. Un peu d'histoire

Avant d'entrer dans le vif du sujet, ça vaut la peine de revenir un peu sur l'arrivée des microprocesseurs, parce que comprendre pourquoi ils ont été inventés aide vraiment à saisir comment ils fonctionnent aujourd'hui.

Le grand tournant des CPUs arrive le 15 novembre 1971, quand Intel lance l'Intel 4004, considéré comme le tout premier microprocesseur grand public, même si l'idée existait déjà depuis la fin des années 1960 avec le projet militaire MP944 de l'avion de chasse F-14 Tomcat (achevé en 1970) et le TMS 1000 de Texas Instruments (sorti en 1974).

Tout ça s'est passé dans la Silicon Valley, en Californie, chez Intel, mais l'idée est en fait venue du Japon : le fabricant de calculatrices Busicom avait commandé 12 puces spécialisées différentes pour sa nouvelle gamme de bureau. Trouvant cette approche beaucoup trop complexe et coûteuse, l'ingénieur Marcian Ted Hoff a proposé une idée toute simple mais révolutionnaire : remplacer ces 12 puces dédiées par une seule puce générique et programmable qui s'adapte au logiciel qu'on charge en mémoire.

Grâce aux progrès de la miniaturisation sur silicium (la technologie LSI, pour *Large-Scale Integration*), l'équipe menée par Federico Faggin, Ted Hoff, Stanley Mazor et Masatoshi Shima a réussi l'exploit de faire rentrer 2 300 transistors sur un carré de 12 mm², qu'on appelle aujourd'hui un microprocesseur. Ce processeur 4 bits tournait à environ 740 kHz, des statistiques qui semblent minuscules de nos jours, mais c'est ce qui a donné ses débuts à la micro-informatique moderne.

---

## 2. Grandes familles et marques des CPUs

Quand on compile du code, on ne le traduit pas dans un binaire universel, mais dans un « dialecte » propre à une famille de puces : l'**ISA** (*Instruction Set Architecture*), le contrat entre le logiciel et le matériel. Trois grandes familles dominent aujourd'hui :

### x86-64 : Intel et AMD

Née en 1978 avec l'Intel 8086, l'architecture x86 repose sur une approche **CISC** : des instructions de taille variable qui font beaucoup de travail d'un coup. Aujourd'hui, cette complexité oblige les puces modernes à traduire les instructions en opérations internes plus simples. Intel (gammes Core, Xeon) et AMD (Ryzen, EPYC) se partagent ce marché dominant sur PC et serveurs. Après l'échec d'Itanium (non rétrocompatible), AMD a résolu la limite des 8 registres d'origine en 2003 avec AMD64, passant à 16 registres polyvalents tout en gardant la compatibilité avec les vieux logiciels.

### ARM

Apparue dans les années 1980 chez Acorn, ARM suit la philosophie **RISC** : des instructions simples et régulières, faciles à décoder et à exécuter en pipeline. Ce design réduit le nombre de transistors et la chaleur dégagée, offrant une efficacité énergétique idéale pour le mobile. ARM vend des licences à des fabricants comme Apple (puces M1 à M4), Qualcomm (Snapdragon/Android) ou Samsung. Propulsée par l'iPhone, l'approche hybride big.LITTLE et la puce M1, elle équipe aujourd'hui téléphones, tablettes, portables et serveurs infonuagiques.

### RISC-V

Développée en 2010 à Berkeley, RISC-V est une architecture RISC **open source** et gratuite, sans redevance de licence. Elle fonctionne comme des Lego : un petit noyau d'instructions de base auquel on ajoute uniquement les extensions nécessaires, du simple capteur au processeur de serveur. Déjà adoptée par des géants comme Google (puce de sécurité OpenTitan), Qualcomm et Nvidia (GPU Blackwell), elle gagne vite du terrain en recherche et en éducation. C'est d'ailleurs sur RISC-V que nous travaillerons dans l'atelier Ripes. 

---

## 3. Composantes d'un CPU et leurs liens

Un processeur reçoit des instructions provenant de la mémoire vive (RAM) ou du stockage, qui circulent jusqu'à lui via des canaux de communication appelés **bus**. Pour exécuter ces instructions en continu selon le cycle d'instruction, plusieurs composantes internes travaillent ensemble à l'intérieur de chaque cœur.

![Composantes d'un CPU](../../../../static/images/image_notes_1.png)

### Unité de commande (Control Unit) et décodeur d'instructions

L'unité de commande (ou de contrôle) est chargée de gérer les instructions et de coordonner le flux de données entre le processeur et le reste de l'ordinateur. Elle intègre un **décodeur d'instructions**, qui interprète chaque instruction reçue et la convertit en micro-opérations envoyées aux autres composantes du CPU.

### ALU (Arithmetic Logic Unit)

L'unité arithmétique et logique exécute les calculs de base (additions, soustractions, multiplications, divisions), les comparaisons et les opérations logiques (AND, OR, NOT, XOR) sur les données qu'elle récupère dans les registres. Elle agit selon les instructions reçues de l'unité de commande, puis renvoie le résultat dans un registre.

### Banc de registres (Register File), LSU et Cache L1

Les registres sont des zones de mémoire à très haute vitesse (de 32 ou 64 bits sur les ordinateurs modernes) qui stockent les données en cours de traitement. Parmi les principaux, on retrouve :

- **PC (Program Counter)** : l'adresse de la prochaine instruction à traiter.
- **MAR** : l'adresse de l'instruction ou de la donnée en cours d'exécution.
- **CIR** : l'instruction actuellement décodée et exécutée.
- **MDR (ou MBR)** : les données échangées avec la mémoire.
- **ACC (Accumulateur)** : le résultat des opérations de l'ALU.

![Registres du CPU](../../../../static/images/image_notes_2.png)

Les transferts de données entre le CPU et la mémoire externe sont orchestrés via les bus (et gérés par l'unité de chargement/stockage, ou *Load/Store Unit*). Pour éviter de devoir constamment attendre la RAM, le CPU interroge d'abord le **cache L1** (niveau 1), la mémoire la plus proche du cœur et la plus rapide. Généralement d'une taille d'environ 64 Ko par cœur, il est divisé en deux parties : le cache d'instructions (L1i) et le cache de données (L1d).

### Cache L2 (et L3) et MMU

Si une donnée ou une instruction ne tient pas dans le cache L1, le processeur se tourne vers le **cache L2** (typiquement de 250 Ko à 32 Mo), un peu moins rapide que le L1 mais bien plus rapide que la RAM. S'ajoute souvent un **cache L3** (4 Mo à 50 Mo), partagé entre tous les cœurs.

En parallèle, la **MMU** (*Memory Management Unit*) assure la traduction des adresses virtuelles en adresses physiques et la protection mémoire entre les programmes.

### Horloge (Clock) et synchronisation

Enfin, toutes les opérations internes du CPU sont rythmées par une horloge qui génère des impulsions régulières. Sa fréquence, mesurée en gigahertz (GHz), indique le nombre de milliards de cycles que le processeur peut effectuer par seconde. Sur les processeurs modernes, le **pipeline** (exécution de plusieurs cycles en parallèle) et le multitâche matériel (Hyper-Threading chez Intel, SMT chez AMD) permettent d'exploiter encore mieux chaque cœur.

![Pipeline du CPU](../../../../static/images/image_notes_3.png)

Voici les 5 étapes classiques (*stages*) d'un pipeline RISC (comme celui du processeur 5-stage dans Ripes) :

1. **IF, Instruction Fetch (lecture de l'instruction)** : le CPU récupère la prochaine instruction en mémoire à l'adresse indiquée par le Program Counter (PC).
2. **ID, Instruction Decode (décodage)** : l'instruction est décodée pour identifier l'opération à faire et lire les valeurs nécessaires dans le banc de registres (*Register File*).
3. **EX, Execute (exécution)** : l'ALU effectue le calcul arithmétique, logique ou calcule l'adresse mémoire cible.
4. **MEM, Memory Access (accès mémoire)** : si l'instruction est une lecture (*load*) ou une écriture (*store*), le CPU accède à la mémoire de données (cache / RAM).
5. **WB, Write Back (écriture du résultat)** : le résultat final (provenant de l'ALU ou de la mémoire) est réécrit dans le registre de destination.

Comme le montre la grille du bas, dès qu'une instruction passe à l'étape suivante, une nouvelle instruction entre dans le pipeline, ce qui permet d'exécuter plusieurs étapes en parallèle à chaque cycle d'horloge.

---

## 4. Gestion de la mémoire dans un CPU

Si les processeurs modernes exécutent des milliards d'opérations par seconde, leur principal problème n'est généralement pas leur puissance de calcul, mais le temps qu'ils passent à attendre les données. Aller chercher une information dans la mémoire vive (RAM) peut prendre des centaines de cycles d'horloge, durant lesquels le cœur du processeur reste inactif. Pour contourner ce temps d'attente, les architectures modernes reposent sur trois piliers : une hiérarchie mémoire à plusieurs niveaux, l'exploitation du principe de localité et des politiques d'écriture adaptées.

![Gestion de la mémoire](../../../../static/images/image_notes_4.png)

### 4.1 Hiérarchie mémoire

Il est techniquement impossible de fabriquer une seule mémoire qui soit à la fois immense, ultra-rapide et peu coûteuse. Les CPU organisent donc la mémoire sous forme de pyramide afin d'équilibrer vitesse, capacité et coût :

![Pyramide de la hiérarchie mémoire](../../../../static/images/image_notes_5.png)

- **Registres** : situés directement dans le cœur du processeur, ils offrent un accès quasi instantané, mais leur capacité se limite à quelques emplacements mémoire.
- **Cache L1** : le plus proche de chaque cœur et le plus rapide (latence de seulement quelques cycles). Il est divisé en deux zones spécialisées : L1i pour les instructions et L1d pour les données, avec une taille de base de 16 Ko à 128 Ko par cœur.
- **Cache L2** : généralement unifié (il contient à la fois des données et des instructions) et dédié à un seul cœur. Sa capacité varie de 256 Ko à 2 Mo par cœur, pour une latence de 4 à 10 cycles.
- **Cache L3** : partagé entre tous les cœurs du processeur, il s'étend souvent de 2 Mo à 32 Mo (voire davantage sur certaines puces AMD ou Apple), avec une latence de 10 à 40 cycles. Il sert à la fois de dernier mur de sécurité avant la RAM et de pont rapide pour échanger des données entre cœurs.
- **Mémoire vive (RAM) et stockage (SSD/HDD)** : beaucoup plus vastes et économiques au gigaoctet, mais beaucoup plus lents.

Lorsqu'un cœur demande une donnée, il commence toujours par interroger le cache L1. Si l'adresse s'y trouve, c'est un **succès de cache** (*cache hit*) et la valeur est transmise aussitôt. Sinon, c'est un **défaut de cache** (*cache miss*) : la recherche descend au L2, puis au L3, et enfin jusqu'à la RAM. Une fois la donnée récupérée, elle est recopiée dans les niveaux supérieurs afin d'être prête pour les prochains accès.

Les fabricants choisissent comment les données cohabitent entre ces niveaux grâce aux **politiques d'inclusion** :

- dans une hiérarchie **inclusive**, tout ce qui se trouve en L1 est aussi présent en L2/L3 ;
- dans une hiérarchie **exclusive**, un bloc n'existe que dans un seul niveau à la fois ;
- dans une approche **hybride** (NINE, *Non-Inclusive Non-Exclusive*), aucune règle stricte n'est imposée.

### 4.2 Principe de localité : temporelle et spatiale

Un cache ne représente qu'une minuscule fraction de la taille de la RAM. S'il réussit quand même à répondre à la majorité des requêtes du processeur, c'est parce que les programmes n'accèdent pas à la mémoire de façon aléatoire : ils respectent le **principe de localité**, qui se décline en deux branches clés.

#### Localité temporelle

La localité temporelle (localité dans le temps) signifie qu'une donnée consultée à un instant donné a de très fortes chances d'être réutilisée peu de temps après. C'est le cas d'un compteur de boucle, d'une variable de cumul ou, dans un jeu vidéo, de la position d'un personnage recalculée 60 fois par seconde. En conservant ces données stockées dans le cache, le CPU évite des allers-retours répétés et coûteux vers la RAM.

![Localité temporelle](../../../../static/images/image_notes_6.png)

#### Localité spatiale

La localité spatiale (localité dans l'espace) signifie que si un programme lit une adresse mémoire, il va probablement lire les adresses voisines dans les cycles suivants, comme les éléments consécutifs d'un tableau. Pour tirer parti de cette habitude, le cache ne transfère jamais un octet isolé depuis la RAM : il déplace des blocs contigus complets appelés **lignes de cache** (*cache lines*), généralement de 64 octets. De cette façon, dès le premier accès au début d'un tableau, les éléments adjacents sont déjà chargés dans le cache.

![Localité spatiale](../../../../static/images/image_notes_7.png)

#### Impact concret sur la performance du code

Ces deux principes expliquent pourquoi deux algorithmes effectuant exactement le même calcul peuvent afficher des performances très différentes :

- **Parcours de matrice (lignes vs colonnes)** : par exemple, en C ou C++, une matrice est stockée en mémoire ligne par ligne (*row-major*). Une ligne de cache de 64 octets peut contenir 8 nombres `double`. Une boucle qui parcourt la matrice par ligne subit 1 miss sur le premier élément, puis enchaîne 7 hits rapides, atteignant 87,5 % de hit rate sans trop d'effort. À l'inverse, une boucle qui parcourt par colonne saute d'une ligne mémoire à l'autre à chaque itération : chaque lecture touche une nouvelle ligne de cache, ce qui peut provoquer un miss presque systématique et rendre l'exécution jusqu'à 10 fois plus lente. Inverser l'ordre des boucles suffit souvent à corriger le problème dans un code.

  ![Parcours de matrice](../../../../static/images/image_notes_8.png)

- **Organisation des données en mémoire** : les tableaux contigus exploitent idéalement la localité spatiale, contrairement aux listes chaînées ou aux objets éparpillés sur le tas (*heap*). C'est pourquoi les moteurs de jeux modernes privilégient une conception orientée données (*Data-Oriented Design*, comme les systèmes ECS - *Entity Component System*), regroupant par exemple toutes les positions dans un même bloc continu afin de maximiser les cache hits.

  ![Data-Oriented Design](../../../../static/images/image_notes_9.png)

### 4.3 Politiques d'écriture

Tant que le CPU ne fait que lire, la gestion du cache reste simple. En revanche, écrire une nouvelle valeur introduit un problème de cohérence : si la donnée est modifiée dans le cache sans être immédiatement mise à jour en RAM, la mémoire principale conserve une ancienne valeur obsolète. Dans un processeur multicœur, un autre cœur risquerait alors de lire une donnée périmée. Les caches résolvent ce problème en combinant deux règles : une pour le *Hit* en écriture et une pour le *Miss* en écriture.

#### En cas de Hit en écriture

- **Write-Through (écriture immédiate)** : toute écriture dans le cache est aussitôt propagée vers les niveaux inférieurs et la RAM. La mémoire reste constamment synchronisée, ce qui simplifie le matériel, mais ralentit les écritures et alourdit le trafic sur le bus mémoire.
- **Write-Back (écriture différée)** : la modification se fait uniquement dans le cache, et le contrôleur passe le **bit Dirty** de la ligne à 1. Ce bit de contrôle sert simplement de flag pour indiquer que la donnée présente dans le cache a été modifiée et ne correspond plus à la version stockée en RAM (0 = identique à la RAM, 1 = modifiée). Tant que la ligne reste dans le cache, plusieurs écritures peuvent s'y enchaîner sans toucher à la RAM. Ce n'est que lorsque la ligne doit être évincée que le contrôleur vérifie ce bit : s'il vaut 1, il recopie alors les données modifiées vers la mémoire principale (*writeback*) avant de le remettre à 0.

#### En cas de Miss en écriture

- **Write-Allocate** : le cache alloue une ligne, charge le bloc depuis la RAM, puis y effectue l'écriture. C'est très rentable si la donnée est réutilisée rapidement, mais cela peut causer une **pollution du cache** (évincer des données utiles pour une donnée qui ne sera plus relue).
- **No-Write-Allocate** : l'écriture contourne le cache et part directement vers le niveau inférieur ou la RAM. Cela évite la pollution du cache, mais entraînera un miss si le programme relit cette adresse peu après.

![Politiques d'écriture](../../../../static/images/image_notes_10.png)

---

## Conclusion

Au fil du temps, le processeur a toujours visé le même objectif : exécuter les instructions le plus vite possible tout en consommant moins d'énergie. Si les composantes internes du cœur assurent les calculs, c'est surtout la gestion de la mémoire (grâce aux caches, aux politiques d'écriture et au principe de localité) qui détermine la vitesse réelle d'un programme. En pratique, le matériel et le logiciel fonctionnent main dans la main : la façon dont on organise ses données et son code a un impact direct sur les performances du CPU.

Aujourd'hui, les processeurs continuent d'évoluer avec des architectures ouvertes comme RISC-V et l'ajout de puces spécialisées, notamment pour l'intelligence artificielle. Comprendre ces bases reste donc un atout essentiel pour créer des programmes rapides et bien adaptés au matériel du futur.

Pour mettre ces notions en pratique, passe maintenant à l'atelier, où tu pourras observer concrètement l'effet de la localité mémoire, de l'associativité et des politiques d'écriture dans un simulateur RISC-V (Ripes).

---

## Sources

- Fonctionnement CPU : <https://youtu.be/Fs9WVyb2Ols?si=dlzDR-OrXCfXinca>
- Histoire des CPU : <https://www.youtube.com/watch?v=rALIaNYejHc>
- Grandes familles des CPUs : <https://www.youtube.com/watch?v=7xWaijDmKDY>
- Hiérarchie mémoire : <https://www.youtube.com/watch?v=7yrK_9PderQ>
- Fonctionnement mémoire (cache) : <https://www.youtube.com/watch?v=zF4VMombo7U>, <https://www.redhat.com/en/blog/cpu-components-functionality> et <https://www.0xkato.xyz/How-CPU-Caches-Work/>
- Politique d'écriture (cache) : <https://www.youtube.com/watch?v=wfVy85Dqiyc>
