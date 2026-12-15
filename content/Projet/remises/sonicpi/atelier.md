+++
title = "Atelier"
weight = 2
+++

## Présentation

Dans cet atelier, vous allez découvrir Sonic Pi en réalisant progressivement votre propre composition musicale.

L'objectif n'est pas de reproduire exactement un exemple, mais d'expérimenter les différentes fonctionnalités étudiées dans les notes de cours afin de comprendre comment le code peut être utilisé pour créer et modifier de la musique en temps réel.

Temps estimé : **2 à 3 heures**

## Objectifs

À la fin de cet atelier, vous serez capable de :

- installer et utiliser Sonic Pi ;
- exécuter un programme musical ;
- utiliser des notes et des rythmes ;
- construire une mélodie ;
- utiliser des boucles et des fonctions ;
- exécuter plusieurs boucles en parallèle ;
- appliquer des effets ;
- modifier une musique en direct grâce au live coding.

<br><br>

## Partie 1 - Installation et découverte de l'environnement

### Objectif

Installer Sonic Pi et vérifier que le logiciel fonctionne correctement.

### 1. Télécharger Sonic Pi

1. Ouvrir un navigateur Web.
2. Aller sur le site officiel de Sonic Pi :

   https://sonic-pi.net

3. Cliquer sur **Download**.
4. Télécharger la version correspondant à votre système d'exploitation :
   - Windows (.msi)
   - macOS (.dmg)
   - Linux (.AppImage)

### 2. Installer Sonic Pi

#### Sous Windows

1. Double-cliquer sur le fichier `.msi` téléchargé.
2. Cliquer sur **Next**.
3. Accepter les conditions d'utilisation.
4. Cliquer sur **Install**.
5. Attendre la fin de l'installation.
6. Cliquer sur **Finish**.

#### Sous macOS

1. Ouvrir le fichier `.dmg`.
2. Glisser l'icône Sonic Pi dans le dossier **Applications**.
3. Ouvrir le dossier Applications.
4. Lancer Sonic Pi.

#### Sous Linux

1. Rendre le fichier `.AppImage` exécutable.
2. Double-cliquer sur le fichier téléchargé.
3. Lancer Sonic Pi.

### 3. Premier démarrage

1. Ouvrir Sonic Pi.
2. Attendre le chargement complet du logiciel.
3. Vérifier que l'éditeur de code apparaît.

Vous devriez voir :

- un éditeur de code au centre ;
- le bouton **Run** ;
- le bouton **Stop** ;
- le panneau **Help** ;
- le journal d'exécution (Log).

### 4. Vérification de l'installation

Saisir le programme suivant :

```ruby
play 60
```

Cliquer sur **Run**.

<br><br>

## Partie 2 - Créer sa première musique

Durée estimée : 45 à 60 minutes

## Objectif

Créer progressivement une première composition musicale dans Sonic Pi en explorant les notions de notes, de rythme et de synthés.

### Étape 1 - Jouer une première note

Dans l'éditeur Sonic Pi, saisissez le programme suivant :

```ruby
play 60
```

Cliquez sur **Run**.

Vous devriez entendre une note.

### Étape 2 - Construire une courte mélodie

Ajoutez maintenant plusieurs notes.

Essayez de créer une mélodie comportant :

- au moins 4 notes ;
- une pause entre chaque note.

Vous pouvez utiliser les valeurs suivantes :

| Note    | Valeur |
| ------- | ------ |
| Do      | 60     |
| Ré      | 62     |
| Mi      | 64     |
| Fa      | 65     |
| Sol     | 67     |
| La      | 69     |
| Si      | 71     |
| Do aigu | 72     |

### Exemple de résultat attendu

La mélodie doit contenir plusieurs notes qui s'enchaînent de façon audible.

Il n'est pas nécessaire qu'elle ressemble à une chanson connue.

### Étape 3 - Personnaliser le rythme

Ajoutez maintenant des pauses de durées différentes.

Essayez :

- des pauses courtes ;
- des pauses longues ;
- un mélange des deux.

### Étape 4 - Modifier le tempo

Ajoutez la commande :

```ruby
use_bpm
```

Consultez les notes de cours afin de déterminer comment utiliser cette commande.

Essayez ensuite plusieurs valeurs :

- 60 BPM
- 90 BPM
- 120 BPM
- 180 BPM

### Étape 5 - Trouver un instrument

Sonic Pi contient plusieurs synthés.

À l'aide de la documentation intégrée ou des notes de cours, essayez au moins trois synthés différents.

Pour chacun :

- exécutez votre mélodie ;
- prenez quelques notes sur le résultat obtenu.

| Synthé | Description |
| ------ | ----------- |
|        |             |
|        |             |
|        |             |

### Validation

Faites écouter votre mélodie à un collègue ou à l'enseignant.

Vérifiez que :

- la musique se joue correctement ;
- aucune erreur n'apparaît dans le journal d'exécution ;
- la mélodie contient plusieurs notes distinctes.

# Partie 3 - Ajouter une fonction au langage Sonic Pi

Durée estimée : 60 à 90 minutes

<br><br>

## Objectif

Dans cette partie, vous allez découvrir comment contribuer à un projet open source existant.

Vous allez récupérer le code source de Sonic Pi, explorer son organisation, étudier une fonction existante, puis **ajouter votre propre commande** au langage : `rythme`, qui joue un motif de batterie écrit sous forme de texte.

À la fin de cet exercice, vous serez capable de :

- cloner un projet GitHub ;
- explorer une base de code existante ;
- identifier les composantes principales d'une application ;
- lire et imiter du code écrit par d'autres développeurs ;
- ajouter une fonctionnalité à une application open source ;
- tester votre fonctionnalité.

<br><br>

### Étape 1 - Cloner le dépôt Sonic Pi

Ouvrez un terminal et exécutez :

```bash
git clone https://github.com/sonic-pi-net/sonic-pi.git
```

Déplacez-vous ensuite dans le répertoire du projet, puis ouvrez-le dans Visual Studio Code :

```bash
cd sonic-pi
code .
```

<br><br>

### Étape 2 - Explorer le projet

Prenez quelques minutes pour observer les dossiers du projet, en particulier le dossier `app`.

Répondez aux questions suivantes :

1. Quel dossier semble contenir l'interface graphique ?
2. Quel dossier semble contenir le serveur Sonic Pi (le code qui exécute vos programmes) ?
3. Quels fichiers semblent servir à compiler ou démarrer l'application ?
4. Quels langages de programmation reconnaissez-vous dans le projet ?

<br><br>

## Étape 3 - Étudier une fonction existante

Les commandes que vous utilisez dans Sonic Pi (`play`, `sleep`, `sample`, `use_bpm`...) sont des fonctions écrites en Ruby.

Utilisez la recherche globale de Visual Studio Code (`Ctrl + Shift + F`) et recherchez :

```text
def play_pattern
```

Lorsque vous trouvez le fichier correspondant, notez :

- son nom ;
- son emplacement dans le projet ;
- le langage utilisé.

Observez ensuite la fonction `play_pattern` et répondez aux questions suivantes :

1. Comment une fonction commence-t-elle et se termine-t-elle en Ruby ?
2. Quels paramètres la fonction reçoit-elle ?
3. Quelles commandes Sonic Pi que vous connaissez déjà sont utilisées à l'intérieur ?
4. À quoi semble servir le bloc `doc name: ...` placé juste après la fonction ?

### Étape 4 - Comprendre le fonctionnement du bouton Run

L'objectif n'est pas de tout comprendre, mais de vous familiariser avec une base de code réelle.

<br><br>

## Étape 4 - Trouver la version installée de Sonic Pi

Ruby n'est pas un langage compilé : les fichiers `.rb` du dépôt sont livrés tels quels avec Sonic Pi.

Vous pouvez donc modifier directement le fichier dans votre installation, sans recompiler l'application.

1. Fermez Sonic Pi.
2. Repérez le fichier `sound.rb` dans le dossier d'installation :
   - **Windows** : `C:\Program Files\Sonic Pi\app\server\ruby\lib\sonicpi\lang\sound.rb`
   - **macOS** : dans le dossier Applications, faites un clic droit sur Sonic Pi, puis **Afficher le contenu du paquet**, et cherchez `sound.rb`
3. **Faites une copie de sauvegarde** du fichier (par exemple `sound.rb.bak`).
4. Ouvrez le fichier dans Visual Studio Code.
   Sous Windows, il faudra peut-être lancer Visual Studio Code en tant qu'administrateur pour pouvoir enregistrer.

<br><br>

### Étape 5 - Créer la fonction `rythme`

Vous allez ajouter une nouvelle commande nommée `rythme`.

Elle reçoit un motif sous forme de texte, où :

- `x` signifie « jouer un coup » ;
- `-` signifie « silence ».

Chaque caractère dure un quart de temps (`sleep 0.25`).

Exemple d'utilisation attendu :

```ruby
rythme "x---x---x-x-x---"
rythme "----x-------x---", :drum_snare_hard
```

Contraintes :

- la fonction s'appelle `rythme` ;
- elle reçoit un premier paramètre : le motif (texte) ;
- elle reçoit un deuxième paramètre facultatif : le son à jouer, `:bd_haus` par défaut ;
- elle parcourt le motif caractère par caractère ;
- elle joue le son (`sample`) seulement quand le caractère est `x` ;
- elle attend `0.25` après chaque caractère.

Ajoutez votre fonction dans `sound.rb`, juste après la fonction `play_pattern_timed` et son bloc `doc`.

Indices :

- en Ruby, un paramètre facultatif s'écrit `nom = valeur_par_defaut` ;
- `texte.each_char do |c| ... end` permet de parcourir un texte caractère par caractère ;
- en Ruby, on peut écrire une condition à la fin d'une ligne : `commande if condition`.

<br><br>

## Étape 6 - Personnaliser la fonctionnalité

Améliorez votre fonction en ajoutant un accent :

- `x` joue un coup normal ;
- `X` (majuscule) joue un coup plus fort (`amp: 2`).

Exemple :

```ruby
rythme "X---x---X---x---"
```

<br><br>

## Étape 7 - Tester la modification

1. Enregistrez `sound.rb`.
2. Redémarrez Sonic Pi : le fichier est lu au démarrage, cliquer sur **Run** ne suffit pas.
3. Exécutez le programme suivant :

```ruby
use_bpm 120

live_loop :grosse_caisse do
  rythme "X---x---X---x---"
end

live_loop :caisse_claire do
  rythme "----x-------x---", :drum_snare_hard
end

live_loop :charleston do
  rythme "x-x-x-x-x-x-x-x-", :drum_cymbal_closed
end
```

4. Créez ensuite votre propre rythme en combinant au moins trois motifs différents.

Vérifiez que :

- Sonic Pi démarre normalement ;
- la commande `rythme` fonctionne sans erreur dans le journal ;
- les coups `X` sont plus forts que les coups `x` ;
- plusieurs rythmes peuvent jouer en même temps.

<br><br>

## Dépannage

| Problème                            | Solution                                                                                             |
| ----------------------------------- | ---------------------------------------------------------------------------------------------------- |
| Sonic Pi ne démarre plus            | Une erreur de syntaxe Ruby s'est glissée. Restaurez la copie de sauvegarde, puis corrigez votre code |
| `undefined method 'rythme'`         | Sonic Pi n'a pas été redémarré, ou la fonction n'a pas été ajoutée dans le bon fichier               |
| Impossible d'enregistrer `sound.rb` | Ouvrez Visual Studio Code en tant qu'administrateur                                                  |
| Aucun son                           | Vérifiez que le motif contient bien des `x` et que le nom du son commence par `:`                    |

<br><br>

### Validation

L'activité est réussie lorsque :

- le dépôt est cloné correctement ;
- la structure du projet a été explorée ;
- l'étudiant est capable d'expliquer la structure d'une fonction existante ;
- la fonction `rythme` est ajoutée ;
- l'accent `X` fonctionne ;
- un rythme à au moins trois couches est joué sans erreur.

<br><br>

### Corrigé

### Étape 2

1. Interface graphique : `app/gui` (C++ avec Qt).
2. Serveur : `app/server` (dossiers `ruby` et `native`).
3. Scripts de compilation et de démarrage : les fichiers `.bat` (Windows) et `.sh` (Linux, macOS) à la racine de `app`.
4. Langages : C++, Ruby, scripts shell et batch, ainsi que d'autres fichiers selon les dossiers explorés.

### Étape 3

- Fichier : `sound.rb`
- Emplacement : `app/server/ruby/lib/sonicpi/lang/`
- Langage : Ruby
- Une fonction commence par `def nom(paramètres)` et se termine par `end`.
- Le bloc `doc` décrit la fonction pour le panneau d'aide de Sonic Pi.

### Étape 5

```ruby
def rythme(motif, son = :bd_haus)
  motif.each_char do |c|
    sample son if c == "x"
    sleep 0.25
  end
end
```

### Étape 6

```ruby
def rythme(motif, son = :bd_haus)
  motif.each_char do |c|
    sample son if c == "x"
    sample son, amp: 2 if c == "X"
    sleep 0.25
  end
end
```
