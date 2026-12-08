+++
title = "Veille technologique"
weight = 1
+++

Cette veille documente la façon dont le sujet a été cartographié : les requêtes envoyées à un assistant doté d'un accès web, les résultats obtenus, leur vérification dans les sources primaires, puis le corpus retenu pour les notes de cours et l'atelier.

## Outils et conditions de la veille

| Élément | Valeur                                                                                                                                                |
| ------- | ----------------------------------------------------------------------------------------------------------------------------------------------------- |
| Outil   | Assistant de codage `omp`, avec l'outil de recherche web et la lecture directe des pages                                                              |
| Modèle  | `openrouter/deepseek-flash-latest` (étiquette roulante : la version numérique exacte n'est pas exposée, ce qui interdit une reproductibilité stricte) |
| Mode    | Recherche web, puis ouverture manuelle des pages trouvées (pas de « deep research » automatique en plusieurs étapes)                                  |

## Première requête : cartographier le sujet

Requête exacte envoyée :

```text
Fais une recherche poussée sur Strudel. Je veux savoir comment ça marche en arrière, c'est quoi les versions, la licence pis la différence entre le site et les paquets npm. C'est pour un cours, donc donne-moi les sources.
```

Résultat généré (synthèse produite à partir des pages renvoyées, reformulée ici) :

- Strudel est un environnement de live coding musical qui tourne dans le navigateur, portage en JavaScript du langage de motifs Tidal Cycles.
- Le projet est présenté comme collectif et open source, avec une documentation interactive et un atelier d'initiation.
- Le dépôt principal est sur Codeberg (`uzu/strudel`) ; un dépôt GitHub `tidalcycles/strudel` existe aussi.
- Il existe un article scientifique présenté à l'International Conference on Live Coding (ICLC) en 2023.
- Le blog du projet publie des notes de version, la plus détaillée étant la 1.2.0 (mai 2025).
- Une version « warm » sert de canal de développement.
- L'outil s'utilise sans installation, directement sur `strudel.cc`.

Pages effectivement renvoyées par la recherche :

| Page                                                                                                         | Ce qu'elle apporte                    |
| ------------------------------------------------------------------------------------------------------------ | ------------------------------------- |
| [codeberg.org/uzu/strudel](https://codeberg.org/uzu/strudel)                                                 | dépôt principal, description, licence |
| [github.com/tidalcycles/strudel](https://github.com/tidalcycles/strudel)                                     | ancien dépôt, redirige vers Codeberg  |
| [strudel.cc/learn/](https://strudel.cc/learn/)                                                               | documentation « Getting Started »     |
| [strudel.cc/workshop/getting-started/](https://strudel.cc/workshop/getting-started/)                         | atelier officiel                      |
| [strudel.cc/blog](https://strudel.cc/blog)                                                                   | notes de version                      |
| [zenodo.org/records/7842142](https://zenodo.org/records/7842142)                                             | article ICLC 2023                     |
| [algorithmicpattern.org](https://algorithmicpattern.org/2023/05/15/strudel-live-coding-patterns-on-the-web/) | billet d'Alex McLean sur le papier    |

La synthèse est correcte sur la carte générale, mais elle reste une carte : aucune architecture, aucune version, aucun détail sur la licence, aucune distinction entre le site et les paquets npm. Elle ne suffit pas pour un cours.

## Discussion critique de la réponse

**Ce qui manque.** La première synthèse ne dit rien de l'architecture (comment le code devient du son), rien de la licence AGPL et de ses conséquences, rien des versions, rien des limites (latence, dépendance au navigateur). Elle ne permet pas non plus de distinguer le REPL officiel de la bibliothèque embarquable.

**Comparaison avec un moteur de recherche classique.** Les deux passes ont utilisé un moteur ; la différence vient de la reformulation. La synthèse regroupe des résultats hétérogènes et gomme les contradictions, alors que la lecture des pages oblige à voir que la page Releases de Codeberg n'est pas à jour et que le dépôt GitHub est un cul-de-sac.

**Comparaison avec les sources primaires.** Trois vérifications ont changé la compréhension du sujet :

1. Le dépôt GitHub `tidalcycles/strudel` ne contient plus qu'un fichier `MOVED_TO_CODEBERG.md` : le développement est sur Codeberg.
2. La page Releases de Codeberg affiche encore 1.2.4 (10 septembre 2025) comme dernière version, alors que npm publie déjà `@strudel/repl` 1.4.0 et `@strudel/core` 1.3.0. La « dernière version » dépend donc de la source consultée.
3. Le manuel technique explique l'ordonnancement (requêtes toutes les 50 ms, latence minimale de 100 ms) : c'est le genre de détail qu'aucune synthèse de recherche ne donne.

**Un second modèle ?** Non. La vérification a été faite contre le code et le registre npm plutôt que contre un autre LLM, parce que deux modèles peuvent partager la même erreur et qu'aucun ne remplace la source primaire. C'est un choix méthodologique, pas une économie.

## Audit des citations

Les affirmations ont été confrontées aux pages ouvertes. Verdicts :

| Affirmation                                                  | Source d'origine       | Vérification                                                                                                                                  | Verdict                                                           |
| ------------------------------------------------------------ | ---------------------- | --------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------- |
| Strudel est un portage JavaScript de Tidal Cycles            | doc, dépôt             | confirmé par la doc et le papier ICLC                                                                                                         | exact                                                             |
| Le projet a été initié en 2022 par Alex McLean et Felix Roos | doc                    | la doc le dit ; le billet d'Alex précise qu'il a commencé le port début 2022 et que Felix l'a rejoint « en une ou deux semaines »             | exact, mais la formulation « initié par les deux » lisse le récit |
| Le dépôt est sur GitHub                                      | résultats de recherche | le dépôt GitHub ne contient plus qu'un renvoi vers Codeberg                                                                                   | périmé                                                            |
| Le synthé intégré est « basique » (Hackaday)                 | presse                 | la doc décrit `superdough` : échantillonneur, synthés, effets, granularité ; un commentaire sous l'article corrige explicitement cette phrase | faux                                                              |
| Strudel peut piloter Sonic Pi en OSC (Hackaday)              | presse                 | la doc ne documente que SuperDirt comme sortie OSC ; aucune page officielle ne décrit Sonic Pi                                                | non étayé                                                         |
| La dernière version est 1.2.4                                | page Releases          | npm publie 1.4.0 pour `@strudel/repl` et 1.3.0 pour `@strudel/core`                                                                           | incomplet                                                         |
| Licence AGPL-3.0                                             | dépôt, npm, doc        | confirmé partout                                                                                                                              | exact                                                             |
| Aucune installation n'est requise                            | doc                    | vrai pour `strudel.cc` ; faux pour l'embarquement local, qui demande un serveur et un bundle                                                  | vrai avec nuance                                                  |

**Ce que l'audit apprend.** La presse spécialisée extrapole : Hackaday comprend bien l'idée du live coding, mais sous-évalue le moteur audio et invente une intégration Sonic Pi. Une synthèse générée à partir de ces articles hériterait de ces erreurs. À l'inverse, la documentation officielle est fiable sur les faits et muette sur les comparaisons.

## Comparaison méthodologique

| Critère              | Recherche web (moteur)                           | Documentation officielle                          | Dépôt et registre npm                          |
| -------------------- | ------------------------------------------------ | ------------------------------------------------- | ---------------------------------------------- |
| Force                | carte du domaine, actualité, communauté          | vocabulaire, exemples, comportement attendu       | vérité du code, versions, licence, activité    |
| Faiblesse            | SEO, articles de presse, liens morts             | dispersée, pas de vue d'ensemble, pas de critique | nécessite de lire du code ou des manifestes    |
| Fraîcheur            | bonne sur l'actualité, mauvaise sur les versions | bonne sur le site, en retard sur les paquets      | la meilleure                                   |
| Usage dans ce projet | découverte du sujet et de la communauté          | notes de cours et atelier                         | vérification des versions et de l'architecture |

Aucune colonne ne suffit seule. La veille retenue est celle qui croise les trois.

## Plan de recherche retenu

Étendue : quatre axes, pas plus.

1. **Fondements** : Tidal Cycles, la notion de motif, les cycles, la mini-notation.
2. **Architecture** : transpilation du code, ordonnanceur, `superdough`, les paquets npm.
3. **Pratique musicale** : échantillons, synthés, effets, structure d'un morceau.
4. **Écosystème** : licence, communauté, sorties MIDI/OSC, visualisation.

Profondeur : on s'arrête à l'API publique et au manuel technique. On ne traite ni le DSP interne de `superdough`, ni l'implémentation Haskell de Tidal, ni l'ensemble des fonctions de motifs (il y en a plusieurs centaines). Un cours de 2 000 à 5 000 mots ne peut pas être une référence exhaustive ; il doit donner les fondements et des cas d'utilisation.

## Source pivot

La ressource de référence qui reprend la synthèse en détail est l'**atelier officiel** ([strudel.cc/workshop/getting-started](https://strudel.cc/workshop/getting-started/)), complété par le **manuel technique**, en particulier la page [REPL](https://strudel.cc/technical-manual/repl/) pour l'architecture.

Pourquoi elle : elle est écrite par les mainteneurs, elle est interactive (les exemples s'écoutent), elle couvre la progression pédagogique et elle est versionnée avec le code. Le papier ICLC 2023 ([DOI 10.5281/zenodo.7842142](https://doi.org/10.5281/zenodo.7842142)) sert de source pour la genèse et les intentions de conception, pas pour l'API.

## Corpus pour les notes de cours

| Source                                                                                                                           | Type                     | Ce qu'on en retient                                     |
| -------------------------------------------------------------------------------------------------------------------------------- | ------------------------ | ------------------------------------------------------- |
| [Workshop Strudel](https://strudel.cc/workshop/getting-started/) et ses chapitres                                                | documentation officielle | progression, syntaxe, exemples                          |
| [Workshop Recap](https://strudel.cc/workshop/recap/)                                                                             | documentation officielle | tableau récapitulatif de la mini-notation et des effets |
| [Manuel technique – REPL](https://strudel.cc/technical-manual/repl/)                                                             | documentation officielle | transpilation, ordonnanceur, latence, sorties           |
| [Samples](https://strudel.cc/learn/samples/) et [FAQ](https://strudel.cc/learn/faq/)                                             | documentation officielle | échantillons, banques, licence, hors-ligne              |
| [Using Strudel in your Project](https://strudel.cc/technical-manual/project-start/)                                              | documentation officielle | intégration, `strudel-editor`, AGPL                     |
| [Dépôt Codeberg](https://codeberg.org/uzu/strudel) et [releases](https://codeberg.org/uzu/strudel/releases)                      | code source              | architecture réelle, versions, activité                 |
| [npm @strudel/core](https://www.npmjs.com/package/@strudel/core) et [@strudel/repl](https://www.npmjs.com/package/@strudel/repl) | registre                 | versions publiées, téléchargements, licence             |
| [Tidal Cycles – documentation](https://tidalcycles.org/docs/)                                                                    | documentation officielle | origine Haskell, SuperDirt, histoire                    |
| [Papier ICLC 2023](https://doi.org/10.5281/zenodo.7842142)                                                                       | article scientifique     | genèse, intentions, comparaison avec Tidal              |
| [awesome-livecoding (TOPLAP)](https://codeberg.org/toplap/awesome-livecoding/)                                                   | communauté               | paysage du live coding, autres outils                   |
| [Hackaday, 16 octobre 2025](https://hackaday.com/2025/10/16/live-coding-techno-with-strudel/)                                    | presse                   | réception grand public, à citer avec recul              |
| [r/livecoding — « Strudel vs Sonic Pi »](https://www.reddit.com/r/livecoding/comments/1oc71oo/strudel_vs_sonic_pi/), 21 octobre 2025 | forum communautaire      | comparatif de praticiens : matériel, dépendance au navigateur, apprentissage |

Choix assumé : la documentation officielle et le code passent avant la presse. Les articles de presse servent à documenter la réception, jamais à établir un fait technique.

## Suivre la technologie

Veille continue, à refaire au moins une fois par mois :

- **Versions** : [RSS des releases Codeberg](https://codeberg.org/uzu/strudel/releases.rss) et pages npm des paquets `@strudel/*`. C'est la source la plus fiable pour savoir ce qui a changé.
- **Canal de développement** : [warm.strudel.cc](https://warm.strudel.cc/), qui contient les fonctionnalités non stabilisées.
- **Blog** : [strudel.cc/blog](https://strudel.cc/blog) et son [RSS](https://strudel.cc/rss.xml). Le blog est en retard sur les releases : ne pas s'y fier seul.
- **Communauté** : le [Discord officiel](https://discord.com/invite/HGEdXmRkzT) (lien donné dans la FAQ), où passent les annonces et les retours d'utilisation.
- **YouTube** : la chaîne [Switch Angel](https://www.youtube.com/channel/UCmHz7DQbbkcY_UoWY8bBJLw), contributrice majeure du projet, et la [playlist de tutoriels Strudel](https://www.youtube.com/playlist?list=PLY9reO_9KeE9fJIsgeYN_QkEO46QxDPPP). Utile pour voir la pratique réelle, pas seulement l'API.
- **Reddit** : [r/livecoding](https://www.reddit.com/r/livecoding/) — le fil [« Strudel vs Sonic Pi »](https://www.reddit.com/r/livecoding/comments/1oc71oo/strudel_vs_sonic_pi/) (21 octobre 2025) donne un comparatif de praticiens : les deux outils sont jugés accessibles aux débutants, Sonic Pi est plus rapide sur du vieux matériel, Strudel ne demande aucune installation mais dépend du navigateur. Un signal de communauté, pas une source technique.
- **Presse** : Hackaday, Hacker News et les commentaires d'articles servent de signal de réception. Ils corrigent parfois l'article lui-même, comme celui sur `superdough`.
- **Financement** : [OpenCollective Tidal Cycles](https://opencollective.com/tidalcycles), qui finance le développement de Strudel et de Tidal.

Indicateurs d'état de la communauté relevés le 8 décembre 2026 :

| Indicateur                            | Valeur                                                                 |
| ------------------------------------- | ---------------------------------------------------------------------- |
| Étoiles de l'ancien dépôt GitHub      | 3 051 (dépôt désormais archivé/déplacé)                                |
| Forks Codeberg                        | 375                                                                    |
| Téléchargements npm hebdomadaires     | 37 K (`@strudel/core`), 27 K (`@strudel/web`), 4,2 K (`@strudel/repl`) |
| Dernières notes de version détaillées | 1.2.2 (29 mai 2025), 1.2.3 (18 août 2025), 1.2.4 (10 septembre 2025)   |
| Dernière version publiée sur npm      | `@strudel/repl` 1.4.0, `@strudel/core` 1.3.0                           |
