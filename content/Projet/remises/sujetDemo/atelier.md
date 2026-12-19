+++
title = "Atelier"
weight = 3
+++

Cette partie est dédiée à l’atelier. Celle-ci nous permettra de consolider les connaissances que vous venez d’acquérir en créant une mini-blockchain.

# 1 - Reproduire l'architecture

![Architecture](../images/architecture.png)

Le fichier `requirements.txt` doit contenir les bibliothèques suivantes :

```txt
pyOpenSSL
cryptography
```

Ensuite, il suffit d’exécuter la commande suivante à la racine du projet pour installer les dépendances :

```bash
python -m pip install -r requirements.txt
```

# 2 - Créer la classe Transaction

Donc, avant de créer notre blockchain, il faut bien que nous ayons des données à manipuler et à transférer. Dans notre cas, nous allons les appeler des transactions. Pourquoi ?

```python
class Transaction: 
    
    def __init__(self,receveur,envoyeur,montant):

        self.receveur = receveur
        self.envoyeur = envoyeur
        self.montant = montant

    def toString(self):
        return self.envoyeur + " a envoiee " + self.montant + " a " + self.receveur
```

# 3 - Créer la classe Block
Maintenant que nous avons des données à manipuler, il faut les stocker. C’est pour cela que nous allons ajouter la classe Bloc, qui nous permettra de stocker plusieurs transactions.

```python
import hashlib

class Block:
    def __init__(self,ancien_hash,list_transactions):
        self.ancien_hash = ancien_hash
        self.list_transactions = list_transactions
        self.block_hash = self.calculerHash()

    def calculerHash(self):
        temp = ""
        for t in range(len(self.list_transactions)):
            temp += self.list_transactions[t].toString() + ","

        block_data = temp + "-" + self.ancien_hash
        return hashlib.sha256(block_data.encode()).hexdigest()

    def getAncienHash(self):
        return self.ancien_hash

    def getHash(self):
        return self.block_hash

    def setTransaction(self,transaction):
        self.list_transactions.append(transaction)
```
Maintenant que nous avons un bloc contenant un hachage et des transactions, il faut créer une classe qui va elle-même contenir tous ces blocs.PS: comme une liste chaînée (LinkedList) !

```python
from modeles.block import Block
from modeles.transaction import Transaction

class BlockChain:
    def __init__(self):
        self.blocks = []
        self.ancien_block = None
        self.creerGenesis()


    def creerGenesis(self):
        genesis = Block("0000",[])
        self.blocks.append(genesis)
        self.ancien_block = genesis

    def ajouterBlock(self,transactions):
        block = Block(self.ancien_block.getHash(),transactions)
        self.blocks.append(block)
        self.ancien_block = block

    def verifierHash(self):
        taille_block_chain = len(self.blocks)
        intact = True


        genesis = self.blocks[0]
        if(genesis.getHash() != genesis.calculerHash() 
        or genesis.getAncienHash() != "0000"):
            intact = False

        if(taille_block_chain !=1):

            for b in range(1,taille_block_chain):
                blockActuelle = self.blocks[b]

                if(blockActuelle.getHash() != blockActuelle.calculerHash()
                or blockActuelle.getAncienHash() != self.blocks[b-1].getHash()):
                    intact = False

        return intact

    def modifierBlock(self):
        transaction = Transaction("Kaywan","Anis","10000000000$")
        self.ancien_block.setTransaction(transaction)

    def getBlocks(self):
        return self.blocks
```

# 4 - Ajouter des vérifications

Bravo ! On vient de créer notre première blockchain. Il ne reste plus qu’à tester nos méthodes pour voir si tout fonctionne.

```python
from modeles.blockchain import BlockChain
from modeles.transaction import Transaction

if __name__ == "__main__":
    desJardins = BlockChain()
    print(desJardins.verifierHash())

    t1 = Transaction("Prof","eleve","100$")
    t2 = Transaction("grand","petit","10000$")
    desJardins.ajouterBlock([t1,t2])
    print(desJardins.verifierHash())

    desJardins.modifierBlock()
    print(desJardins.verifierHash())

    t3 = Transaction("test","hash","0$")
    print(desJardins.getBlocks()[0].calculerHash())
    print(desJardins.getBlocks()[0].calculerHash())
    desJardins.getBlocks()[0].setTransaction(t3)
    print(desJardins.getBlocks()[0].calculerHash())
    print(desJardins.getBlocks()[0].calculerHash())
```

Comme on le voit dans nos tests, la blockchain reste valide jusqu’à ce que nous la modifiions. De plus, si on modifie une transaction dans un bloc, on remarque que son hachage change. Il est également intéressant de remarquer que le hachage reste toujours le même, à moins que nous modifiions un bloc.

# 5 - Ajouter le minage (Proof of Work)
Maintenant un bloc est accepté dès qu'il est crée. Quelque peut modifier un ancien bloc et recalculer son hashage facilement. Pour rendre cela plus difficile ou plutot plus couteuse en temps, on ajoutera notre **casse-tête** qui testera plusieurs valeurs de notre nonce jusqu'à ce que notre jash commence par **0000**

### 1. Mettre à jour notre class block
ajoute **self.nonce = 0** dans le init avant le calcul de hash.
* Le nonce est le seul chiffre qu'on a le droit de modifier pendant le minage. Puisque les transactions et le hash du bloc précédent ne doivent pas changer, c'est ceci qui va nous permettre de tester des combinaisons jusqu'à ce qu'on trouve le bon hash

Ajoute ensuite la fonction **minerBlock** qui elle trouve si le bloc contient le bon hashage, sinon il recommance jusqu'à ce qu'il le trouve:
```python
def minerBlock(self, difficulte):
    cible = "0" * difficulte
    while not self.block_hash.startswith(cible):
        self.nonce += 1
        self.block_hash = self.calculerHash()
```
* cible va valoir 0 * la difficulté(ex. si la difficulté vaut 2, la cible serait "00").
* notre boucle s'assure qu'on commence avec la même valeur que notre cible
* l'incrémentation du nonce assure la modification de l'entrée pour notre prochain hash
* finalement, on recalcule l'hash avec ce nouveau **nonce**
---

finalement, dans la fonction calculerHash(), remplace:
```python
block_data = temp + "-" + self.ancien_hash
```
par:
```python
block_data = temp + "-" + self.ancien_hash + "-" + str(self.nonce)
```
il faut faire cela puisqu'on toujours le même resultat si on lui donne le même entrée. Alors, sans self.nonce dans le block_data, même si la boucle incrémente nonce a chaque tour, le hash ne changerait jamais et notre programme serait coincé dans une boucle infini

### 2. lancer le minage dans la class blockchain
ajoute une ligne qui va servir a miner chaque nouveau bloc avec une difficulté de **4**. Met ceci directement en-dessous de la création de bloc dans ajouterBlock, avant l'ajout du block dans la liste
```python
block.minerBlock(4)
```
On fait cela pour s'assurer qu'il est valide, trouver son hash miné avant de l'ajouter et de mettre à jour l'ancien block, sinon le prochain block pointera vers un hash temporaire non miné

---

ensuite, il est nécessaire de remplacer:
```python
if(blockActuelle.getHash() != blockActuelle.calculerHash()
                or blockActuelle.getAncienHash() != self.blocks[b-1].getHash()):
                    intact = False
```
par 
```python
                if (not blockActuelle.getHash().startswith("0000")
                    or blockActuelle.getHash() != blockActuelle.calculerHash()
                    or blockActuelle.getAncienHash() != self.blocks[b-1].getHash()):
                        intact = False
```
il faut faire cette vérification puisque sinon, quelqu'un pourrait modifier le dernier bloc et recalculer son hash sans faire de minage. Dans ce cas, le hash ne commencrait plus avec **0000** mais retournerait vrai quand meme

### 3. tester le résultat
Dans ton main, affiche le nonce trouvé et le hash du dernier bloc
```python
dernier_bloc = desJardins.getBlocks()[-1]
print("Nonce trouvé :" , dernier_bloc.nonce)
print("hash miné :" , dernier_bloc.getHash())
print("Chaine Valide ?" , desJardins.verifierHash())
print("Chaine valide avant modification?", desJardins.verifierHash())
```

après la modification du bloc, met:
```python
print("Chaine valide après modification?", desJardins.verifierHash())
```

Tu devrais voir un gran nombre pour le nonce, un hash qui commence par **0000** et true pour la validité de la chaine qui, lorsqu'on la modifie, devient false.

>[!info]
>Pour explorer un peu, met 5 à la place de 4 pour le niveau de difficulté et regarde ce qu'il y a de différent

# 6 creation de la classe Wallet
Maintenant, il ne reste plus qu’à créer des clés publiques et privées afin de vérifier que les transactions sont bien autorisées par leur expéditeur. Ce code génère une clé privée et une clé publique.

```python
from OpenSSL import crypto

class Wallet:

    def __init__(self):
        pk = crypto.PKey()
        pk.generate_key(crypto.TYPE_RSA,2048)

        self.cle_prive = crypto.dump_privatekey(crypto.FILETYPE_PEM,pk)
        self.cle_public = crypto.dump_publickey(crypto.FILETYPE_PEM,pk)
```

Ensuite, nous allons vérifier que deux Wallets différents ont bien des clés différentes.

```python
w1 = Wallet()
w2 = Wallet()

print(w1.cle_prive)
print(w1.cle_public)

print(w2.cle_prive)
print(w2.cle_public)
```
Il faut modifier la classe Transaction pour ajouter les clés publiques du receveur et de l’envoyeur. Ces clés permettront d’identifier les deux participants à la transaction.

Nous allons également ajouter trois nouvelles méthodes : une pour sérialiser les données de la transaction, une pour signer la transaction à l’aide de la clé privée de l’envoyeur et une dernière pour vérifier la signature à l’aide de sa clé publique.

Ainsi, si une personne tente de modifier le montant ou le destinataire d’une transaction après sa signature, celle-ci deviendra invalide et la modification pourra être détectée.

```python
import json
from cryptography.hazmat.primitives import hashes, serialization
from cryptography.hazmat.primitives.asymmetric import padding, rsa
from cryptography.exceptions import InvalidSignature, UnsupportedAlgorithm


class Transaction:

    def __init__(self, receveur, envoyeur, montant,
                 cle_publique_receveur, cle_publique_envoyeur):

        self.receveur = receveur
        self.envoyeur = envoyeur
        self.montant = montant

        self.cle_publique_receveur = cle_publique_receveur
        self.cle_publique_envoyeur = cle_publique_envoyeur

        self.signature = None

    def toString(self):

        return f"{self.envoyeur} a envoyé {self.montant} à {self.receveur}"

    def serialiserTransaction(self):

        donnees = {
            "receveur": self.receveur,
            "envoyeur": self.envoyeur,
            "montant": self.montant,
            "cle_publique_receveur": self.cle_publique_receveur.decode("utf-8"),
            "cle_publique_envoyeur": self.cle_publique_envoyeur.decode("utf-8")
        }

        return json.dumps(donnees, sort_keys=True).encode("utf-8")

    def signerTransaction(self, cle_privee):

        cle = serialization.load_pem_private_key(
            cle_privee,
            password=None
        )

        self.signature = cle.sign(
            self.serialiserTransaction(),
            padding.PSS(
                mgf=padding.MGF1(hashes.SHA256()),
                salt_length=padding.PSS.MAX_LENGTH
            ),
            hashes.SHA256()
        )

    def verifierSignature(self):

        if self.signature is None:
            return False

        try:

            cle = serialization.load_pem_public_key(
                self.cle_publique_envoyeur
            )

            if not isinstance(cle, rsa.RSAPublicKey):
                return False

            cle.verify(
                self.signature,
                self.serialiserTransaction(),
                padding.PSS(
                    mgf=padding.MGF1(hashes.SHA256()),
                    salt_length=padding.PSS.MAX_LENGTH
                ),
                hashes.SHA256()
            )

            return True

        except (InvalidSignature, UnsupportedAlgorithm,
                ValueError, TypeError, AttributeError):

            return False
```

Il faut ensuite ajuster toutes nos classes avec cette nouvelle fonctionnalité :

# La classe Block

```python
import hashlib
import json


class Block:

    def __init__(self, ancien_hash, list_transactions):

        self.ancien_hash = ancien_hash
        self.list_transactions = list(list_transactions)
        self.nonce = 0
        self.block_hash = self.calculerHash()

    def calculerHash(self):

        transactions = []

        for t in self.list_transactions:

            donnees = json.loads(t.serialiserTransaction())

            donnees["signature"] = (
                t.signature.hex()
                if t.signature is not None
                else None
            )

            transactions.append(donnees)

        block_data = {
            "ancien_hash": self.ancien_hash,
            "nonce": self.nonce,
            "transactions": transactions
        }

        donnees_bytes = json.dumps(
            block_data,
            sort_keys=True
        ).encode("utf-8")

        return hashlib.sha256(donnees_bytes).hexdigest()

    def minerBlock(self, difficulte):

        if not isinstance(difficulte, int) or not 0 <= difficulte <= 64:
            raise ValueError("Difficulté invalide")

        cible = "0" * difficulte

        self.block_hash = self.calculerHash()

        while not self.block_hash.startswith(cible):

            self.nonce += 1
            self.block_hash = self.calculerHash()

    def getAncienHash(self):

        return self.ancien_hash

    def getHash(self):

        return self.block_hash

    def setTransaction(self, transaction):

        self.list_transactions.append(transaction)
```

# La classe BlockChain 

```python
from modeles.block import Block


class BlockChain:

    def __init__(self):

        self.blocks = []
        self.ancien_block = None
        self.difficulte = 4

        self.creerGenesis()

    def creerGenesis(self):

        genesis = Block("0000", [])

        self.blocks.append(genesis)
        self.ancien_block = genesis

    def ajouterBlock(self, transactions):

        if not self.verifierHash():
            return False

        transactions = list(transactions)

        for transaction in transactions:

            if not transaction.verifierSignature():
                return False

        block = Block(
            self.ancien_block.getHash(),
            transactions
        )

        block.minerBlock(self.difficulte)

        self.blocks.append(block)
        self.ancien_block = block

        return True

    def verifierHash(self):

        if not self.blocks:
            return False

        genesis = self.blocks[0]

        try:

            if (
                genesis.getAncienHash() != "0000"
                or genesis.list_transactions
                or genesis.getHash() != genesis.calculerHash()
            ):
                return False

            for i in range(1, len(self.blocks)):

                block = self.blocks[i]
                precedent = self.blocks[i - 1]

                for transaction in block.list_transactions:

                    if not transaction.verifierSignature():
                        return False

                if (
                    not block.getHash().startswith("0" * self.difficulte)
                    or block.getHash() != block.calculerHash()
                    or block.getAncienHash() != precedent.getHash()
                ):
                    return False

        except (ValueError, TypeError, AttributeError):

            return False

        return True

    def modifierBlock(self):

        # Modification volontaire pour tester l'intégrité.

        if self.ancien_block.list_transactions:

            self.ancien_block.list_transactions[0].montant = "10000000000$"

    def getBlocks(self):

        return self.blocks
```

# Le fichier main.py pour les tests

```python
from modeles.blockchain import BlockChain
from modeles.transaction import Transaction
from modeles.wallet import Wallet


if __name__ == "__main__":

    desJardins = BlockChain()

    anis = Wallet()
    bob = Wallet()

    print("Clés publiques différentes ?",
          anis.cle_public != bob.cle_public)

    t1 = Transaction(
        "Bob",
        "Anis",
        "100$",
        bob.cle_public,
        anis.cle_public
    )

    t1.signerTransaction(anis.cle_prive)

    print("Signature valide ?", t1.verifierSignature())
    print("Transaction :", t1.toString())

    print("Bloc ajouté ?", desJardins.ajouterBlock([t1]))

    dernier_bloc = desJardins.getBlocks()[-1]

    print("Nonce trouvé :", dernier_bloc.nonce)
    print("Hash miné :", dernier_bloc.getHash())
    print("Chaîne valide ?", desJardins.verifierHash())

    t2 = Transaction(
        "Anis",
        "Bob",
        "50$",
        anis.cle_public,
        bob.cle_public
    )

    print("Transaction non signée acceptée ?",
          desJardins.ajouterBlock([t2]))

    desJardins.modifierBlock()

    print("Signature après modification ?",
          t1.verifierSignature())

    print("Chaîne valide après modification ?",
          desJardins.verifierHash())
```