+++
title = "Atelier"
weight = 3
+++

## Objectifs

À la fin de l'atelier, vous saurez :

- écrire et modifier un rythme en direct dans le REPL Strudel ;
- lire et composer avec la mini-notation ;
- utiliser des notes, des gammes, des échantillons et des effets ;
- construire un morceau à plusieurs couches avec une structure de huit cycles ;
- expliquer ce qui se passe entre l'appui sur `Ctrl` + `Entrée` et le son qui sort des haut-parleurs.

## Partie 1 — La batterie interactive (15 min)

Cette partie se fait directement dans cette page, sans Docker. Clique sur les éléments de la batterie pour construire une séquence : le code s'écrit sous l'image et se joue avec le bouton **Écouter**. Le REPL reste modifiable comme n'importe quel éditeur Strudel.

{{< labo-batterie >}}

1. Clique trois fois sur la grosse caisse (`bd`), puis une fois sur la caisse claire (`sd`) : le code devient `s("bd bd bd sd")`.
2. Ajoute le charley (`hh`). La séquence se resserre dans le cycle : plus il y a d'éléments, plus chacun est court.
3. Maintiens `Maj` et clique sur la caisse claire : c'est `rim` qui s'écrit. Même principe pour `hh` → `oh` et `rd` → `cr`.
4. Clique sur **Espace** pour insérer un silence (`~`). Le cycle garde la même durée, mais les frappes suivantes sont décalées : c'est ce qui crée de l'espace dans le rythme.
5. Change le champ **BPM** (120 par défaut) et réécoute. Pendant la lecture, le nouveau tempo s'applique sans arrêter la musique.
6. Écoute, puis retire des sons avec `↶ Retirer`. Une fois la lecture lancée, chaque clic met à jour le son en direct.
7. Quand la séquence te plaît, ajoute une banque de batterie à la fin du code : `.bank("RolandTR909")`.

> [!tip] Aide setcpm() et BPM
> `setcpm()` donne le tempo global en cycles par minute. Exemple : `setcpm(60)` exécute 1 cycle par seconde.
>
> Le champ **BPM** du pad écrit `setcpm(BPM/4)` : à 120 BPM en 4/4, un cycle de 4 temps dure 2 secondes, donc `setcpm(30)`.

> [!warning] Le pad régénère le code
> Chaque clic sur la batterie réécrit entièrement le motif. Les modifications faites à la main dans l'éditeur (comme `.bank(...)`) sont perdues au clic suivant : termine les clics avant de personnaliser le code.

> [!tip] Ce que tu viens d'écrire
> `s` choisit un son par son nom (`bd`, `sd`, `hh`, `cp`, `rim`, `oh`, `rd`, `cr`). `bank` choisit une machine à rythmes complète, `n` sélectionne un échantillon dans une série. Le nombre après `:` fait la même chose dans la chaîne, par exemple `hh:2`.
