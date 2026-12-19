+++
title = "Types"
weight = 2
+++

En Rust, les types de données sont vraiment similaire aux données vues dans le cours en C++. Cependant, il y a de courtes différences entre les deux langages de programmation.

| Type de donnée | Utilisation | Longueur | Plage de valeurs |
|---|---|---|---|
| `i8` | Entier, signé | 8 bits | De -128 à 127 |
| `i16` | Entier, signé | 16 bits | De -32 768 à 32 767 |
| `i32` | Entier, signé (type par défaut) | 32 bits | De -2 147 483 648 à 2 147 483 647 |
| `i64` | Entier, signé | 64 bits | De -9 223 372 036 854 775 808 à 9 223 372 036 854 775 807 |
| `i128` | Entier, signé | 128 bits | De -2 E127 à 2 E127 - 1 |
| `isize` | Entier, signé (taille selon l'architecture) | 32 ou 64 bits | Dépend de l'architecture |
| `u8` | Entier, non signé | 8 bits | De 0 à 255 |
| `u16` | Entier, non signé | 16 bits | De 0 à 65 535 |
| `u32` | Entier, non signé | 32 bits | De 0 à 4 294 967 295 |
| `u64` | Entier, non signé | 64 bits | De 0 à 18 446 744 073 709 551 615 |
| `u128` | Entie,r non signé | 128 bits | De 0 à 2 E128 - 1 |
| `usize` | Entier, non signé (index, tailles) | 32 ou 64 bits | Dépend de l'architecture |
| `f32` | Nombre à virgule flottante | 32 bits | Environ ±3,4E+38 (7 chiffres significatifs) |
| `f64` | Nombre à virgule flottante (type par défaut) | 64 bits | Environ (+ ou moins) 1,8E+308 (15 à 16 chiffres significatifs) |
| `bool` | Vrai ou faux | 8 bits | `true` ou `false` |
| `char` | Caractère unique | 32 bits | Toute valeur scalaire Unicode |
| `()` | Type unité (aucune valeur) | 0 bit | Une seule valeur : `()` |
