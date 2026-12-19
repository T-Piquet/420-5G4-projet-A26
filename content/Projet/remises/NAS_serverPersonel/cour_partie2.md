+++
title = "NAS partie 2: Installation"
weight = 40
+++

## Cour Partie 2: Information sur le set-up et les applications importantes

> [!info]
> Les notes de cours ont été spécifiquement créées pour TrueNAS/HexOS. Il est très possible de créer un serveur/NAS sur les autres OS, mais les étapes vont être différentes.

### 1. Installation
Vous avez votre serveur physique prêt, votre Raspberry Pi, votre ordinateur portable, votre tour ou même un rack. Premièrement, vous devez aller chercher l'ISO de l'OS (Operating System / système d'exploitation). Comme dit dans la première partie, ceci peut être open source. Cette étape est très similaire peu importe votre OS.

Vous avez besoin d'une clé USB d'au moins 8-16 Go et un installateur d'ISO.

Un câble ethernet pour TrueNAS/HexOS.

Installez votre OS sur le SSD principal.

> [!warning]
> L'installation du système d'exploitation va effacer votre disque au complet. Faites attention !

Faites sûr de noter votre compte utilisateur/password de l'OS.

Si l'installation de TrueNAS/HexOS a bien fonctionné. Si vous utilisez un écran, voici ce que vous allez voir :

<!-- Image : terminal TrueNAS après l'installation (affiche l'IP du serveur pour la connexion en réseau local). -->
![](../imageNote/truenasTerminal.png)

Si vous voyez ceci, bravo ! Vous pouvez maintenant prendre l'IP de cette installation et vous connecter par le réseau local sur un autre appareil.

### 2. Création du stockage et des pools
L'installation est terminée, maintenant, il faut créer la structure de votre stockage.

#### A. Vocabulaire
Pools (piscines) : les pools sont le rassemblement de vos disques. Ceux-ci peuvent être un disque ou plusieurs qui partagent la capacité. Ces pools peuvent avoir des règles fixes, être utilisés pour des applications spécifiques. Ceci permet d'avoir une solution plus rapide et simple quand on arrive à la sauvegarde, pas besoin de regarder chaque disque, le pool agit comme un seul grand disque.
Datasets : un dossier qui sert de point d'entrée pour le pool. Vous pouvez avoir autant de datasets par pool que vous voulez.

Redondance : ceci est très nécessaire si vous avez plusieurs données importantes que vous voulez perdre en aucun cas. Votre serveur, comme tout autre appareil, a des pièces qui peuvent arrêter de fonctionner. Ceci peut apporter une perte de données.

La redondance est l'action d'avoir des plans de secours pour vos données. Voici quelques moyens :
1. Garder les données très importantes sur d'autres appareils. (Très bien, mais si l'appareil est à la même location, vous pouvez peut-être perdre les deux.)
2. Avoir un « buddy » backup. Avoir un backup dans un autre endroit (serveur cloud, serveur de votre ami, etc.) peut aider à réduire le risque de a.
3. Avoir un RAID (expliqué en dessous) sur les disques de votre serveur. Ceci ne protège pas autant que B, mais ceci est le MEILLEUR moyen de ne pas perdre de données au niveau des pannes de votre serveur.

----

#### B. Création du/des pool(s) et du RAID
Maintenant, c'est la création des pools.

TrueNAS : pour TrueNAS, connectez-vous au dashboard sur votre autre machine et allez dans **Storage → Create Pool** (CodexFuse, 2026).

<!-- Image : interface TrueNAS — création du pool / dataset. -->
![](../imageNote/truenasDataset.png)

Cliquez sur Add et sélectionnez les disques que vous voulez, puis choisissez la redondance voulue.

Stripe : les disques sont connectés tels quels, sans redondance.
Miroir : les disques ont chacun une copie des données.

> [!note]
> Voici les dispositions RAID de TrueNAS (CodexFuse, 2026) :
> - **Miroir** : 2 disques, tolère 1 panne, 50 % de la capacité utilisable, reconstructions rapides.
> - **RAID-Z1** : 3 disques ou plus, tolère 1 panne, capacité utile = N − 1.
> - **RAID-Z2** : 4 disques ou plus, tolère 2 pannes, capacité utile = N − 2. C'est la recommandation courante pour un NAS domestique de 4 à 6 disques.
> - **RAID-Z3** : 5 disques ou plus, tolère 3 pannes, capacité utile = N − 3.
> - **Stripe** : pas de redondance.
>
> Point important : le niveau de RAID-Z d'un pool ne peut pas être changé après sa création. Il faut donc décider avant de créer le pool.

<!-- Image : interface Storage → Create Pool de TrueNAS (sélection des disques et du RAID). -->
![](../imageNote/poolCreation.png)

HexOS :

Au début du serveur, HexOS va directement vous demander de choisir les disques voulus et recommander un RAID. Vous pouvez le faire manuellement aussi.

#### C. Création du dataset
TrueNAS : maintenant que le pool est créé, il faut (pas nécessairement, mais c'est très utile) créer un dataset.

Allez sur Datasets, rajoutez un dataset au pool et donnez-lui un nom et les droits que vous voulez.

HexOS : à la création du pool, HexOS va vous demander si vous voulez créer le dataset en même temps avec les fichiers de base. Suivez les instructions à l'écran.

Après avoir créé votre premier dataset, vous êtes libre de faire ce que vous voulez. Une étape restante avant d'envoyer les fichiers.

> [!info]
> Vous n'êtes aucunement obligé de créer un dataset pour avancer, mais plusieurs applications vont DEMANDER d'en avoir un.
>
> Vous pouvez avoir un dataset dans un autre dataset. Similaire à avoir un / (fichier root) ou un C: et après avoir plusieurs différents dossiers.

### 3. Envoyer/Recevoir des fichiers (NAS)
On est maintenant enfin au moment du transfert des fichiers. Votre serveur est à deux doigts de devenir un vrai NAS.

Il y a des millions de façons de transférer les fichiers, toutes vont avoir leurs positifs et leurs négatifs. Je vous donne celle la plus simple et « universelle » de TrueNAS.

Cette méthode marche sur les deux serveurs. (Rappel ! HexOS est une couche par-dessus TrueNAS, il peut faire tout ce que TrueNAS peut faire.)

#### La méthode SMB

##### A. Créer le partage SMB
> [!warning]
> HexOS, après la création du premier partage, va activer le SMB automatiquement. Vous pouvez sauter à la partie B si vous voulez.
>
> Si vous voulez suivre pour connaître le TrueNAS, allez dans Settings → TrueNAS et connectez-vous avec Truenas_admin et votre mot de passe.

Premièrement, assurez-vous d'avoir un dataset dans votre pool.

Deuxièmement, allez dans l'onglet « Shares » de TrueNAS. Ceci va vous montrer quatre options.

1. SMB (Windows) : le protocole de partage de fichiers universel, utilisé par Windows, macOS et Linux. C'est le plus simple et le plus « universel ».
2. NFS (Network File System) : plus rapide, orienté Linux et serveurs.
3. iSCSI : partage de blocs, utilisé pour la virtualisation.
4. S3 : partage d'objets, utilisé par les applications modernes.

Nous allons utiliser le SMB Windows. Choisissez le dataset, le user / les groupes de users qui peuvent y accéder, puis acceptez.

<!-- Image : onglet Shares → Windows Shares (SMB) de TrueNAS. -->
![](../imageNote/smb.png)

Et voilà, vous avez maintenant un moyen d'y accéder.

> [!info]
> Il est possible de créer plusieurs SMB de chaque type sur des datasets différents ou le même.

##### B. Accéder au partage SMB
Maintenant que le SMB est actif, sur n'importe quelle machine de votre réseau, vous pouvez y accéder.

**Sur Windows**

*Explorateur de fichiers (accès rapide)*

- Ouvrez l'Explorateur de fichiers (Win + E), cliquez sur la barre d'adresse en haut et tapez :
  ```
  \\<IP_DU_SERVEUR>\<NOM_DU_PARTAGE>
  ```
- Appuyez sur Entrée et connectez-vous avec votre nom d'utilisateur et votre mot de passe SMB de TrueNAS. (Astuce : tapez `\` ou `.` dans le champ Domaine si Windows en demande un.)

*Terminal (Command Prompt / PowerShell)*

- Connecter temporairement :
  ```
  net use Z: \\<IP_DU_SERVEUR>\<NOM_DU_PARTAGE> /user:<NOM_UTILISATEUR> <MOT_DE_PASSE>
  ```
- Déconnecter :
  ```
  net use Z: /delete
  ```

**Sur Linux**

*Explorateur de fichiers (sans root)*

La plupart des gestionnaires de fichiers Linux (Nemo sur Linux Mint, Nautilus, Dolphin, Thunar) supportent le SMB nativement :

- Ouvrez votre gestionnaire de fichiers et appuyez sur Ctrl + L pour focaliser la barre d'adresse (ou cliquez sur « Connect to Server » / « Réseau » dans la barre latérale).
- Tapez :
  ```
  smb://<IP_DU_SERVEUR>/<NOM_DU_PARTAGE>
  ```
- Appuyez sur Entrée et entrez vos identifiants TrueNAS. Laissez le champ Domaine à WORKGROUP (ou vide).

*Terminal (client interactif, style FTP)*

Si vous voulez juste parcourir ou récupérer un fichier depuis le terminal sans monter quoi que ce soit, installez smbclient et lancez :
```
smbclient //<IP_DU_SERVEUR>/<NOM_DU_PARTAGE> -U <NOM_UTILISATEUR>
```
Une fois connecté, utilisez les commandes standard comme `ls`, `cd`, `get <nom_fichier>` et `put <nom_fichier>`.

> [!note]
> Pour un montage permanent automatique au démarrage (via /etc/fstab), il faut créer un fichier de credentials caché, le verrouiller avec `chmod 600`, puis ajouter une entrée dans /etc/fstab avec les drapeaux `_netdev` et `nofail` (pour que la machine ne se bloque pas au boot si le serveur est hors ligne).

Liste de méthodes à essayer :
- Linux : commande rsync
- Une application file manager
- HexOS seulement (Folder → Drag and Drop), ceci marche avec HTTP
- etc.

### 4. Installation d'applications, conteneurs, VMs
## Sources

- CodexFuse, « How to Use TrueNAS: The Beginner's Guide » (31 octobre 2026). [Lien](https://codexfuse.dev/blog/how-to-use-truenas)
- TrueNAS — site officiel : [truenas.com](https://www.truenas.com/) et [TrueNAS Community Edition](https://www.truenas.com/truenas-community-edition/) (consulté en décembre 2026).
- HexOS — site officiel : [hexos.com](https://hexos.com/) (consulté en décembre 2026).
