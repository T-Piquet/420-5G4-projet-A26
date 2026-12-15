+++
title = "Atelier"
weight = 3
+++

## Rappel : qu'est-ce que le Byte-Pair Encoding (BPE) ?

Un réseau de neurones ne manipule que des nombres et des opérations matricielles : il ne peut pas comprendre directement ce qu'il y a dans votre frigidaire ni lire le texte brut tel quel. La tokenisation sert donc à traduire les phrases humaines en unités numériques (*tokens* et identifiants) que la machine peut traiter.

Avec la tokenisation par mots, chaque forme différente d'un mot ou chaque faute de frappe peut faire exploser le vocabulaire ou envoyer le mot vers le jeton inconnu `<UNK>` (pour *unknown*), ce qui entraîne de la surcharge mémoire, des mots hors vocabulaire (OOV) et une généralisation insuffisante. À l'inverse, découper uniquement en caractères perd une partie des regroupements utiles et allonge beaucoup les séquences.

La tokenisation par sous-mots (*Subword Tokenisation*) fait le pont entre les mots et les caractères : elle garde les unités fréquentes et découpe les mots rares, nouveaux ou composés (comme *chanterons* qui contient *chant*). Le **Byte-Pair Encoding (BPE)**, d'abord conçu pour la compression de données, permet d'apprendre ces découpages en regroupant progressivement les paires de symboles adjacents les plus fréquentes dans un corpus d'apprentissage :

1. **Initialiser le vocabulaire :** découper chaque mot en unités de base (souvent des caractères), avec ou sans marqueur de fin de mot (comme `</w>`) pour garder l'information des frontières.
2. **Compter les paires adjacentes :** compter combien de fois chaque paire de symboles côte à côte apparaît dans le corpus.
3. **Fusionner la paire la plus fréquente :** réunir la paire qui revient le plus souvent pour créer un nouveau jeton et mettre à jour le corpus.
4. **Répéter l'opération :** refaire le comptage et la fusion jusqu'à atteindre le nombre de fusions (`num_merges`) ou la taille de vocabulaire voulue.

Dans ce laboratoire, vous allez coder et faire tourner un algorithme de tokenisation où vous pouvez jouer avec plusieurs paramètres pour voir comment le découpage change selon le contexte.


## Consignes du laboratoire

### 1. Découverte des modes de découpage
- Télécharger le fichier `tokenizer_lab.py` (au bas de la page) et complétez d'abord les modes de base (`"word"`, `"char"` et `"bpe"`).
- Testez une phrase contenant des accents, une apostrophe, des chiffres (comme `1234` ou `2026`) et une faute de frappe (par exemple `"algoritme"`).
- Regardez la liste des jetons obtenus, le nombre total de jetons et l'apparition de `<UNK>` lorsqu'un mot ne se trouve pas dans le vocabulaire connu.

### 2. Construction du BPE paramétrable
Complétez l'entraînement (`train_bpe`) et le découpage (`tokenize_bpe`) afin de faire fonctionner ces paramètres :

- **`num_merges`** : nombre de fusions à effectuer pendant l'apprentissage BPE (ex. `0`, `10`, `30`).
- **`case_sensitive`** : si `True`, garde la distinction entre majuscules et minuscules ; si `False`, passe le texte en minuscules.
- **`end_of_word_marker`** : si `True`, ajoute un marqueur de fin de mot (`</w>`) pour repérer la fin des mots.
- **`split_digits`** : si `True`, sépare chaque chiffre individuellement (ex. `1234` → `1`, `2`, `3`, `4`) ; si `False`, laisse le découpage se faire selon le texte et les fusions.

### 3. Expérimentations avec les paramètres
Faites plusieurs essais sur un petit corpus d'entraînement et une phrase de test en changeant **un seul paramètre à la fois** :

- **Impact de `num_merges` :** comparez `0`, `10` et `40` fusions et observez comment évolue le nombre de jetons.
- **Impact de `case_sensitive` :** comparez `True` et `False` sur des phrases avec des majuscules en début de phrase ou des mots avec accents.
- **Impact de `split_digits` :** comparez `False` et `True` sur des nombres (`1234`, `2026`) ou des chaînes précises.
- **Impact de `end_of_word_marker` :** comparez `True` et `False` sur des mots qui partagent une racine ou un radical (comme `chant` et `chanterons`).

### 4. Coût des jetons et synthèse
- Comparez deux configurations sur un texte court qui mélange des mots variés et des chiffres : repérez celle qui produit le plus de jetons et expliquez pourquoi.
- Faites le lien avec les défis de la tokenisation : contrainte de contexte, coût en ressources ou en jetons et limites du découpage.
- Écrivez une courte synthèse (5 à 8 lignes) sur le réglage qui vous semble le plus adapté selon le type de texte.


## Livrables attendus

1. Votre fichier Python complété (`tokenizer_lab.py`).
2. Un tableau comparatif d'au moins **4 configurations** avec les paramètres testés, le nombre de jetons, la présence ou non de `<UNK>` et une courte observation.
3. Votre synthèse (5 à 8 lignes) expliquant comment les paramètres influencent le découpage et le nombre de jetons.


## Code de départ (`tokenizer_lab.py`) (Fichier présent eu bas de la page)

```python
from collections import Counter

UNK_TOKEN = "<UNK>"
EOW_MARKER = "</w>"


def preprocess_text(
    text: str,
    case_sensitive: bool = True,
    split_digits: bool = False,
) -> str:
    """Prétraite le texte selon les paramètres de casse et de chiffres."""
    # TODO: Si not case_sensitive, convertir text en minuscules.
    # TODO: Si split_digits, séparer chaque chiffre individuellement
    #       (ex. "2026" -> "2 0 2 6").
    raise NotImplementedError("À compléter dans preprocess_text")


def tokenize_word(text: str, vocab: set[str] | None = None) -> list[str]:
    """Découpe le texte en mots (avec gestion optionnelle de <UNK>)."""
    # TODO: Découper le texte en mots.
    # TODO: Si vocab est fourni, remplacer les mots absents de vocab par UNK_TOKEN.
    raise NotImplementedError("À compléter dans tokenize_word")


def tokenize_char(text: str) -> list[str]:
    """Découpe le texte caractère par caractère."""
    # TODO: Retourner la liste des caractères du texte.
    raise NotImplementedError("À compléter dans tokenize_char")


def word_to_symbols(word: str, end_of_word_marker: bool = True) -> list[str]:
    """Convertit un mot en liste de symboles initiaux."""
    # TODO: Transformer le mot en liste de caractères.
    # TODO: Si end_of_word_marker est True, ajouter EOW_MARKER à la fin.
    raise NotImplementedError("À compléter dans word_to_symbols")


def get_pair_stats(corpus_tokens: list[list[str]]) -> Counter[tuple[str, str]]:
    """Compte la fréquence de chaque paire de symboles adjacents."""
    # TODO: Parcourir chaque séquence de symboles et compter les paires (s_i, s_{i+1}).
    raise NotImplementedError("À compléter dans get_pair_stats")


def merge_pair_in_corpus(
    corpus_tokens: list[list[str]],
    pair: tuple[str, str],
) -> list[list[str]]:
    """Fusionne toutes les occurrences d'une paire adjacente dans le corpus."""
    # TODO: Remplacer chaque occurrence adjacente de pair par pair[0] + pair[1].
    raise NotImplementedError("À compléter dans merge_pair_in_corpus")


def train_bpe(
    training_texts: list[str],
    num_merges: int = 20,
    case_sensitive: bool = True,
    end_of_word_marker: bool = True,
    split_digits: bool = False,
) -> tuple[list[tuple[str, str]], set[str]]:
    """Apprend une liste ordonnée de fusions BPE et retourne (merges, vocab)."""
    # TODO: Prétraiter training_texts avec preprocess_text.
    # TODO: Construire la liste initiale des séquences de symboles via word_to_symbols.
    # TODO: Boucler num_merges fois :
    #       1) compter les paires avec get_pair_stats
    #       2) choisir la paire la plus fréquente (arrêter si aucune paire)
    #       3) ajouter la paire à merges et mettre à jour le corpus avec merge_pair_in_corpus
    # TODO: Construire et retourner (merges, vocab).
    raise NotImplementedError("À compléter dans train_bpe")


def tokenize_bpe(
    text: str,
    merges: list[tuple[str, str]],
    case_sensitive: bool = True,
    end_of_word_marker: bool = True,
    split_digits: bool = False,
) -> list[str]:
    """Tokenise un texte en appliquant les fusions BPE apprises."""
    # TODO: Prétraiter text avec preprocess_text.
    # TODO: Découper en mots et convertir chaque mot avec word_to_symbols.
    # TODO: Appliquer les fusions de `merges` dans l'ordre sur chaque séquence.
    # TODO: Aplatir et retourner la liste finale des jetons.
    raise NotImplementedError("À compléter dans tokenize_bpe")


def run_tokenizer(
    text: str,
    mode: str = "bpe",
    num_merges: int = 20,
    case_sensitive: bool = True,
    end_of_word_marker: bool = True,
    split_digits: bool = False,
    training_texts: list[str] | None = None,
    word_vocab: set[str] | None = None,
) -> list[str]:
    """Point d'entrée unifié selon le mode ('word', 'char', 'bpe')."""
    if mode == "word":
        processed = preprocess_text(
            text, case_sensitive=case_sensitive, split_digits=split_digits
        )
        return tokenize_word(processed, vocab=word_vocab)
    if mode == "char":
        processed = preprocess_text(
            text, case_sensitive=case_sensitive, split_digits=split_digits
        )
        return tokenize_char(processed)
    if mode == "bpe":
        corpus = training_texts if training_texts is not None else [text]
        merges, _ = train_bpe(
            corpus,
            num_merges=num_merges,
            case_sensitive=case_sensitive,
            end_of_word_marker=end_of_word_marker,
            split_digits=split_digits,
        )
        return tokenize_bpe(
            text,
            merges=merges,
            case_sensitive=case_sensitive,
            end_of_word_marker=end_of_word_marker,
            split_digits=split_digits,
        )
    raise ValueError(f"Mode inconnu : {mode}")


if __name__ == "__main__":
    sample_corpus = [
        "Bonjour le monde de l'informatique et des algorithmes en 2026.",
        "Nous chanterons ensemble et nous allons chanter avec joie.",
        "Un chat et un chien jouent avec 1234 blocs dans le studio.",
    ]
    test_sentence = "Bonjour, chanterons-nous en 2026 avec un algoritme ?"

    for cfg in [
        {"mode": "word", "case_sensitive": True, "split_digits": False},
        {"mode": "char", "case_sensitive": True, "split_digits": False},
        {
            "mode": "bpe",
            "num_merges": 15,
            "case_sensitive": False,
            "end_of_word_marker": True,
            "split_digits": True,
        },
    ]:
        tokens = run_tokenizer(
            test_sentence,
            training_texts=sample_corpus,
            # Retire "mode" de cfg pour éviter un doublon avec mode=cfg["mode"] plus bas,
            # puis ** décompresse les autres paramètres de cfg en arguments nommés.
            **{k: v for k, v in cfg.items() if k != "mode"},
            mode=cfg["mode"],
        )
        print(cfg)
        print(f"Nombre de jetons : {len(tokens)} -> {tokens}\n")

```

## Voici le fichier
> [**tokenizer_lab.py**](tokenizer_lab.py)

## Solution 
> [!warning]- Solution
> [**solution.py**](solution.py)

>Le code fournit à été réalisé à l'aide de https://www.geeksforgeeks.org/