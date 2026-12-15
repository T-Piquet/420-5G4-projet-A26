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