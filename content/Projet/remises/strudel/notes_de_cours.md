+++
title = "Notes de cours"
weight = 2
+++

> [!info] État du document
> Dossier et plan arrêtés. La rédaction est la prochaine étape : 2 000 à 5 000 mots, public de cinquième session, en français.
>
> La structure ci-dessous est celle validée pour la suite ; le corpus est celui de la [veille technologique](../veille_techno/).

## Public cible et objectifs

Étudiantes et étudiants de cinquième session en informatique : bon bagage en programmation (algorithmique, structures de données, un langage impératif et un langage orienté objet), aucune connaissance du live coding ni de Tidal Cycles.

À la fin des notes, la personne doit être capable de :

- expliquer ce qu'est un motif dans Strudel et pourquoi un motif est une fonction du temps ;
- lire et écrire la mini-notation ;
- construire un morceau simple avec plusieurs couches, des effets et une structure ;
- expliquer le trajet du code jusqu'au son (transpilation, ordonnanceur, Web Audio) ;
- situer Strudel par rapport à Tidal Cycles, Sonic Pi et un DAW ;
- nommer les limites de l'outil et les obligations de sa licence AGPL.

## Plan prévu

1. **Le live coding** — définition, manifeste TOPLAP, algorave, place du code comme instrument.
2. **D'où vient Strudel** — Tidal Cycles en Haskell, SuperDirt, le port JavaScript de 2022, le papier ICLC 2023.
3. **Le temps dans Strudel** — cycles, `setcpm`, événements (*haps*), requête pure `queryArc`, latence.
4. **La mini-notation** — séquence, sous-séquences, répétition, accélération, ralentissement, allongement, silence, parallèle.
5. **Les motifs comme fonctions** — transformation, composition, `stack`, `fast`, `slow`, `rev`, `ply`, `off`, `jux`.
6. **Le son** — `superdough`, échantillons, banques, synthés, effets, chargement paresseux.
7. **L'architecture** — transpilation, analyse de la mini-notation, ordonnanceur, sorties Web Audio, MIDI, OSC.
8. **Écosystème et licence** — paquets npm, hébergement Codeberg, AGPL-3.0 et partage du code.
9. **Cas d'utilisation** — performance (algorave), enseignement, composition en studio, visuels avec Hydra.
10. **Limites** — latence de 50 à 150 ms, dépendance au navigateur, outil qui n'est pas un DAW, courbe d'apprentissage de la notation.

## Corpus de départ

Les sources primaires retenues, détaillées et justifiées dans la veille :

- l'atelier officiel Strudel et son récapitulatif ;
- le manuel technique, page REPL ;
- les pages Samples, FAQ et « Strudel in your Project » ;
- le dépôt Codeberg et les notes de version ;
- la documentation Tidal Cycles et le papier ICLC 2023.

## À faire

- [ ] Rédiger les sections 1 à 5 (fondements).
- [ ] Rédiger les sections 6 à 8 (son et architecture).
- [ ] Rédiger les sections 9 et 10 (usages et limites).
- [ ] Ajouter les exemples de code et la bibliographie finale.
- [ ] Vérifier le nombre de mots et la correction du français.
