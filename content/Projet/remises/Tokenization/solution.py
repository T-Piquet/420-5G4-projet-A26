from collections import Counter
import re

UNK_TOKEN = "<UNK>"
EOW_MARKER = "</w>"


def preprocess_text(
    text: str,
    case_sensitive: bool = True,
    split_digits: bool = False,
) -> str:
    """Prétraite le texte selon les paramètres de casse et de chiffres."""
    result = text if case_sensitive else text.lower()
    if split_digits:
        # Sépare chaque chiffre individuellement (ex. "2026" -> "2 0 2 6")
        result = re.sub(r"\d", lambda m: f" {m.group(0)} ", result)
    return result


def _split_words(text: str) -> list[str]:
    """Découpe le texte en mots tout en isolant la ponctuation de base."""
    return re.findall(r"\w+|[^\w\s]", text)


def tokenize_word(text: str, vocab: set[str] | None = None) -> list[str]:
    """Découpe le texte en mots (avec gestion optionnelle de <UNK>)."""
    words = _split_words(text)
    if vocab is None:
        return words
    return [w if w in vocab else UNK_TOKEN for w in words]


def tokenize_char(text: str) -> list[str]:
    """Découpe le texte caractère par caractère."""
    return list(text)


def word_to_symbols(word: str, end_of_word_marker: bool = True) -> list[str]:
    """Convertit un mot en liste de symboles initiaux."""
    symbols = list(word)
    if end_of_word_marker and re.match(r"^\w+$", word):
        symbols.append(EOW_MARKER)
    return symbols


def get_pair_stats(corpus_tokens: list[list[str]]) -> Counter[tuple[str, str]]:
    """Compte la fréquence de chaque paire de symboles adjacents."""
    pairs: Counter[tuple[str, str]] = Counter()
    for seq in corpus_tokens:
        for i in range(len(seq) - 1):
            pairs[(seq[i], seq[i + 1])] += 1
    return pairs


def merge_pair_in_corpus(
    corpus_tokens: list[list[str]],
    pair: tuple[str, str],
) -> list[list[str]]:
    """Fusionne toutes les occurrences d'une paire adjacente dans le corpus."""
    a, b = pair
    merged_symbol = a + b
    updated_corpus: list[list[str]] = []

    for seq in corpus_tokens:
        new_seq: list[str] = []
        i = 0
        while i < len(seq):
            if i < len(seq) - 1 and seq[i] == a and seq[i + 1] == b:
                new_seq.append(merged_symbol)
                i += 2
            else:
                new_seq.append(seq[i])
                i += 1
        updated_corpus.append(new_seq)

    return updated_corpus


def _build_vocab_from_corpus(corpus_tokens: list[list[str]]) -> set[str]:
    """Extrait l'ensemble des jetons présents dans le corpus tokenisé."""
    vocab: set[str] = set()
    for seq in corpus_tokens:
        vocab.update(seq)
    return vocab


def train_bpe(
    training_texts: list[str],
    num_merges: int = 20,
    case_sensitive: bool = True,
    end_of_word_marker: bool = True,
    split_digits: bool = False,
) -> tuple[list[tuple[str, str]], set[str]]:
    """Apprend une liste ordonnée de fusions BPE et retourne (merges, vocab)."""
    corpus_tokens: list[list[str]] = []
    for line in training_texts:
        processed = preprocess_text(
            line, case_sensitive=case_sensitive, split_digits=split_digits
        )
        for word in _split_words(processed):
            corpus_tokens.append(word_to_symbols(word, end_of_word_marker=end_of_word_marker))

    merges: list[tuple[str, str]] = []
    for _ in range(max(0, num_merges)):
        stats = get_pair_stats(corpus_tokens)
        if not stats:
            break
        best_pair, _ = stats.most_common(1)[0]
        merges.append(best_pair)
        corpus_tokens = merge_pair_in_corpus(corpus_tokens, best_pair)

    vocab = _build_vocab_from_corpus(corpus_tokens)
    return merges, vocab


def tokenize_bpe(
    text: str,
    merges: list[tuple[str, str]],
    case_sensitive: bool = True,
    end_of_word_marker: bool = True,
    split_digits: bool = False,
) -> list[str]:
    """Tokenise un texte en appliquant les fusions BPE apprises."""
    processed = preprocess_text(
        text, case_sensitive=case_sensitive, split_digits=split_digits
    )
    seq_list: list[list[str]] = [
        word_to_symbols(word, end_of_word_marker=end_of_word_marker)
        for word in _split_words(processed)
    ]

    for pair in merges:
        seq_list = merge_pair_in_corpus(seq_list, pair)

    tokens: list[str] = []
    for seq in seq_list:
        tokens.extend(seq)
    return tokens


def run_tokenizer(
    text: str,
    mode: str = "bpe",
    num_merges: int = 20,
    case_sensitive: bool = True,
    end_of_word_marker: bool = True,
    split_digits: bool = False,
    training_texts: list[str] | None = None,
    word_vocab: set[str] | None = None,
) -> tuple[list[str], set[str] | None]:
    """Point d'entrée unifié retournant (tokens, vocab_appris_ou_none)."""
    if mode == "word":
        processed = preprocess_text(
            text, case_sensitive=case_sensitive, split_digits=split_digits
        )
        return tokenize_word(processed, vocab=word_vocab), word_vocab
    if mode == "char":
        processed = preprocess_text(
            text, case_sensitive=case_sensitive, split_digits=split_digits
        )
        return tokenize_char(processed), None
    if mode == "bpe":
        corpus = training_texts if training_texts is not None else [text]
        merges, vocab = train_bpe(
            corpus,
            num_merges=num_merges,
            case_sensitive=case_sensitive,
            end_of_word_marker=end_of_word_marker,
            split_digits=split_digits,
        )
        tokens = tokenize_bpe(
            text,
            merges=merges,
            case_sensitive=case_sensitive,
            end_of_word_marker=end_of_word_marker,
            split_digits=split_digits,
        )
        return tokens, vocab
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
        tokens, vocab = run_tokenizer(
            test_sentence,
            training_texts=sample_corpus,
            # Retire "mode" de cfg pour éviter un doublon avec mode=cfg["mode"] plus bas,
            # puis ** décompresse les autres paramètres de cfg en arguments nommés.
            **{k: v for k, v in cfg.items() if k != "mode"},
            mode=cfg["mode"],
        )
        vocab_info = f" | taille vocab : {len(vocab)}" if vocab is not None else ""
        print(cfg)
        print(f"Nombre de jetons : {len(tokens)}{vocab_info} -> {tokens}\n")