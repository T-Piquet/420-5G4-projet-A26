+++
title = "Atelier"
weight = 3
+++

## Présentation

Dans cet atelier, vous allez installer Sonic Pi, créer votre première mélodie, puis ouvrir le code source de Sonic Pi pour lui ajouter votre propre commande.

L'atelier se fait en 3 parties :

1. installer Sonic Pi sur son ordinateur ;
2. créer sa première musique ;
3. ajouter une fonction au langage Sonic Pi.

Temps estimé : **2 à 3 heures**

## Objectifs

À la fin de cet atelier, vous serez capable de :

- installer et utiliser Sonic Pi ;
- exécuter un programme musical ;
- utiliser des notes, des rythmes, le tempo et des synthés ;
- cloner et explorer le code source d'un projet open source ;
- ajouter une nouvelle commande au langage de Sonic Pi et la tester.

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

### Objectif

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

- ajoutez `use_synth` au début de votre programme, par exemple `use_synth :prophet` ;
- exécutez votre mélodie ;
- décrivez en une phrase le son obtenu.

{{% expand title="**Correction**" %}}

Exemples de synthés et de leur son :

| Synthé         | Description                                    |
| -------------- | ---------------------------------------------- |
| `:piano`       | ressemble à un vrai piano                      |
| `:prophet`     | son de synthé sombre et ondulant               |
| `:tb303`       | basse électronique acide, typique de la techno |
| `:pluck`       | corde pincée, comme une guitare ou une harpe   |
| `:pretty_bell` | petite cloche claire                           |

```ruby
use_synth :pluck

play 60
sleep 0.5
play 64
sleep 0.5
play 67
```

{{% /expand %}}

### Validation

Faites écouter votre mélodie à un collègue ou à l'enseignant.

Vérifiez que :

- la musique se joue correctement ;
- aucune erreur n'apparaît dans le journal d'exécution ;
- la mélodie contient plusieurs notes distinctes.

<br><br>

## Partie 3 - Ajouter une fonction au langage Sonic Pi

Durée estimée : 60 à 90 minutes

### Objectif

Sonic Pi est un projet open source : tout le monde peut lire son code et le modifier.

Vous allez récupérer le code source de Sonic Pi, explorer son organisation, étudier une fonction existante, puis **ajouter votre propre commande** au langage : `rythme`, qui joue un motif de batterie écrit sous forme de texte.

Le langage de Sonic Pi est écrit en **Ruby**, un langage qui n'est pas compilé. Les fichiers `.rb` sont livrés tels quels avec le logiciel : il suffit de modifier un fichier et de redémarrer Sonic Pi, **sans rien recompiler**.

### Étape 1 - Cloner le dépôt Sonic Pi

Ouvrez un terminal et exécutez :

```bash
git clone --depth 1 --branch v5.0.0 https://github.com/sonic-pi-net/sonic-pi.git
```

- `--branch v5.0.0` récupère la même version que celle installée à la partie 1 ;
- `--depth 1` télécharge seulement cette version, sans tout l'historique : c'est beaucoup plus rapide.

Déplacez-vous ensuite dans le répertoire du projet, puis ouvrez-le dans Visual Studio Code :

```bash
cd sonic-pi
code .
```

### Étape 2 - Explorer le projet

Prenez quelques minutes pour observer les dossiers du projet, en particulier le dossier `app`.

Répondez aux questions suivantes :

1. Quel dossier semble contenir l'interface graphique ?
2. Quel dossier semble contenir le serveur Sonic Pi (le code qui exécute vos programmes) ?
3. Quels fichiers semblent servir à compiler ou démarrer l'application ?
4. Quels langages de programmation reconnaissez-vous dans le projet ?

{{% expand title="**Correction**" %}}

1. Interface graphique : `app/gui` (C++ avec Qt). La modifier demande de recompiler tout le logiciel.
2. Serveur : `app/server` (dossiers `ruby` et `native`).
3. Les scripts à la racine de `app` : `.bat` pour Windows (`win-build-all.bat`...) et `.sh` pour Linux, macOS et Raspberry Pi (`linux-build-all.sh`, `mac-build-all.sh`...).
4. C++, Ruby, scripts shell et batch.

{{% /expand %}}

### Étape 3 - Étudier une fonction existante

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
3. Quelle fonction est appelée à l'intérieur ?
4. À quoi semble servir le bloc `doc name: ...` placé juste après la fonction ?

L'objectif n'est pas de tout comprendre, mais de vous familiariser avec une base de code réelle.

{{% expand title="**Correction**" %}}

- Fichier : `sound.rb`
- Emplacement : `app/server/ruby/lib/sonicpi/lang/`
- Langage : Ruby

```ruby
def play_pattern(notes, *args)
  play_pattern_timed(notes, 1, *args)
end
```

1. Une fonction commence par `def nom(paramètres)` et se termine par `end`.
2. `notes` (la liste de notes) et `*args` (les options facultatives, comme `amp:`).
3. `play_pattern_timed`, avec une durée de `1` temps pour chaque note.
4. Le bloc `doc` décrit la fonction pour le panneau d'aide de Sonic Pi.

{{% /expand %}}

### Étape 4 - Trouver la version installée de Sonic Pi

Attention : le dépôt cloné à l'étape 1 sert seulement à **lire** le code. Sonic Pi ne l'utilise pas. Le logiciel installé à la partie 1 lit **son propre** fichier `sound.rb`, dans son dossier d'installation : c'est **ce fichier-là** qu'il faut modifier.

1. Fermez Sonic Pi.
2. Repérez le fichier `sound.rb` dans le dossier d'installation :
   - **Windows** : `C:\Program Files\Sonic Pi\app\server\ruby\lib\sonicpi\lang\sound.rb`
   - **macOS** : dans le dossier Applications, faites un clic droit sur Sonic Pi, puis **Afficher le contenu du paquet**, et cherchez `sound.rb`
3. **Faites une copie de sauvegarde** de ce fichier, nommée `sound.rb.bak`, dans le même dossier. Cette copie ne sert qu'en cas de problème : **ne la modifiez pas**, Sonic Pi ne la lit pas.
4. Ouvrez le fichier **original** `sound.rb` (pas la copie `.bak`) dans Visual Studio Code. Sous Windows, il faudra peut-être lancer Visual Studio Code en tant qu'administrateur pour pouvoir enregistrer.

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

Ajoutez votre fonction dans le `sound.rb` **du dossier d'installation** ouvert à l'étape 4 (pas dans le dépôt cloné ni dans la copie `.bak`), juste après la fonction `play_pattern_timed` et son bloc `doc`.

Indices :

- en Ruby, un paramètre facultatif s'écrit `nom = valeur_par_defaut` ;
- `texte.each_char do |c| ... end` permet de parcourir un texte caractère par caractère ;
- en Ruby, on peut écrire une condition à la fin d'une ligne : `commande if condition`.

{{% expand title="**Correction**" %}}

```ruby
def rythme(motif, son = :bd_haus)
  motif.each_char do |c|
    sample son if c == "x"
    sleep 0.25
  end
end
```

{{% /expand %}}

### Étape 6 - Ajouter un accent

Améliorez votre fonction en ajoutant un accent :

- `x` joue un coup normal ;
- `X` (majuscule) joue un coup plus fort (`amp: 2`).

Exemple :

```ruby
rythme "X---x---X---x---"
```

{{% expand title="**Correction**" %}}

```ruby
def rythme(motif, son = :bd_haus)
  motif.each_char do |c|
    sample son if c == "x"
    sample son, amp: 2 if c == "X"
    sleep 0.25
  end
end
```

{{% /expand %}}

### Étape 7 - Tester la modification

1. Enregistrez `sound.rb` (celui du dossier d'installation).
2. Redémarrez Sonic Pi : le fichier est lu au démarrage, cliquer sur **Run** ne suffit pas.
3. Exécutez le programme suivant :

```ruby
use_bpm 120

# Le « boum » grave (grosse caisse)
live_loop :batterie do
  rythme "X---x---X---x---"
end

# Le « tchak » sec (caisse claire)
live_loop :caisse do
  rythme "----x-------x---", :drum_snare_hard
end

# Le « tss » léger (petite cymbale)
live_loop :cymbale do
  rythme "x-x-x-x-x-x-x-x-", :drum_cymbal_closed
end
```

4. Créez ensuite votre propre rythme en combinant au moins trois motifs différents.

Vérifiez que :

- Sonic Pi démarre normalement ;
- la commande `rythme` fonctionne sans erreur dans le journal ;
- les coups `X` sont plus forts que les coups `x` ;
- plusieurs rythmes peuvent jouer en même temps.

### Étape 8 - Proposer la modification avec Git

Modifier le fichier installé permet de tester rapidement. Mais pour partager une nouvelle fonctionnalité avec les développeurs de Sonic Pi, on la code dans le **dépôt cloné**, avec Git.

1. Dans le dépôt cloné à l'étape 1, ouvrez `app/server/ruby/lib/sonicpi/lang/sound.rb`.
2. Copiez-y votre fonction `rythme`, au même endroit que dans le fichier installé.
3. Dans un terminal, à la racine du dépôt, exécutez :

```bash
git diff
```

Git affiche votre modification : les lignes ajoutées commencent par un `+`.

C'est exactement ce qu'on enverrait aux développeurs de Sonic Pi dans une **pull request** pour proposer d'ajouter la commande au logiciel officiel.

{{% expand title="**Correction**" %}}

Extrait de ce que Git affiche :

```text
diff --git a/app/server/ruby/lib/sonicpi/lang/sound.rb b/app/server/ruby/lib/sonicpi/lang/sound.rb
+      def rythme(motif, son = :bd_haus)
+        motif.each_char do |c|
+          sample son if c == "x"
+          sample son, amp: 2 if c == "X"
+          sleep 0.25
+        end
+      end
```

Le dépôt cloné sert donc deux fois : au début pour **explorer** le code, et à la fin pour **proposer** la modification.

{{% /expand %}}

### Dépannage

| Problème                            | Solution                                                                                             |
| ----------------------------------- | ---------------------------------------------------------------------------------------------------- |
| Sonic Pi ne démarre plus            | Une erreur de syntaxe Ruby s'est glissée. Restaurez la copie de sauvegarde, puis corrigez votre code |
| `undefined method 'rythme'`         | Sonic Pi n'a pas été redémarré, ou la fonction a été ajoutée dans le dépôt cloné ou dans la copie `.bak` au lieu du `sound.rb` du dossier d'installation |
| Impossible d'enregistrer `sound.rb` | Ouvrez Visual Studio Code en tant qu'administrateur                                                  |
| Aucun son                           | Vérifiez que le motif contient bien des `x` et que le nom du son commence par `:`                    |

### Validation

L'activité est réussie lorsque :

- le dépôt est cloné correctement ;
- la structure du projet a été explorée ;
- vous êtes capable d'expliquer la structure d'une fonction existante ;
- la fonction `rythme` est ajoutée ;
- l'accent `X` fonctionne ;
- un rythme à au moins trois couches est joué sans erreur ;
- `git diff` affiche la fonction ajoutée dans le dépôt cloné.
