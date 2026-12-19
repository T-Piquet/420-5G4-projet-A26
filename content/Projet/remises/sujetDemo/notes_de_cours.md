+++
title = 'Block Chain'
weight = 10

+++

## Pourquoi sa existe?

Imaginons une transaction entre toi et un ami. Dans cet exemple, toi tu donne 20$ à ton ami.
* **En argent comptant :** Tu peux tout simplement lui donner un billet de 20$. Lorsque tu lui donne le 20$ dans la main, 
                           tu n'as plus  le 20$, personne a besoin de valider une telle transaction.

* **Sur internet :** C'est un peu différent. un fichier numérique(document, virement, etc) est facile à copier.
                      Si je t'envoie un fichier avec le nom "20$.txt", comment peux-tu t'assurer que je ne l'ai pas envoyer à 
                      10 autres personnes en même temps? On appelle sa aussi la double dépense

## Solution traditionnelle 
Pour éviter un tel problème, la population compte sur un intermédiaire qu'ils peuvent faire confiance: une banque(ex. Desjardins, RBC,etc) ou une plateforme(ex. PayPal). Quand tu envoies ton 20$, l'intermédiaire vérifie ton solde, retire 20$ de ton compte et l'ajoute à ton ami.

* **Le problème avec les intermédiaires :**
     ***1 Point de défaillance unique: *** Si les serveurs de la banque tombent en panne ou sont piratés, tout est bloqué
     ***2 Pouvoir immense d'intermédiaire: *** La banque peut geler ton compte, bloquer un virement ou donner des frais élevés

## Solution Blockchain
En 2008, une personne, sous le nom de Satoshi Nakamoto, invente le Bitcoin et la technologie qui l'accompagne, le Blockchain. L'idée est simple, au lieu qu'une seule banque garde le registre secret sur son serveur, des milliers d'ordinateurs à travers le monde possèdent exactement la même copie du registre et se mettent d'accord en temps réel sur chaque ligne ajoutée.

## Qu'est-ce qu'une Blockchain concrètement ?

Une **blockchain** (ou *chaîne de blocs*) est un **registre numérique partagé, décentralisé et infalsifiable** qui permet d'enregistrer des informations (le plus souvent des transactions) sans avoir besoin d'une autorité centrale comme une banque, un gouvernement ou une entreprise.

Dans un système informatique classique (centralisé), toutes les données sont stockées sur le serveur d'une seule organisation. Si ce serveur tombe en panne, est piraté ou décide de modifier une donnée, les utilisateurs n'ont aucun contrôle. La blockchain renverse ce modèle : **le registre appartient à tout le réseau et personne ne peut le modifier en secret.**

---

### L'analogie du cahier comptable public

Pour bien visualiser son fonctionnement, imagine un **grand cahier comptable** dont des milliers d'ordinateurs à travers le monde possèdent exactement la même photocopie :

1. **Les blocs (les pages du cahier) :** Chaque fois que des utilisateurs font des transactions, on les note sur une nouvelle page. Une fois que la page est pleine et validée par le réseau, on la ferme définitivement. Cette page s'appelle un **bloc**.
2. **La chaîne (le lien cryptographique) :** Avant de fermer la page, on calcule son empreinte numérique unique (appelée un **hash**). Lorsqu'on commence la page suivante, on écrit tout en haut l'empreinte de la page précédente. Toutes les pages sont ainsi reliées chronologiquement : c'est la **chaîne**.
3. **Les nœuds (les participants du réseau) :** Chaque ordinateur connecté au réseau (appelé un **nœud**) conserve une copie complète du cahier et reçoit automatiquement chaque nouvelle page ajoutée.

---

### Les 4 piliers qui rendent la blockchain unique

* **1. L'immuabilité (Impossible de tricher dans le passé) :**
  Chaque bloc contient l'empreinte cryptographique (**SHA-256**) du bloc précédent. Si un pirate modifie une seule virgule ou un seul chiffre dans un ancien bloc, l'empreinte de ce bloc change complètement (c'est *l'effet avalanche*). Résultat : le lien avec le bloc suivant est brisé, et toute la suite de la chaîne devient invalide.
* **2. La décentralisation (Aucun point de défaillance unique) :**
  Il n'y a pas de serveur central à pirater ou à éteindre. Même si des centaines d'ordinateurs se déconnectent, le reste du réseau continue de fonctionner normalement avec l'historique complet.
* **3. La transparence et la vérifiabilité :**
  Dans une blockchain publique, n'importe qui peut consulter l'historique complet des blocs depuis le tout premier bloc (appelé le **Genesis Block**) et vérifier mathématiquement qu'aucune donnée n'a été altérée.
* **4. Le consensus (Se mettre d'accord) :**
  Puisqu'il n'y a pas d'administrateur pour valider les nouvelles transactions, les ordinateurs du réseau utilisent des règles mathématiques (les *mécanismes de consensus*, comme le **Proof of Work** ou le **Proof of Stake**) pour s'assurer qu'un nouveau bloc est légitime avant de l'ajouter à la chaîne.

---

## Centralisé, décentralisé ou distribué : c'est quoi la différence ?

On entend souvent que la blockchain est **décentralisée et distribuée**. Pour faire simple :

| Type de réseau | Comment ça marche ? | Exemple |
| :--- | :--- | :--- |
| **Centralisé** | Un seul serveur contrôle tout et prend toutes les décisions. | Une banque, Instagram. |
| **Décentralisé** | Il n'y a pas de serveur unique : plusieurs serveurs se partagent le contrôle. | Plusieurs serveurs indépendants. |
| **Distribué (P2P)** | Tous les ordinateurs (**nœuds**) sont égaux et ont une copie complète des données. | Bitcoin, BitTorrent. |

La blockchain combine les deux : **personne n'est le chef** (décentralisé) et **tout le monde a une copie du registre** (distribué).

## Qu'est-ce qu'il y a exactement dans un bloc ?

Si on ouvre une << page >> d'un cahier (un bloc), on retrouve toujours les mêmes informations :

* **Index :** Le numéro du bloc (`0` pour le tout premier, appelé le **Genesis Block**).
* **Timestamp :** La date et l'heure exactes où le bloc a été créé.
* **Transactions :** La liste des échanges (ex. *Alice envoie 20 $ à Bob*).
* **Nonce :** Un nombre aléatoire utilisé pour le minage.
* **Previous Hash :** L'empreinte numérique du bloc juste avant lui (c'est ce qui attache les blocs ensemble).
* **Hash :** L'empreinte numérique unique de *ce* bloc.

### Le hachage SHA-256 en bref

Le **SHA-256** est l'outil mathématique qui crée l'empreinte d'un bloc (une suite de 64 lettres et chiffres). 
La règle d'or : **si tu changes une seule lettre ou un seul chiffre dans le bloc, le hash change au complet.**

> [!info]
> **exemple d'une tentative de triche:**
> * **Transaction originale :**`"Alice envoie 20$"` -> `8f45g67...`
> * **Si un pirate modifie le fichier :**`"Alice envoie 21$"` -> `3c98b12...`
>
> C'est pour ça qu'on ne peut pas tricher : modifier un ancien montant casse immédiatement le lien avec le bloc suivant.

## Comment le réseau se met-il d'accord ? (Le consensus)

Puisqu'il n'y a pas de banque pour vérifier les transactions, les ordinateurs du réseau utilisent des règles communes pour valider les nouveaux blocs :

* **Proof of Work (Preuve de travail) :** Utilisé par **Bitcoin**. Les ordinateurs (les *mineurs*) font une course de calculs mathématiques pour trouver le bon *Nonce* et valider le bloc. C'est ultra sécurisé, mais ça consomme beaucoup d'électricité et c'est lent (environ 10 minutes par bloc).
* **Proof of Stake (Preuve d'enjeu) :** Utilisé par **Ethereum** et **Solana**. Plus besoin de gros calculs : des participants (les *validateurs*) bloquent une somme d'argent en garantie. Le réseau en choisit un au hasard pour valider le bloc. S'il triche, il perd son argent. Ça consomme **99,9 % moins d'énergie** et c'est beaucoup plus rapide.

>[!info] 
>il est important de savoir qu'il existe d'autre mécanisme de consensus, comme le **Delegated Pos**, **Round Robin**, **Proof of Authority**, **Proof of Elapsed Time**. Cependant, aborder ces sujets risquerait de rendre le cours trop large pour aucune raison, puisque ces moyens sont utiliser plus rarement

## Clé publique et clé privée (Comment prouver que c'est toi ?)

Sur une blockchain, il n'y a pas de « nom d'utilisateur + mot de passe ». À la place, tu as deux clés :

1. **La clé publique (ton adresse) :** C'est comme ton adresse courriel pour recevoir un virement Interac. Tu peux la donner à tout le monde pour recevoir de l'argent.
2. **La clé privée (ta signature secrète) :** C'est un code secret que toi seul connais. Quand tu envoies 20 $, tu **signes** la transaction avec ta clé privée. Le réseau utilise ta clé publique pour vérifier que la signature est vraie, sans jamais voir ton code secret.
> [!info]
> Si tu perds ta clé privée, personne ne peut réinitialiser ton mot de passe: tu viens de perdre tes fonds pour toujours

## Le portefeuille 
Sur certains réseaux blockchain, surtout les blockchains publique qui sont permissionless, aucun administrateur gère les comptes. c'est donc pour cela que les uilisateurs doivent gérer leurs propres clé privé.

Pour le faire, on le passe générallement a un logiciel appeler un **wallet** pour les conserver de façon sécurisée.

il sert générallement a :
1. **Stocker** : les clé privé/public et les addresse associé
2. **Calculer**: le nombre total d'asset qu'un utilisateur a

### La différence entre le hashage et les clé public/privé

| Outil | Question qu'il répond ? | Ce qu'il empêche |
| :--- | :--- | :--- |
| SHA-256 | Est-ce que les données du bloc ont été modifiées ? | Un pirate qui change le passé dans un bloc |
| Clé privé/public | Est-ce que c'est vraiment le propriétaire qui envoie l'argent ? | Un pirate qui crée une nouvelle transaction au nom de quelqu'un d'autre |

## Concept important à savoir: La transaction
Maintenant, il est important de savoir comment une transaction fonctionne dans une blockchain.
Dans le cas où personne A veut envoyer de l'argent à personne B. Voici comment sa se passerait:
1. **Personne A prépare l'envoi :** A met l'adresse publique de B et écrit 20$
2. **A signe :** A utilise sa clé privé pour prouver que c'est vraiment elle.
3. **Le réseau vérifie :** Les autres ordinateurs regardent si la signature est bonne et si A a assez d'argent
4. **On met ça dans un bloc :** Si tout est correct, la transaction va dans un nouveau bloc validé par le réseau
5. **Complétion :** Le bloc est lié à l'ancien avec son hash SHA-256 et copiez chez tout le monde. B reçoit finalement son argent

> [!info]
> **Double dépense :** Si A envoie a personne B et C avec des fonds insuffisants, le réseau accepte la première transaction mais pas la deuxième à cause de la manque de fonds 

## Les 4 types de blockchains

| Type | Qui peut participer ? | Exemple |
| :--- | :--- | :--- |
| **Publique** | Tout le monde peut lire, envoyer des transactions et valider des blocs. | Bitcoin, Ethereum. |
| **Privée** | Uniquement sur invitation, contrôlée par une seule entreprise. | Gestion interne d'une compagnie. |
| **Hybrid** | Mélange du publique et privé. Une entreprise contrôle qui peut ajouter des blocs, mais une partie des données restent publique pour faire la vérification | Registre publique |
| **Consortium** | Partagée entre plusieurs entreprises partenaires. | Échanges entre plusieurs banques. |

## Les limites de la blockchain

La blockchain n'est pas parfaite et ne doit pas remplacer les bases de données normales (comme MySQL ou MongoDB) parce que :

* **C'est plus lent :** Faire valider une information par des milliers d'ordinateurs prend beaucoup plus de temps qu'un seul serveur.
* **Impossible d'annuler :** Si tu te trompes d'adresse en envoyant de l'argent, aucune banque ne peut annuler l'opération.
* **Ça prend beaucoup de place :** Comme on ne supprime jamais rien, la taille du fichier augmente sans arrêt (plusieurs centaines de gigaoctets).

En résumé:
| Critère | Base de données classique | Blockchain |
| :--- | :--- | :--- |
| **Contrôle** | Une seule entreprise | Plusieurs ordinateurs |
| **Vitesse** | Très rapide | Plus lente |
| **Modification** | Facile (on peut corriger ou effacer) | Très difficile (on garde tout l’historique) |
| **Bon pour...** | Un site web, un jeu, un magasin | Des groupes qui ne se font pas confiance |

## Petit lexique pour l'atelier
| Mot | Ça veut dire quoi ? |
| :--- | :--- |
| **Genesis Block** | Le premier bloc de la chaine |
| **SHA-256** | l'empreinte unique d'un bloc |
| **Nonce** |Chiffre testé pendant le minage pour trouver un bon hash |
| **Consensus** | Les règle qui permettent au réseau de s'entendre |

## Source
1. https://blockchain.mit.edu/how-blockchain-works/
2. https://www.youtube.com/watch?v=_160oMzblY8
3. https://csrc.nist.gov/pubs/ir/8202/final