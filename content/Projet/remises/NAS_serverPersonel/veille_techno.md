+++
title = "Veille technologique"
weight = 2
+++

1.A Premier prompt au AI(Plusieurs prompt pour meilleur adherance.):
Prompt 2 (utilisateur, texte intégral) :
  « Do an entire research on personal servers(storage/tailscale/Vm/
    homeassistant) standalone, on trueNas and on HexOs. Get sources. Write it
    in French. Put it in a standalone file. Ad the previous prompts, your model
    name, the fact that this run on openCode. »

Prompt 3 (utilisateur, consigne de méthode) :
  « Only do what I ask, nothing more. Do not overthink. Seperate the task/tasks
    into smaller chunk and do them one by one, check if they work, and go to
    the next one. Make no mistake. »

    - Modèle : DeepSeek V4.1 Flash (ollama-cloud, deepseek-v4.1-flash).
  - Harnais : OpenCode, mode Code.
  - Méthode : recherche web, consultation des pages officielles, puis rédaction
    en français dans un fichier texte autonome.
  - Les citations entre guillemets proviennent des sources listées ci-dessus.
    Les reformulations et la structure du document sont originales.
  - Les informations de prix, de version et de disponibilité sont datées de
    décembre 2026 et doivent être revérifiées avant usage réel.
  - Ce document ne remplace pas la documentation officielle des produits cités.

1.B Reponse de l'AI

<details>
-------------------------------------------------------------------------------
TABLE DES MATIÈRES
--------------------------------------------------------------------------------

1.  Ce qu'est un serveur personnel « standalone »
2.  Le stockage
3.  L'accès distant avec Tailscale
4.  Machines virtuelles et conteneurs
5.  Home Assistant
6.  TrueNAS
7.  HexOS
8.  Comparaison TrueNAS / HexOS
9.  Analyse et recommandations pour un cours
10. Sources
11. Notes de génération

================================================================================
1. CE QU'EST UN SERVEUR PERSONNEL « STANDALONE »
================================================================================

Un serveur personnel (souvent appelé NAS, « Network Attached Storage ») est une
machine dédiée au stockage et au partage de données sur un réseau local. Dans
son acception moderne, il ne se limite plus au partage de fichiers : il peut
exécuter des applications, servir des médias, héberger des machines virtuelles
et des conteneurs, et offrir un accès distant sécurisé.

Le terme « standalone » désigne ici une approche autonome et auto-hébergée :

  - le matériel appartient à l'utilisateur ;
  - les données restent chez lui (pas de cloud imposé) ;
  - le système d'exploitation est installé et administré localement ;
  - les services (fichiers, médias, domotique, sauvegardes) tournent sur la
    machine, pas chez un fournisseur.

Cette autonomie a un prix : il faut choisir le matériel, planifier le stockage,
configurer le réseau, gérer les mises à jour et les sauvegardes. C'est
précisément le compromis qui distingue les différentes solutions étudiées ici.

Deux grandes familles existent :

  1. Les appliances complètes (Synology, QNAP, UGREEN, ASUSTOR) : matériel et
     système propriétaire intégrés, prêts à l'emploi, mais écosystème fermé et
     moins de liberté matérielle.

  2. Les serveurs DIY (TrueNAS, Unraid, OpenMediaVault, HexOS) : l'utilisateur
     choisit le matériel et installe le système, ce qui offre plus de contrôle
     et un meilleur rapport capacité/prix, au prix d'un peu plus de travail.

Un serveur personnel typique rend plusieurs services :

  - stockage de fichiers (documents, photos, vidéos) ;
  - sauvegarde des ordinateurs et téléphones du foyer ;
  - diffusion multimédia (Jellyfin, Plex) ;
  - applications auto-hébergées (photos, mots de passe, notes, cloud privé) ;
  - domotique (Home Assistant) ;
  - machines virtuelles et conteneurs pour tester ou isoler des services ;
  - accès distant sécurisé (VPN maillé de type Tailscale).

================================================================================
2. LE STOCKAGE
================================================================================

2.1 Redondance et intégrité

Le stockage est la fonction première d'un NAS. Deux notions doivent être
distinguées :

  - la redondance : plusieurs disques permettent de survivre à la panne d'un
    ou plusieurs d'entre eux (miroir, RAID-Z1, RAID-Z2, etc.) ;
  - la sauvegarde : une copie indépendante des données, idéalement hors site.

La redondance ne remplace jamais une sauvegarde. Un incendie, un vol ou un
serveur détruit emporte aussi les disques redondants.

2.2 ZFS

ZFS est un système de fichiers et un gestionnaire de volumes développé à
l'origine par Sun, aujourd'hui poursuivi en open source sous le nom OpenZFS.
Ses atouts pour un serveur personnel :

  - sommes de contrôle sur chaque bloc : détection de la corruption silencieuse
    (« bit rot ») ;
  - auto-réparation : sur un pool redondant, une copie corrompue est reconstruite
    à partir d'une copie saine ;
  - instantanés (snapshots) peu coûteux et clones économes en espace ;
  - réplication locale ou distante (ZFS send/receive) ;
  - compression transparente ;
  - chiffrement des jeux de données.

2.3 Choisir la disposition des disques

Les dispositions courantes pour un premier NAS :

  - Miroir : 2 disques, tolère 1 panne, 50 % de la capacité utilisable,
    reconstructions rapides.
  - RAID-Z1 : 3 disques ou plus, tolère 1 panne, capacité utile = N − 1.
  - RAID-Z2 : 4 disques ou plus, tolère 2 pannes, capacité utile = N − 2.
    C'est la recommandation courante pour un NAS domestique de 4 à 6 disques.

Point important : le niveau de RAID-Z d'un pool ne peut pas être changé après
sa création. Il faut donc décider avant de créer le pool. En cas de doute,
RAID-Z2 est le choix prudent pour 4 disques et plus.

Exemple avec 4 disques de 8 To :

  - miroir (2 paires) : environ 16 To utiles, 1 panne par paire ;
  - RAID-Z1 : environ 24 To utiles, 1 panne ;
  - RAID-Z2 : environ 16 To utiles, 2 pannes simultanées ;
  - agrégat sans redondance : 32 To, mais une seule panne perd tout.

2.4 Matériel

Recommandations récurrentes pour un serveur de stockage :

  - processeur x86-64 (un vieux PC de bureau peut suffire) ;
  - 8 Go de RAM minimum, 16 Go comme plancher confortable, davantage si l'on
    fait tourner des applications ou des machines virtuelles ;
  - disque système dédié (SSD), séparé des disques de données ;
  - disques CMR plutôt que SMR, de préférence de qualité NAS (Seagate IronWolf,
    WD Red Plus, Toshiba N300) ;
  - réseau filaire (Ethernet), le Wi-Fi étant déconseillé pour un serveur ;
  - onduleur (UPS) pour éviter la corruption lors d'une coupure de courant ;
  - prévoir environ 20 % d'espace libre dans un pool ZFS pour les performances.

2.5 Partages réseau

Les protocoles les plus utilisés :

  - SMB : compatible Windows, macOS, Linux et téléphones ; c'est le partage de
    fichiers universel d'un NAS domestique ;
  - NFS : simple et rapide pour les systèmes Linux et les autres serveurs ;
  - iSCSI : accès par blocs, utile pour la virtualisation ;
  - S3 : stockage objet, utile pour les applications modernes.

Bonnes pratiques : un compte par utilisateur, pas de compte administrateur
partagé, accès invité désactivé, interface d'administration non exposée
directement à Internet.

2.6 Sauvegardes

La règle 3-2-1 reste la référence :

  - 3 copies des données ;
  - 2 supports différents ;
  - 1 copie hors site.

Un NAS peut être la copie locale principale, mais il ne doit pas être l'unique
copie. Les instantanés ZFS protègent contre les suppressions accidentelles et
les ransomwares, pas contre la perte du serveur. La réplication ZFS vers un
second serveur, ou une sauvegarde chiffrée dans le cloud, complète le dispositif.

2.7 Entretien

  - tests SMART courts chaque semaine, longs chaque mois ;
  - scrub ZFS mensuel pour vérifier et réparer les blocs ;
  - surveillance des températures (les disques vieillissent plus vite au-delà
    d'environ 45–50 °C) ;
  - remplacement précoce des disques faibles, un disque de rechange à portée ;
  - mises à jour régulières du système et des applications.

================================================================================
3. L'ACCÈS DISTANT AVEC TAILSCALE
================================================================================

3.1 Principe

Tailscale construit un réseau privé virtuel maillé (un « tailnet ») entre les
appareils de l'utilisateur. Le logiciel s'appuie sur WireGuard et sur un plan de
contrôle centralisé pour établir des connexions pair-à-pair chiffrées. Il n'est
donc pas nécessaire d'ouvrir des ports sur la box ni de monter un VPN classique.

Chaque appareil reçoit une adresse IP Tailscale (de la forme 100.x.y.z) et,
si MagicDNS est activé, un nom d'hôte lisible.

3.2 Offre gratuite

Le plan Personal de Tailscale est gratuit et comprend notamment :

  - jusqu'à 6 utilisateurs ;
  - un nombre illimité d'appareils utilisateur ;
  - 50 ressources étiquetées incluses ;
  - 1 000 minutes par mois de ressources éphémères ;
  - les fonctions de base : connexions pair-à-pair, sous-réseaux, nœuds de
    sortie, split tunneling, MagicDNS, ACL.

C'est largement suffisant pour un foyer.

3.3 Installation sur un serveur

Sur un NAS, Tailscale est souvent disponible comme paquet natif ou application :

  - Synology : Centre de paquets ;
  - QNAP : App Center ;
  - Unraid : plugin Community Applications ;
  - TrueNAS Community : catalogue d'applications.

Sur Linux, l'installation se fait par le script officiel :

  curl -fsSL https://tailscale.com/install.sh | sh
  sudo tailscale up

Il faut ensuite installer le client Tailscale sur chaque appareil qui doit
accéder au serveur et se connecter au même compte.

3.4 Usages utiles

  - accéder aux partages SMB depuis l'extérieur ( \\nom ou smb://nom ) ;
  - atteindre l'interface web d'une application (Jellyfin sur le port 8096,
    Plex sur le port 32400, Home Assistant sur le port 8123) ;
  - monter un partage SMB sur Linux avec mount -t cifs ;
  - utiliser MagicDNS pour des noms d'hôtes stables ;
  - Taildrop pour envoyer des fichiers entre appareils ;
  - Tailscale Serve pour exposer un service local au tailnet ;
  - configurer le serveur comme nœud de sortie ou routeur de sous-réseau ;
  - restreindre l'accès par le fichier de politique du tailnet.

3.5 Tailscale sur TrueNAS

TrueNAS propose Tailscale dans son catalogue d'applications. La documentation
officielle recommande de générer une clé d'authentification (auth key) dans la
console Tailscale, puis de l'insérer dans les réglages de l'application. On peut
aussi :

  - activer le mode « Exit node » pour router le trafic d'autres appareils via
    le NAS ;
  - déclarer un routeur de sous-réseau (par exemple 192.168.0.0/24) pour les
    appareils qui ne peuvent pas recevoir Tailscale ;
  - configurer la réplication ZFS entre deux TrueNAS à travers le tailnet, sans
    ouvrir de ports.

3.6 Limites et précautions

  - Tailscale dépend d'un plan de contrôle externe pour l'authentification et la
    coordination ; ce n'est pas un système totalement hors ligne.
  - Il faut protéger son compte (authentification à deux facteurs).
  - Le partage d'un appareil doit rester explicite et limité.
  - Tailscale ne remplace pas une politique de sauvegarde ni une mise à jour du
    système.

================================================================================
4. MACHINES VIRTUELLES ET CONTENEURS
================================================================================

4.1 Deux approches

  - Les conteneurs (Docker, LXC) : légers, rapides à démarrer, adaptés aux
    applications. Ils partagent le noyau de l'hôte.
  - Les machines virtuelles (KVM, VMware, VirtualBox) : un système complet et
    isolé, adapté aux systèmes d'exploitation différents ou aux tests. Plus
    lourdes en ressources.

4.2 Sur TrueNAS

TrueNAS 25.10 « Goldeye » sépare deux interfaces :

  - « Virtualization » : machines virtuelles KVM (Windows, Linux, FreeBSD),
    avec passthrough PCIe/USB et épinglage CPU ;
  - « Containers » : applications Docker et conteneurs LXC, avec catalogue
    d'applications.

La version 25.10 ajoute l'import et l'export d'images disque de machines
virtuelles (VMDK de VMware, VDI de VirtualBox, QCOW2 de QEMU), ce qui facilite la
migration d'environnements existants.

4.3 Sur un hyperviseur dédié

Une architecture fréquente en homelab consiste à séparer les rôles :

  - un hyperviseur (Proxmox VE, VMware ESXi) pour les machines virtuelles et les
    conteneurs ;
  - un NAS (TrueNAS) pour le stockage, relié à l'hyperviseur.

Cette séparation est puissante mais plus complexe. Pour un premier serveur, il
est généralement recommandé de faire tourner TrueNAS sur du matériel dédié
(bare metal) plutôt que virtualisé avec des contrôleurs en passthrough, car
c'est le moyen le plus rapide de perdre des données.

4.4 Cas d'usage typiques

  - une VM Home Assistant OS sur Proxmox ou TrueNAS ;
  - des conteneurs pour Jellyfin, Immich, Nextcloud, Vaultwarden, AdGuard ;
  - une VM de test ou un système d'exploitation secondaire ;
  - un serveur de jeux (Minecraft) ;
  - des environnements de développement isolés.

4.5 Bonnes pratiques

  - réserver les ressources (CPU, RAM) de manière réaliste ;
  - sauvegarder les VM et les volumes de conteneurs, pas seulement les fichiers ;
  - mettre à jour l'hôte avant les invités ;
  - documenter les ports, les volumes et les dépendances ;
  - surveiller la consommation mémoire : ZFS utilise la RAM libre comme cache.

================================================================================
5. HOME ASSISTANT
================================================================================

5.1 Rôle

Home Assistant est une plateforme de domotique locale et open source. Elle
centralise les objets connectés, automatise des scènes et affiche des tableaux
de bord. Elle fonctionne sur du matériel personnel, ce qui permet à la maison de
continuer à fonctionner même sans Internet et garde les données à domicile.

5.2 Types d'installation

Home Assistant propose deux grands types d'installation :

  1. Home Assistant Operating System (HAOS) : système d'exploitation minimal et
     embarqué, recommandé pour la plupart des utilisateurs. Il inclut Home
     Assistant Core, le Supervisor et le support des applications (add-ons). Il
     s'installe sur un Raspberry Pi, un appareil Home Assistant Green ou Yellow,
     un mini-PC x86-64, ou dans une machine virtuelle.

  2. Home Assistant Container : Home Assistant Core dans un conteneur Docker
     géré par l'utilisateur. Plus léger et flexible, mais il faut gérer soi-même
     les mises à jour, et les applications (add-ons) ne sont pas disponibles.
     Certaines intégrations comme Thread et Z-Wave en dépendent.

Les méthodes « Core » et « Supervised » ont été officiellement dépréciées en
2025, ce qui renforce l'intérêt de HAOS ou du conteneur.

5.3 Installation en machine virtuelle

C'est la voie recommandée pour un serveur personnel déjà équipé :

  - télécharger l'image HAOS adaptée à l'hyperviseur (.qcow2 pour Proxmox et les
    hyperviseurs KVM, .ova pour VMware ESXi/vSphere) ;
  - créer une VM avec au moins 2 Go de RAM et 2 vCPU ;
  - démarrer la VM et ouvrir http://homeassistant.local:8123 ;
  - poursuivre l'assistant d'accueil (onboarding).

Pour Unraid, il faut activer le gestionnaire de VM, créer une VM Linux, choisir
l'image qcow2 comme disque principal et le modèle réseau virtio. Les contrôleurs
USB Zigbee ou Z-Wave peuvent être passés à la VM.

5.4 Installation en conteneur

Sur un NAS Synology ou QNAP, Home Assistant Container s'installe via Docker :

  docker run --restart always -d --name homeassistant \
    -v /chemin/vers/config:/config \
    -e TZ=Europe/Paris \
    --net=host \
    ghcr.io/home-assistant/home-assistant:stable

Ou avec Docker Compose :

  services:
    homeassistant:
      container_name: homeassistant
      image: "ghcr.io/home-assistant/home-assistant:stable"
      volumes:
        - /chemin/vers/config:/config
        - /etc/localtime:/etc/localtime:ro
        - /run/dbus:/run/dbus:ro
      restart: unless-stopped
      stop_grace_period: 60s
      privileged: true
      network_mode: host
      environment:
        TZ: Europe/Paris

L'interface est ensuite accessible sur http://adresse-du-serveur:8123.

5.5 Points d'attention

  - Prévoir un délai d'arrêt suffisant (stop_grace_period de 60 s) pour laisser
    Home Assistant fermer proprement sa base SQLite.
  - En conteneur, mapper les périphériques USB nécessaires ( /dev/ttyUSB0,
    /dev/ttyACM0 ) pour Zigbee ou Z-Wave.
  - Sauvegarder régulièrement le dossier de configuration.
  - Pour un serveur personnel, la VM HAOS est souvent le meilleur compromis :
    elle bénéficie des applications et des mises à jour intégrées, tout en
    restant isolée du reste du NAS.

================================================================================
6. TRUENAS
================================================================================

6.1 Présentation

TrueNAS est développé par iXsystems. La société le présente comme « le stockage
le plus déployé au monde », construit sur OpenZFS, avec plus d'un million
d'utilisateurs et « zéro verrouillage fournisseur ». Elle cite notamment la NASA,
Disney, Apple, Sony, Boeing, Intel, NVIDIA, Microsoft, Harvard, le MIT et l'armée
américaine parmi ses utilisateurs.

Deux éditions :

  - TrueNAS Community Edition (CE) : logiciel gratuit, open core, installable
    sur tout système x86 ; support communautaire (forums, documentation).
  - TrueNAS Enterprise : appliances clés en main (séries V, M, F, R, H, Mini)
    avec support 24/7 et SLA.

La version courante de la CE est la 25.10 « Goldeye » (sortie en octobre 2025),
avec des correctifs successifs (25.10.1, 25.10.7…). Elle repose sur Debian 12,
le noyau Linux 6.6 et OpenZFS 2.3.4.

6.2 Fonctionnalités principales

Stockage :

  - ZFS : sommes de contrôle auto-réparatrices, instantanés illimités et
    immuables, clones économes en espace, RAID-Z1/Z2/Z3, miroirs, dRAID ;
  - réplication locale et distante avec reprise automatique ;
  - compression adaptative en ligne ;
  - cache de lecture ARC et L2ARC ;
  - chiffrement des jeux de données et disques auto-chiffrants (TCG Opal).

Protocoles :

  - fichiers : SMB 2/3, NFSv3/v4.1 ;
  - blocs : iSCSI, Fibre Channel ;
  - objet : API S3, CloudSync ;
  - NVMe over Fabric (NVMe-oF) en TCP pour la CE, RDMA pour l'Enterprise.

Virtualisation :

  - machines virtuelles KVM (Windows, Linux, FreeBSD), passthrough PCIe/USB,
    épinglage CPU ;
  - conteneurs Docker et LXC, catalogue d'applications, Docker Compose ;
  - import/export d'images VMDK, VDI et QCOW2.

Administration :

  - interface web, CLI, API REST puis API versionnée JSON-RPC 2.0 sur WebSocket
    à partir de 25.10 ;
  - SNMP, Syslog, Netdata, assistance à distance ;
  - services d'annuaire : Active Directory, LDAP, Kerberos, double
    authentification ;
  - TrueNAS Connect : supervision et installation guidée depuis le navigateur.

Réseau :

  - IPv4/IPv6, de 1 à 400 GbE, LAGG, VLAN, pontage, jumbo frames.

6.3 Matériel

  - tout système x86-64 ;
  - 8 Go de RAM minimum pour un usage de base jusqu'à huit disques, +1 Go par
    disque au-delà ;
  - 16 Go comme plancher réaliste, 32 Go et plus si l'on multiplie applications
    et VM ;
  - disque de démarrage dédié (20 Go ou plus selon les versions) ;
  - disques de données de tailles identiques dans un pool ;
  - ECC recommandée mais non obligatoire pour un usage domestique.

6.4 Points forts

  - gratuit et open source (CE) ;
  - pile ZFS complète et éprouvée ;
  - stockage, virtualisation et conteneurs sur une seule plateforme ;
  - plusieurs niveaux d'accès : interface web pour débuter, CLI et API pour
    automatiser ;
  - écosystème et documentation abondants ;
  - intégration Tailscale, Proxmox et de nombreux outils.

6.5 Limites

  - complexité pour les débutants : la terminologie ZFS et les nombreux réglages
    peuvent décourager ;
  - planification du pool obligatoire (le niveau RAID-Z est figé à la création) ;
  - consommation de RAM liée au cache ZFS ;
  - certaines fonctions avancées sont réservées à l'Enterprise.

================================================================================
7. HEXOS
================================================================================

7.1 Présentation

HexOS est un système d'exploitation NAS développé par Eshtek Inc., construit
sur TrueNAS en partenariat officiel avec iXsystems. Le positionnement est clair :
« HexOS est un multiplicateur de force pour TrueNAS, pas un remplacement ». Il
s'installe sur un système TrueNAS et ajoute une interface simplifiée, tout en
conservant TrueNAS comme fondation.

L'objectif affiché : rendre un serveur personnel « aussi facile à utiliser qu'un
téléphone », sans expérience informatique. Brett Davis, PDG de TrueNAS, résume
le partenariat : « Notre collaboration combine la fiabilité d'entreprise de
TrueNAS avec l'interface conviviale de HexOS ».

7.2 Architecture

  - TrueNAS tourne en dessous : stockage ZFS, virtualisation et infrastructure
    serveur viennent de TrueNAS.
  - HexOS ajoute une interface web simplifiée, le « Command Deck », et une couche
    d'orchestration.
  - Depuis la version 1.0 (avril 2026) et le déploiement « HexOS Local »
    (achevée le 21 avril 2026), l'interface de gestion est hébergée sur le
    serveur lui-même, et non plus dans le cloud.
  - La licence reste toutefois liée à un compte : l'activation et les
    vérifications de licence contactent les services d'Eshtek. HexOS n'est donc
    pas totalement hors ligne.
  - L'interface et la CLI de TrueNAS restent accessibles : l'utilisateur garde
    le contrôle complet du système.

7.3 Fonctionnalités

Stockage :

  - assistant de mise en place qui propose une disposition sûre par défaut, avec
    possibilité de contrôle manuel ;
  - extension de la capacité par ajout de disques ;
  - Drive Certification : test des disques avant utilisation, avec un « Deep
    Check » plus poussé pour les disques d'occasion ;
  - AnyRAID (en développement) : pools ZFS avec des disques de tailles
    différentes, financé par HexOS dans OpenZFS.

Dossiers et fichiers :

  - Bring Over : migration des données depuis le cloud, un autre NAS ou des
    disques externes ;
  - import de pools ZFS existants sans modification de leurs propriétés ;
  - navigation dans les fichiers depuis le navigateur ;
  - partages compatibles Finder/Time Machine et Explorateur Windows.

Applications :

  - catalogue d'applications préconfigurées installables en un clic (Plex,
    Jellyfin, Immich, PhotoStructure, Nextcloud, Ollama, Vaultwarden, Home
    Assistant, Minecraft, etc.) ;
  - sauvegarde nocturne des applications ;
  - mises à jour automatiques.

Machines virtuelles :

  - catalogue de VM (Windows, Linux, Steam, Bazzite, Home Assistant OS, etc.) ;
  - installation automatisée en quelques minutes ;
  - passthrough matériel ;
  - client web accessible depuis un téléphone ;
  - import d'ISO personnalisées.

Sauvegardes :

  - Buddy Backups : sauvegarde chiffrée sur le serveur HexOS d'un ami, et
    réciproquement ;
  - restauration d'un dossier ou de tout le serveur, même sur une machine neuve ;
  - Buddy Backups et les VM sont sortis du bêta en novembre 2026.

Santé et exploitation :

  - Hardware Advisor : croisement des pièces avec des problèmes connus ;
  - diagnostics à la demande (stockage, mémoire, matériel) ;
  - surveillance de l'onduleur et arrêt propre ;
  - notifications par courriel et dans le tableau de bord ;
  - gestion multi-utilisateurs avec droits par dossier ;
  - interface en plusieurs langues.

Accès distant :

  - HexOS Anywhere (novembre 2026) : accès distant sécurisé avec applications
    pour téléphone et télévision, sans configuration.

7.4 Chronologie

  - Juillet 2024 : HexOS devient la première plateforme construite sur TrueNAS
    (partenariat iXsystems).
  - Mai 2025 : financement de la phase 1 d'AnyRAID (miroirs de tailles
    différentes dans OpenZFS).
  - Septembre 2025 : phase 2 d'AnyRAID (RAID-Z, contraction, rééquilibrage).
  - 1.0 : avril 2026.
  - 1.1 : 27 novembre 2026 (VM et Buddy Backup).
  - Novembre 2026 : HexOS Anywhere, applications téléphone/TV.
  - À venir : intégration TrueNAS Connect (installation depuis le navigateur,
    sans clavier ni moniteur).

7.5 Prix (décembre 2026)

HexOS est un produit payant, par serveur. Il n'y a pas d'offre gratuite
d'HexOS : la brique gratuite en dessous est TrueNAS Community Edition.

Grille publiée (promotion des Fêtes, prolongée jusqu'au 31 décembre 2026) :

  - HexOS Personal : 39 $ par an, 29 $ la première année ; jusqu'à 4 disques
    dans les pools, un serveur.
  - HexOS Home : 99 $ par an, 69 $ la première année ; aucun plafond de disques,
    un serveur.
  - HexOS Professional : 249 $ par an, 199 $ la première année ; usage
    commercial, support prioritaire, stockage jusqu'à 200 To.
  - HexOS Anywhere : 29 $ par an (accès distant).
  - Licence à vie : 299 $ une fois, 199 $ en promotion jusqu'au 1er décembre
    2026.

Attention : ces prix évoluent vite et les offres promotionnelles ont des dates
butoirs. Il faut vérifier sur hexos.com/pricing avant tout achat.

7.6 Matériel requis

La machine doit pouvoir démarrer un autre système d'exploitation et exposer son
stockage et son réseau à TrueNAS. Les serveurs TrueNAS (y compris la série
Mini-R) sont testés pour HexOS. Le matériel NAS propriétaire (Synology, QNAP)
peut être verrouillé et est à éviter.

7.7 Points forts

  - simplicité réelle pour un débutant : assistant, valeurs par défaut sûres,
    vocabulaire grand public ;
  - mêmes fondations ZFS/TrueNAS que la version complète ;
  - catalogue d'applications et de VM prêt à l'emploi ;
  - Buddy Backups : sauvegarde hors site entre amis, chiffrée ;
  - interface locale depuis avril 2026 ;
  - possibilité de revenir à TrueNAS à tout moment ;
  - données dans des formats ouverts (pools ZFS importables ailleurs).

7.8 Limites

  - produit jeune (1.x), entreprise récente ;
  - payant, par serveur, sans palier gratuit ;
  - licence liée à un compte et à des services en ligne : pas totalement
    air-gappé ;
  - certaines fonctions encore en maturation (AnyRAID, catalogue, restauration
    Buddy Backup) ;
  - dépendance à TrueNAS et à iXsystems en dessous.

================================================================================
8. COMPARAISON TRUENAS / HEXOS
================================================================================

Critère                     TrueNAS CE                     HexOS
--------------------------  -----------------------------  ----------------------------
Nature                      OS NAS complet, open source    Couche de simplification
                                                           sur TrueNAS
Prix                        Gratuit                        Payant (abonnement ou vie)
Public                      Utilisateurs avancés,         Débutants, foyers
                            homelab, entreprises
Stockage                    ZFS complet, contrôle total    ZFS via TrueNAS, assistant
Interface                   Web détaillée + CLI + API      Command Deck simplifié
Applications                Docker/LXC, catalogue          Catalogue prêt à l'emploi
Machines virtuelles         KVM, import VMDK/VDI/QCOW2      Catalogue de VM, client web
Accès distant               Tailscale, ZeroTier, WireGuard  HexOS Anywhere
Sauvegarde                  Réplication ZFS, CloudSync     Buddy Backups, Bring Over
Complexité                  Élevée                         Faible
Contrôle                    Total                          Total via TrueNAS sous-jacent
Hors ligne                  Oui                            Partiel (licence en ligne)
Maturité                    Très mature                    Jeune (1.x)

En résumé :

  - TrueNAS est la plateforme de référence pour qui veut le contrôle, la
    gratuité et la puissance, quitte à investir du temps d'apprentissage.
  - HexOS est la réponse au principal reproche fait à TrueNAS : sa complexité.
    Il simplifie la mise en place, le stockage, les applications et les VM, au
    prix d'une licence et d'une dépendance à un jeune éditeur.

================================================================================
9. ANALYSE ET RECOMMANDATIONS POUR UN COURS
================================================================================

9.1 Ce que la recherche montre

  - Le serveur personnel n'est plus seulement un disque réseau : c'est une
    petite plateforme de services (stockage, médias, domotique, VM, conteneurs).
  - Le stockage reste le socle : ZFS, redondance, instantanés, réplication et
    sauvegarde 3-2-1 sont les notions incontournables.
  - L'accès distant a été simplifié par les VPN maillés de type Tailscale, qui
    remplacent l'ouverture de ports et les VPN classiques.
  - La virtualisation et les conteneurs permettent d'isoler les services ; Home
    Assistant illustre bien les deux modes (VM HAOS ou conteneur Docker).
  - TrueNAS et HexOS représentent deux philosophies complémentaires : le
    contrôle total gratuit contre la simplicité payante, sur la même fondation
    ZFS.

9.2 Pistes pédagogiques

  1. Partir du besoin : stocker, sauvegarder, accéder, héberger.
  2. Expliquer ZFS et la différence entre redondance et sauvegarde.
  3. Faire concevoir un pool (miroir vs RAID-Z1 vs RAID-Z2) sur un cas concret.
  4. Montrer un partage SMB et un accès distant Tailscale.
  5. Déployer Home Assistant en VM, puis comparer avec un conteneur.
  6. Comparer TrueNAS et HexOS sur un même besoin, avec un tableau coût /
     complexité / contrôle.
  7. Terminer par les bonnes pratiques : mises à jour, onduleur, scrub, SMART,
     sauvegardes hors site.

9.3 Recommandation

Pour un cours, TrueNAS Community Edition peut servir de plateforme de base :
gratuite, installable sur du matériel courant, avec plusieurs niveaux d'accès
(interface web, CLI, API). HexOS peut être étudié comme cas d'étude d'une couche
de simplification récente par-dessus TrueNAS, ce qui illustre le compromis
classique entre contrôle et facilité d'usage.

Il est prudent de préciser aux étudiants que :

  - les prix et versions cités datent de décembre 2026 ;
  - HexOS est un produit jeune, dont la licence dépend d'un compte en ligne ;
  - la sauvegarde hors site reste indispensable, quelle que soit la solution.

================================================================================
10. SOURCES
================================================================================

Toutes les sources ont été consultées en décembre 2026.

Tailscale
  - Tailscale, « Access NAS, media servers, or file shares remotely ».
    https://tailscale.com/docs/use-cases/personal-or-at-home-use/access-nas-media-file-servers
  - Tailscale, « Access TrueNAS SCALE from anywhere ».
    https://tailscale.com/docs/integrations/truenas
  - Tailscale, « Pricing ».
    https://tailscale.com/pricing

Home Assistant
  - Home Assistant, « Installation ».
    https://www.home-assistant.io/installation/
  - Home Assistant, « Other systems » (VM et conteneur sur NAS).
    https://www.home-assistant.io/installation/alternative/
  - Home Assistant, « Deprecating Core and Supervised installation methods,
    and 32-bit systems » (22 mai 2025).
    https://www.home-assistant.io/blog/2025/05/22/deprecating-core-and-supervised-installation-methods-and-32-bit-systems/

TrueNAS
  - TrueNAS, « TrueNAS Community Edition ».
    https://www.truenas.com/truenas-community-edition/
  - TrueNAS, « TrueNAS Community Edition Features ».
    https://www.truenas.com/truenas-community-edition-features/
  - TrueNAS, « TrueNAS 25.10 "Goldeye" Unifies Storage, Accelerates Workloads,
    and Simplifies Management » (28 octobre 2025).
    https://www.truenas.com/blog/truenas-goldeye-25-10-release/
  - TrueNAS, « TrueNAS 25.10.1: Goldeye Matures, Performs, and Connects ».
    https://www.truenas.com/blog/truenas-25-10-1
  - TrueNAS Docs, « Accessing TrueNAS Remotely » (dernière modification
    23 novembre 2026).
    https://www.truenas.com/docs/solutions/remote-access/

HexOS
  - HexOS, site officiel.
    https://hexos.com/
  - HexOS, « Features ».
    https://hexos.com/features
  - HexOS, « Pricing ».
    https://hexos.com/pricing
  - HexOS Docs, « Black Friday Is Here, With Three New Ways to Get HexOS »
    (24 novembre 2026).
    https://docs.hexos.com/blog/2026-11-24
  - HexOS Docs, « Our Black Friday Sale Is Now a Holiday Sale »
    (29 novembre 2026).
    https://docs.hexos.com/blog/2026-11-29
  - HexOS Docs, « HexOS Is Now in the TrueNAS App Catalog »
    (24 novembre 2026).
    https://docs.hexos.com/blog/2026-11-24-truenas-app-catalog

Guides et analyses tierces
  - Electronic Enzo, « HexOS: TrueNAS Made Simple, With the Fine Print »
    (21 novembre 2026).
    https://electronicenzo.com/guides/hexos-nas-os-guide
  - CodexFuse, « How to Use TrueNAS: The Beginner's Guide » (31 octobre 2026).
    https://codexfuse.dev/blog/how-to-use-truenas
  - HomeServersGuide, « How to Build Your First NAS » (mis à jour le
    27 octobre 2026).
    https://homeserversguide.com/en/blog/build-your-first-nas
  - NASCompares, « HexOS Gets Big NAS Software Updates – Is It Worth $299
    Yet? » (16 novembre 2026).
    https://nascompares.com/2026/11/16/hexos-gets-big-nas-software-updates-is-it-worth-299-yet/
  - VirtualizationHowto, « HexOS NAS Operating System Runs on TrueNAS SCALE »
    (17 septembre 2024).
    https://www.virtualizationhowto.com/2024/09/hexos-nas-operating-system-runs-on-truenas-scale/
  - XDA Developers, « HexOS is shaping up to be the best NAS OS for everyone ».
    https://www.xda-developers.com/hexos-shaping-up-best-nas-os-everyone/

================================================================================
11. NOTES DE GÉNÉRATION
================================================================================

  - Modèle : DeepSeek V4.1 Flash (ollama-cloud, deepseek-v4.1-flash).
  - Harnais : OpenCode, mode Code.
  - Méthode : recherche web, consultation des pages officielles, puis rédaction
    en français dans un fichier texte autonome.
  - Les citations entre guillemets proviennent des sources listées ci-dessus.
    Les reformulations et la structure du document sont originales.
  - Les informations de prix, de version et de disponibilité sont datées de
    décembre 2026 et doivent être revérifiées avant usage réel.
  - Ce document ne remplace pas la documentation officielle des produits cités.

================================================================================
FIN DU DOCUMENT
================================================================================
</details>

2.Citations
La plusparts des citation sont les sources direct des application/Os donné dans le prompt. Les autres sont des tutoriel et autre information général. C'est plus un recherche ou il prend les mots importants au lieu de faire un résumé.

3. Comparaison de methode:
La première difference est la rapidité de la réponse, le document donné à été construit en moin d'une minute. Par contre, il faut donnée tout les détail fixe qu'on veut être certain que l'AI suit. Un manque dans le prompt peut donné une réponse sub-par très rapidement.

Les recherche classiques vont normalement donné plus de résultats, ce qui permet d'avoir un ensemble de sites\sources que l'AI ignore ou ne voit aucunement. 

4. Source Pivot: 
?

5.
On peut facilement guarder toutes les sources qui est la documentation des application|OS utiliser. Sinon, les autres sources sont des articles et non de la recherche.

6.
LinuxTechTips + level1Techs pour youtube, il sont très bon ajouter sur la communaté.
Les reddits des applications sont des bons moyen de poser des questions ou trouvées des solutions au problèmes.