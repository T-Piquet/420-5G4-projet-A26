+++
title = "Atelier"
weight = 3
+++

# Atelier RISC-V : impact du cache mémoire

**Durée estimée :** 2h00 à 2h30

**Prérequis :** notions de base en architecture des ordinateurs et en assembleur RISC-V.

## Objectifs pédagogiques

- Mesurer l'impact des caches mémoire sur le nombre de cycles d'exécution (CPI).
- Comparer l'efficacité des politiques d'écriture (Write-Through vs Write-Back) et des stratégies d'allocation (Write-Allocate vs No-Write-Allocate).

---

## Étape 1 - Installation et configuration de l'environnement

Ripes est un simulateur visuel de processeur RISC-V intégrant un simulateur de mémoire cache configurable en temps réel.

1. Téléchargez la dernière version de Ripes pour Windows, macOS ou Linux depuis le dépôt officiel : <https://github.com/mortbopet/Ripes/releases>

   ![Installation 1](../../../../static/images/image_installation_1.png)

2. Décompressez le fichier téléchargé, puis trouvez et exécutez l'exécutable `Ripes.exe`.

   ![Installation 2](../../../../static/images/image_installation_2.png)

3. Vous devriez normalement voir l'image ci-dessous :

   ![Installation 3](../../../../static/images/image_installation_3.png)

4. Sélectionnez le **5-Stage RISC-V Processor**.

   ![Installation 4](../../../../static/images/image_installation_4.png)

5. Mettez l'*input type* à **Assembly** et le *View mode* à **Disassembled** dans l'onglet **Editor**.

   ![Installation 5](../../../../static/images/image_installation_5.png)

---

## Étape 2 - Découverte de Ripes

Avant de modifier la mémoire, repérez les deux zones principales dans Ripes pour l'atelier.

**Onglet Processor :** affiche le nombre total de *Cycles*, d'*Instructions retired* et le CPI (*Cycles Per Instruction*). Un CPI idéal sur un pipeline à 5 étages sans aléas est proche de 1.0.

![Découverte 1](../../../../static/images/image_decouverte_1.png)

**Configuration du cache :** dans l'onglet **Cache**, cliquez sur **L1 Data Cache** pour modifier :

- le nombre de *Ways* (associativité), de *Lines* (ensembles) et de *Blocks* (mots de 32 bits par ligne de cache) ;
- la pénalité d'accès mémoire (*Miss penalty* en cycles) ;
- les politiques d'écriture (Write-Through / Write-Back) et d'allocation (Write-Allocate / No-Write-Allocate).

![Découverte 2](../../../../static/images/image_decouverte_2.png)

### Un peu de test

```asm
.data
a: .word 10

.text
  lw a0 a
  li a1 5
again:
  addi a0 a0 -1
  bne a0 a1 again
end:
  nop
```

![Découverte 3](../../../../static/images/image_decouverte_3.png)

Copiez-collez le programme ci-dessus dans le **Source code** de l'onglet **Editor** et exécutez la simulation étape par étape. Observez la valeur de chaque registre modifié dans la table GPR (registres généraux), les informations de l'exécution et les instructions mémoire.

`a0` continuera de diminuer jusqu'à ce que sa valeur soit égale à celle de `a1`, puis la boucle se terminera.

---

## Étape 3 - Exercices pratiques

### Exercice 1 : Localité spatiale, foulée mémoire (Stride) et anatomie du cache

#### Objectif

Observer comment la façon de parcourir un tableau en mémoire modifie radicalement la vitesse d'exécution.

#### Rappel technique

- **Taille d'un mot (ISA : RV32IM)** : sur ce processeur RISC-V 32 bits, un mot (*word*) fait 4 octets ($32\text{ bits} \div 8 = 4\text{ octets}$). Une ligne de cache réglée avec `2^N Words per Line = 2` contient $2^2 = 4\text{ mots}$, soit un paquet de 16 octets.
- **La règle d'or du cache (Hit vs Miss)** :
  - **Cache Hit** : la donnée demandée est déjà dans le cache $\rightarrow$ accès immédiat.
  - **Cache Miss** : la donnée est absente $\rightarrow$ le cache va la chercher en RAM et ramène toujours un paquet complet de 4 mots voisins (16 octets) d'un seul coup.
- **Le Stride (foulée mémoire)** : c'est la distance en octets ajoutée au pointeur mémoire entre deux lectures consécutives dans une boucle.

#### 1.1 : Code de test

Dans l'onglet **Editor**, collez le code RISC-V suivant qui alloue un tableau de 64 entiers (256 octets) et effectue 64 lectures :

```asm
.data
tableau: .zero 256          # Réserve 256 octets mis à zéro (64 mots de 4 octets)

.text
main:
    la s0, tableau          # s0 pointe vers le début du tableau (0x10000000)
    li s1, 64               # Nombre total de lectures à effectuer (64 tours)
    li s2, 0                # Compteur d'itérations (i = 0)
    li s3, 4                # STRIDE : pas de déplacement en octets (4 octets = 1 mot)
    li t0, 0                # Accumulateur pour la somme

boucle:
    beq s2, s1, fin         # 1. Si i == 64, quitter la boucle
    lw t1, 0(s0)            # 2. Lit 1 mot (4 octets) en mémoire à l'adresse s0 (sollicite le cache)
    add t0, t0, t1          # 3. Ajoute la valeur lue à l'accumulateur t0
    add s0, s0, s3          # 4. Avance le pointeur s0 de STRIDE octets
    addi s2, s2, 1          # 5. Incrémente le compteur (i++)
    j boucle                # 6. Retour au début de la boucle

fin:
    nop
```

#### 1.2 : Manipulations

**Test A : Parcours contigu (STRIDE = 4 octets)**

1. Ouvrez l'onglet **Cache** $\rightarrow$ **L1 Data Cache** et réglez :
   - `2^N Sets` : **2** ($2^2 = \mathbf{4\text{ lignes}}$, numérotées Index 0 à 3)
   - `Ways` : **1** (1 seule place par ligne / *Direct-Mapped*)
   - `2^N Words per Line` : **2** ($2^2 = 4\text{ mots}$ = 16 octets par ligne)

   (Capacité utile du cache : $4\text{ lignes} \times 1\text{ place} \times 16\text{ octets} = \mathbf{64\text{ octets}}$, affichée à 628 bits en incluant les métadonnées V, D et Tag.)

2. Vérifiez que la ligne 9 du code contient bien `li s3, 4` (visible dans les registres sous `x19 / s3 = 0x00000004`).
3. Cliquez sur **Fast execution (>>)** pour exécuter le programme instantanément.
4. Relevez dans **Statistics** : *Hits*, *Misses* et *Hit rate*, ainsi que *Cycles* et *CPI* dans **Processor**.
5. Observez le tableau interne du cache à droite (Index 0 à 3) : notez l'état des colonnes V, D, Tag et Word 0 à Word 3.

**Test B : Parcours espacé (STRIDE = 16 octets)**

1. Cliquez sur l'icône **Reset** (flèche circulaire blanche en haut à gauche) pour réinitialiser le processeur et vider le cache (V = 0).
2. Dans l'onglet **Editor**, modifiez uniquement le pas de progression à la ligne 9 : remplacez `li s3, 4` par `li s3, 16` (`x19 / s3 = 0x00000010`).
3. Relancez l'exécution rapide (>>) et relevez les nouvelles statistiques.

| Configuration              | Hits | Misses | Hit rate | Cycles | CPI  |
|----------------------------|------|--------|----------|--------|------|
| Test A (STRIDE = 4 octets) |      |        |          |        |      |
| Test B (STRIDE = 16 octets)|      |        |          |        |      |

#### 1.3 : Interprétation des résultats

**Pourquoi 48 Hits et 16 Misses avec STRIDE = 4 (localité spatiale) ?**

- Une ligne de cache contient 4 mots (16 octets). Lorsque la 1re lecture (`0x10000000`) provoque un Miss, le cache rapatrie d'un seul coup le paquet complet [mot 0, mot 1, mot 2, mot 3] dans la ligne Index 0.
- Comme le programme avance de 4 octets à chaque tour, les 3 lectures suivantes (mot 1, mot 2, mot 3) trouvent leurs données déjà présentes dans ce paquet (3 Hits).
- Ce schéma (1 Miss suivi de 3 Hits) se répète 16 fois pour parcourir les 64 mots du tableau : $16 \times 1 = \mathbf{16\text{ Misses}}$ et $16 \times 3 = \mathbf{48\text{ Hits}}$ ($\frac{48}{64} = 0.75$).

**Pourquoi 0 Hit et 64 Misses avec STRIDE = 16 ?**

- Avancer de 16 octets revient à sauter de 4 mots à chaque itération (on lit le mot 0, puis le mot 4, le mot 8, le mot 12, etc.).
- À chaque lecture, le cache ramène un paquet de 4 mots, mais le programme n'en lit qu'un seul, ignore les 3 autres et saute directement au paquet suivant au tour d'après.
- Le cache ne peut jamais réutiliser les données voisines chargées (0 % de localité spatiale), et transfère $64 \times 16 = 1\,024\text{ octets}$ depuis la RAM pour n'en utiliser que $256\text{ octets}$.

**Impact sur le CPI (localité spatiale / STRIDE)**

Dans Ripes, le simulateur de cache est statistique et n'ajoute pas de pénalité au compteur *Cycles* (590 dans les deux cas, soit un CPI affiché de 1.51 pour 392 instructions).

Sur un vrai processeur avec une pénalité de 50 cycles par Miss :

- Test A (STRIDE = 4 — 16 Misses) : $590 + (16 \times 50) = \mathbf{1\,390\text{ cycles}}$, soit un CPI effectif de $\frac{1\,390}{392} \approx \mathbf{3.55}$.
- Test B (STRIDE = 16 — 64 Misses) : $590 + (64 \times 50) = \mathbf{3\,790\text{ cycles}}$, soit un CPI effectif de $\frac{3\,790}{392} \approx \mathbf{9.67}$.

**Gain :** le Test A économise $2\,400\text{ cycles}$ (soit une exécution 2,7 fois plus rapide) uniquement grâce à un parcours contigu en mémoire.

---

### Exercice 2 : Localité temporelle, conflits d'index (Sets) et associativité (Ways)

#### Objectif

Comprendre comment l'associativité (*Ways*) détermine le nombre de blocs pouvant cohabiter sous un même Index (Set) et mesurer son impact sur la réutilisation répétée des mêmes variables en mémoire (localité temporelle).

#### Rappel technique

- **Offset** (4 bits de poids faible) : choisit l'octet dans le mot (2 bits) et le mot dans la ligne (2 bits).
- **Index** (N bits suivants, fixés par `2^N Sets`) : indique dans quelle ligne du tableau du cache ranger le bloc.
- **Tag** (bits restants de poids fort) : identifie quelle adresse mémoire exacte occupe cette ligne du cache.
- **Ways** : nombre d'emplacements parallèles disponibles dans un même Index pour stocker plusieurs blocs sans qu'ils s'écrasent.
- **V (Valid bit)** : indique si la ligne contient une donnée valide (1) ou si elle est vide (0). Tant que V = 0, l'accès est un Miss.
- **D (Dirty bit)** : avec Write-Back, indique si la donnée en cache a été modifiée (1) par rapport à la RAM (0). Si D = 1, elle devra être recopiée en RAM avant d'être remplacée.
- **LRU (Least Recently Used)** : indique l'ancienneté d'utilisation dans un Index plein (0 = la plus récente, valeur max = la plus ancienne, remplacée en premier).

#### 2.1 : Code de test

Dans l'onglet **Editor**, entrez le programme suivant. Le code crée deux variables (`varA = 10` et `varB = 20`) séparées par 64 octets en mémoire, puis les lit à tour de rôle 50 fois de suite (varA, varB, varA, varB... = 100 lectures au total).

```asm
.data
varA: .word 10              # Adresse 0x10000000 (4 octets, valeur 0x0000000a)
.zero 60                    # Bourrage de 60 octets mis à zéro
varB: .word 20              # Adresse 0x10000040 (4 octets, valeur 0x00000014)

.text
main:
    la s0, varA             # s0 pointe vers varA (0x10000000)
    la s1, varB             # s1 pointe vers varB (0x10000040)
    li s2, 50               # Nombre total d'itérations (50 tours)
    li s3, 0                # Compteur d'itérations (i = 0)

boucle:
    beq s3, s2, fin         # 1. Si i == 50, quitter la boucle
    lw t0, 0(s0)            # 2. Lit 1 mot (4 octets) à l'adresse de varA (1er accès cache)
    lw t1, 0(s1)            # 3. Lit 1 mot (4 octets) à l'adresse de varB (2e accès cache)
    add t2, t0, t1          # 4. Additionne les deux valeurs lues (10 + 20 = 30)
    addi s3, s3, 1          # 5. Incrémente le compteur (i++)
    j boucle                # 6. Retour au début de la boucle

fin:
    nop
```

#### 2.2 : Manipulations et relevés

**Test A : Cache à correspondance directe (Ways = 1 / Direct-Mapped)**

1. Ouvrez l'onglet **Cache** $\rightarrow$ **L1 Data Cache** et réglez :
   - `2^N Sets` : **2** ($2^2 = \mathbf{4\text{ ensembles}}$, numérotés Index 0 à 3)
   - `Ways` : **1** (1 seule voie par ensemble)
   - `2^N Words per Line` : **2** ($2^2 = 4\text{ mots}$ = 16 octets par ligne)
2. Cliquez sur **Fast execution (>>)** pour exécuter le programme instantanément.
3. Relevez dans **Statistics** : *Hits*, *Misses* et *Hit rate*, ainsi que *Cycles*, *Instrs. retired* et *CPI* dans **Processor**.
4. Observez le tableau interne du cache (Index 0 à 3) : relevez les valeurs de V, D, Tag et Word 0 à Word 3 sur la ligne Index 0 ainsi que sur les lignes Index 1 à 3.

**Test B : Cache associatif par ensembles de 2 (Ways = 2 / 2-way Set-Associative)**

1. Cliquez sur l'icône **Reset** (flèche circulaire blanche en haut à gauche) pour réinitialiser le processeur et remettre les bits V du cache à 0.
2. Changez les paramètres :
   - `2^N Sets` : **1** ($2^1 = \mathbf{2\text{ ensembles}}$, numérotés Index 0 et 1)
   - `Ways` : **2** (2 voies parallèles par ensemble)
   - `2^N Words per Line` : **2** ($2^2 = 4\text{ mots}$ = 16 octets par ligne)
3. Relancez l'exécution rapide (>>) et relevez les nouvelles statistiques ainsi que le contenu des 2 voies de la ligne Index 0 dans le tableau du cache.

| Configuration                  | 2^N Sets (Ensembles) | Ways (Voies) | Hits | Misses | Hit rate    | Cycles | CPI  |
|--------------------------------|----------------------|--------------|------|--------|-------------|--------|------|
| Test A (Direct-Mapped)         | 2 (4 sets)           | 1            |      |        |             |        |      |
| Test B (2-way Set-Associative) | 1 (2 sets)           | 2            |      |        |             |        |      |

#### 2.3 : Interprétation des résultats

**Le problème dans le Test A (Ways = 1 $\rightarrow$ 0 Hit, 100 Misses)**

*La règle d'indexation du cache :* avec 4 lignes d'index (Index 0, 1, 2, 3) de 16 octets chacune, le cache couvre une boucle de $4 \times 16 = \mathbf{64\text{ octets}}$. Cela signifie que deux adresses mémoire séparées par un multiple de 64 octets tombent obligatoirement sur le même numéro de ligne (Index).

*Ce qui se passe pour varA et varB :*

- `varA` est à `0x10000000` : le cache l'envoie dans Index 0.
- `varB` est à `0x10000040` (+64 octets) $\rightarrow$ le cache l'envoie aussi dans Index 0.

*Pourquoi tout échoue (0 Hit) :* comme Ways = 1, la ligne Index 0 ne peut contenir qu'une seule donnée à la fois :

1. Le CPU lit varA $\rightarrow$ Miss (1). varA est chargée dans Index 0.
2. Le CPU lit varB juste après $\rightarrow$ Miss (2). Comme Index 0 n'a qu'une seule place, varB écrase varA.
3. Au tour suivant, le CPU redemande varA $\rightarrow$ Miss (3), car elle vient d'être écrasée par varB. varA écrase varB, et ainsi de suite 100 fois.

Même si le cache a 64 octets de capacité et que les lignes Index 1, 2 et 3 restent complètement vides (V = 0), elles sont inutilisables pour varA et varB.

![Résultats exercice 2](../../../../static/images/image_ex2_resultats.png)

**Dans le Test B (Ways = 2 $\rightarrow$ 98 Hits, 2 Misses)**

On change la disposition : on passe à 2 ensembles (Index 0 et Index 1) avec 2 emplacements parallèles (Ways = 2) dans chaque ensemble ($2 \times 2 \times 16 = 64\text{ octets}$).

Voici le déroulement exact des 100 lectures :

- **Tour 1 — lecture de varA :** elle n'est pas encore dans le cache $\rightarrow$ Miss #1. Elle s'installe dans l'emplacement 1 (Way 0) de Index 0.
- **Tour 1 — lecture de varB :** elle n'est pas encore dans le cache $\rightarrow$ Miss #2. Comme Index 0 possède maintenant 2 emplacements, varB s'installe dans l'emplacement 2 (Way 1) de Index 0 sans effacer varA.
- **Tours 2 à 50 (les 98 lectures suivantes) :** varA et varB sont toutes les deux présentes en même temps dans Index 0. Chaque lecture est un Hit ($\frac{98}{100} = 98\,\%$).

**Impact sur le CPI (localité temporelle / Ways)**

Dans Ripes, le simulateur de cache est statistique et n'ajoute pas de pénalité au compteur *Cycles* (466 dans les deux cas, soit un CPI affiché de 1.50 pour 310 instructions).

Sur un vrai processeur avec une pénalité de 50 cycles par Miss :

- Test A (Ways = 1 — 100 Misses) : $466 + (100 \times 50) = \mathbf{5\,466\text{ cycles}}$, soit un CPI effectif de $\frac{5\,466}{310} \approx \mathbf{17.63}$.
- Test B (Ways = 2 — 2 Misses) : $466 + (2 \times 50) = \mathbf{566\text{ cycles}}$, soit un CPI effectif de $\frac{566}{310} \approx \mathbf{1.83}$.

**Gain :** le Test B économise $4\,900\text{ cycles}$ (soit une exécution 9,7 fois plus rapide) grâce à l'ajout d'une deuxième voie par ensemble pour éviter les conflits d'index.

---

### Exercice 3 : Politiques d'écriture

#### Objectif

Comprendre comment le cache gère les opérations d'écriture en mémoire selon la politique choisie lors d'un succès (*Wr. hit*) ou d'un défaut (*Wr. miss*).

#### Rappel technique

- **Wr. hit** (politique en cas de succès d'écriture : la ligne est déjà dans le cache) :
  - **Write-back** : modifie uniquement la donnée dans le cache et passe son bit D (*Dirty bit*) à 1. La RAM n'est mise à jour que plus tard, au moment où cette ligne doit être supprimée du cache.
  - **Write-through** : écrit la nouvelle valeur simultanément dans le cache et immédiatement dans la RAM. Le bit D reste toujours à 0 et *Writebacks* reste à 0 (chaque écriture sollicite directement le bus RAM).
- **Wr. miss** (politique en cas de défaut d'écriture : la ligne est absente du cache) :
  - **Write allocate** : charge d'abord le bloc complet de 16 octets (4 mots) depuis la RAM dans le cache (comme lors d'une lecture), puis effectue l'écriture dans le cache.
  - **No write allocate** : écrit la donnée directement dans la RAM sans charger la ligne dans le cache (V reste à 0).
- **D (Dirty bit)** : indique si la donnée en cache a été modifiée (1) par rapport à la RAM (0). Si D = 1, elle devra être recopiée en RAM avant d'être remplacée.

#### 3.1 : Code de test

Dans l'onglet **Editor**, collez le programme suivant. Il écrit la valeur du compteur `s2` (de 1 à 50) 50 fois de suite à la même adresse, puis effectue une lecture à +64 octets juste avant la fin pour provoquer un conflit d'index :

```asm
.data
compteur: .word 0           # Adresse 0x10000000 (4 octets)
.zero 60                    # Bourrage de 60 octets
autre:    .word 99          # Adresse 0x10000040 (même Index 0 que compteur)

.text
main:
    la s0, compteur         # s0 pointe vers compteur (0x10000000)
    li s1, 50               # Nombre total d'écritures à effectuer (50 tours)
    li s2, 0                # Compteur d'itérations (i = 0)

boucle:
    beq s2, s1, eviction    # 1. Si i == 50, sortir de la boucle
    addi s2, s2, 1          # 2. Incrémente la valeur (i++)
    sw s2, 0(s0)            # 3. Écrit 4 octets en mémoire à l'adresse 0x10000000 (sollicite le cache)
    j boucle                # 4. Retour au début de la boucle

eviction:
    la s3, autre            # s3 pointe vers autre (0x10000040, même Index 0)
    lw t0, 0(s3)            # 5. Lecture à +64 octets : force l'éviction de compteur !

fin:
    nop
```

#### 3.2 : Manipulations

Pour les deux tests ci-dessous, réglez les paramètres du cache dans **Cache** $\rightarrow$ **L1 Data Cache** sur :

- `2^N Sets` : **2** (4 ensembles : Index 0 à 3)
- `Ways` : **1** (1 voie par ensemble / *Direct-Mapped*)
- `2^N Words per Line` : **2** (4 mots = 16 octets par ligne)

**Test A : Write-back + Write allocate**

1. Réglez `Wr. hit` = **Write-back** et `Wr. miss` = **Write allocate**.
2. (Optionnel : placez un *breakpoint* sur `lw t0, 0(s3)` pour observer D = 1 avant l'éviction.)
3. Lancez l'exécution rapide (>>) et relevez *Hits*, *Misses*, *Hit rate* et *Writebacks*.

**Test B : Write-back + No write allocate**

1. Cliquez sur **Reset** (flèche circulaire).
2. Réglez `Wr. hit` = **Write-back** et `Wr. miss` = **No write allocate**.
3. Lancez l'exécution rapide (>>) et relevez les statistiques.

| Scénario | Wr. hit    | Wr. miss           | Hits | Misses | Hit rate    | Writebacks | Cycles | CPI  |
|----------|------------|--------------------|------|--------|-------------|------------|--------|------|
| Test A   | Write-back | Write allocate     |      |        |             |            |        |      |
| Test B   | Write-back | No write allocate  |      |        |             |            |        |      |

#### 3.3 : Interprétation des résultats

**Test A (Write-back + Write allocate $\rightarrow$ 49 Hits, 2 Misses, 1 Writeback)**

- À la 1re écriture (Miss #1), le cache charge `compteur` et met son bit D à 1.
- Les 49 écritures suivantes se font toutes directement dans le cache (49 Hits), sans toucher à la RAM.
- C'est seulement à la toute fin, lorsque la lecture de `autre` (Miss #2) écrase Index 0, que le cache recopie la valeur finale (50) en RAM (1 Writeback).

**Test B (Write-back + No write allocate $\rightarrow$ 0 Hit, 51 Misses, 0 Writeback)**

- Sans Write allocate, la ligne n'est jamais copiée dans le cache lors d'une écriture.
- Write-back ne peut donc rien sauvegarder : chaque écriture provoque un Miss et repart directement en RAM (0 Hit, 0 Writeback).

**Impact sur le CPI (politiques d'écriture / Write-back et Write allocate)**

Dans Ripes, le simulateur de cache est statistique et n'ajoute pas de pénalité au compteur *Cycles* (313 dans les deux cas, soit un CPI affiché de 1.48 pour 211 instructions).

Sur un vrai processeur avec une pénalité de 50 cycles par accès RAM / Writeback :

- Test A (Write-back + Write allocate : 2 Misses + 1 Writeback = 3 transferts RAM) : $313 + (3 \times 50) = \mathbf{463\text{ cycles}}$, soit un CPI effectif de $\frac{463}{211} \approx \mathbf{2.19}$.
- Test B (Write-back + No write allocate : 51 Misses = 51 transferts RAM) : $313 + (51 \times 50) = \mathbf{2\,863\text{ cycles}}$, soit un CPI effectif de $\frac{2\,863}{211} \approx \mathbf{13.57}$.

**Gain :** le Test A économise $2\,400\text{ cycles}$ (soit une exécution 6,2 fois plus rapide) en regroupant les 50 écritures dans le cache avant de ne faire qu'un seul transfert vers la RAM.
