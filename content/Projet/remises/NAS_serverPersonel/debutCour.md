+++
title = "Debut recherche"
weight = 40
+++

> [!info]
> Cette page est une veille technologique sur les **NAS** (serveurs personnels). Les informations ont été collectées en décembre 2026 à partir des sources citées en fin de page. Elles serviront de base à un cours sur les serveurs personnels, avec un accent sur **TrueNAS** et **HexOS**.

## Qu'est-ce qu'un NAS ?

Un NAS (Network Attached Storage) est un appareil dédié au stockage et au partage de données sur un réseau. Aujourd'hui, un NAS ne se limite plus au partage de fichiers : il peut faire tourner des applications, servir des médias, héberger des machines virtuelles et des conteneurs, et offrir un accès à distance — en somme, un « LAN in a can » pour l'utilisateur domestique (VirtualizationHowto, 2024).

Il existe deux grandes approches pour déployer un NAS (NASCompares, 2026) :

| Approche | Exemples | Contrepartie |
|---|---|---|
| Appliance complète (matériel + OS propriétaire) | Synology, QNAP, UGREEN, ASUSTOR | Solution clé en main, mais moins de liberté sur le matériel et un écosystème fermé |
| Serveur DIY + système d'exploitation NAS | TrueNAS, Unraid, HexOS | Liberté de matériel, mais plus de mise en place |

## TrueNAS

### C'est quoi ?

TrueNAS (iXsystems) se décrit comme « une plateforme de données haute performance pour gérer tout type de données ». Elle est construite sur **OpenZFS**, « fait confiance à plus d'un million d'utilisateurs » et offre « zéro verrouillage vendor » (TrueNAS, 2026). L'entreprise se présente comme « le stockage le plus déployé au monde » et cite parmi ses clients la NASA, Disney, Apple, Sony, Boeing, Intel, NVIDIA, Microsoft, Harvard, MIT et l'armée américaine (TrueNAS, 2026).

Deux éditions existent :

- **Community Edition** : logiciel gratuit, open core, installable sur n'importe quel système x86, supporté par la communauté (forums, documentation).
- **Enterprise** : appliances clés en main (séries R, M, H, F, V, Mini) avec support 24/7 et SLA.

La version courante de la Community Edition est la **25.10** (TrueNAS, 2026).

### Fonctionnalités principales (Community Edition 25.10)

- **Stockage ZFS** : sommes de contrôle auto-réparatrices (détection et correction de la corruption, « bit rot »), instantanés illimités et immuables, clones économes en espace, RAID-Z1/Z2/Z3, miroirs, dRAID, réplication locale/ distante avec reprise automatique, compression adaptative en ligne, cache de lecture/écriture (ARC/L2ARC), chiffrement des jeux de données et disques auto-chiffrants (TCG Opal).
- **Protocoles** : fichiers (SMB 2/3, NFSv3/v4.1), blocs (iSCSI, Fibre Channel), objet (API S3 complète, CloudSync).
- **Virtualisation** : machines virtuelles KVM (Windows, Linux, FreeBSD, pass-through PCIe/USB, épinglage CPU) et conteneurs Docker/LXC avec catalogue d'applications.
- **Administration** : interface web, CLI, API REST, SNMP, Syslog, Netdata, assistance à distance ; services d'annuaire (Active Directory, LDAP, Kerberos, double authentification).
- **Réseau** : IPv4/IPv6, de 1 à 400 GbE, LAGG, VLAN, pontage.
- **Base** : noyau Linux 6.6, Debian 12.

### Accessibilité

TrueNAS est accessible depuis des clients Windows, macOS, Linux, UNIX, iOS et Android via SMB, NFS, S3 ou iSCSI (TrueNAS, 2026). L'administration est possible par l'interface web, la CLI ou l'API, et une assistance à distance est intégrée. C'est ce qui en fait une base solide pour un cours : une seule plateforme couvre le stockage, la virtualisation et les conteneurs, avec plusieurs niveaux d'accès (interface web pour débuter, CLI et API pour automatiser). À noter : Proxmox a annoncé TrueNAS comme fournisseur de solutions officiel (TrueNAS, 2026).

## HexOS

### C'est quoi ?

HexOS (Eshtek Inc.) est un système d'exploitation NAS **construit sur TrueNAS**, développé en partenariat avec iXsystems (XDA, 2024 ; HexOS, 2026). Le positionnement officiel : « HexOS est un multiplicateur de force pour TrueNAS, pas un remplacement » — il s'installe sur un système TrueNAS existant et offre une interface simplifiée tout en conservant TrueNAS comme fondation (HexOS, 2026). Brett Davis, PDG de TrueNAS, résume le partenariat ainsi : « Notre collaboration combine la fiabilité d'entreprise de TrueNAS avec l'interface conviviale de HexOS » (HexOS, 2026).

L'objectif : rendre un serveur personnel « aussi facile à utiliser qu'un téléphone », sans expérience IT (HexOS, 2026).

### Architecture

- TrueNAS SCALE tourne en dessous : le stockage (ZFS), la virtualisation et l'infrastructure serveur viennent de TrueNAS.
- HexOS ajoute une interface web simplifiée (« Command Deck ») et une couche d'orchestration basée sur le cloud : toutes les actions sont transformées en tâches mises en file d'attente (VirtualizationHowto, 2024).
- En cas de perte de connexion internet, le serveur reste accessible en réseau local, et l'interface et la CLI de TrueNAS demeurent disponibles (VirtualizationHowto, 2024). L'interface TrueNAS reste toujours accessible depuis HexOS.

### Fonctionnalités principales (HexOS, 2026)

- **Mise en place guidée** : un assistant pose quelques questions et configure les disques (disposition sûre par défaut, ou contrôle manuel complet).
- **Bring Over** : migration des données depuis le cloud, un autre NAS ou des disques externes ; les pools ZFS existants peuvent être importés tels quels.
- **Catalogue d'applications** : des centaines d'applications préconfigurées, installées en un clic (Plex, Jellyfin, Immich, PhotoStructure, Nextcloud, Ollama, Vaultwarden, Home Assistant, Minecraft, ...), avec sauvegarde nocturne des applications.
- **Machines virtuelles** : catalogue sélectionné (Windows, Linux, Steam, Bazzite, ...), mise en place en quelques minutes, pass-through matériel, accès à distance via un client web, y compris depuis un téléphone.
- **Buddy Backups** : sauvegarde chiffrée sur le serveur HexOS d'un ami (et réciproquement) ; restauration d'un dossier ou de tout le serveur, même sur un serveur neuf. Buddy Backups et les VM sont sorties du bêta en novembre 2026.
- **Santé** : Drive Certification (validation des disques avant usage, avec un « Deep Check » plus approfondi pour les disques d'occasion), Hardware Advisor (croisement des pièces avec des problèmes connus), diagnostics à la demande.
- **HexOS Anywhere** (novembre 2026) : accès à distance avec applications téléphone et TV.

### Chronologie et prix

- Juillet 2024 : HexOS devient la première plateforme construite sur TrueNAS (partenariat iXsystems).
- Mai et septembre 2025 : HexOS finance le développement d'**AnyRAID** dans OpenZFS (pools avec des disques de tailles différentes).
- À venir : intégration TrueNAS Connect (installation depuis le navigateur, sans clavier ni moniteur).
- Prix : licence par serveur, 99 $ à son lancement en 2024, en mouvement vers 299 $ (NASCompares, novembre 2026).

### Matériel requis

L'appareil doit pouvoir démarrer un autre système d'exploitation et exposer son stockage et son réseau à TrueNAS. Les serveurs TrueNAS (y compris la série Mini-R) sont testés pour HexOS ; le matériel NAS propriétaire (Synology, QNAP) peut être verrouillé et est à éviter (documentation HexOS, 2026).

## Analyse (fidèle aux sources)

- **TrueNAS** est une plateforme mature et puissante : gratuite (Community Edition), installable sur tout matériel x86, avec une pile ZFS complète, la virtualisation et les conteneurs. Son principal défaut, relevé dans les sources, est sa complexité pour les débutants (« plus complexe pour les débutants » — NASCompares ; un utilisateur le décrit comme « excessivement complexe dans ses flux de travail et peu familier dans sa terminologie » — forum VirtualizationHowto).
- **HexOS** cible précisément cet écart : il simplifie la mise en place, le stockage, les applications et les VM par-dessus TrueNAS. Les sources soulignent comme avancées récentes les plus intéressantes l'explorateur de fichiers natif, Buddy Backups et le flux de travail VM (NASCompares, 2026). Il reste toutefois un produit jeune, payant, avec une composante cloud (Command Deck), et certaines fonctionnalités (restauration Buddy Backup, catalogue d'apps) sont encore en maturation.
- **Pour le cours** : TrueNAS Community Edition peut servir de plateforme de base (gratuite, DIY, plusieurs niveaux d'accès : interface web, CLI, API), et HexOS peut être étudié comme cas d'étude d'une couche de « simplification » récente par-dessus TrueNAS. Cela illustre le compromis classique entre contrôle (TrueNAS) et facilité d'usage (HexOS).

## Sources

- TrueNAS — site officiel : [truenas.com](https://www.truenas.com/) et [TrueNAS Community Edition](https://www.truenas.com/truenas-community-edition/) (consulté en décembre 2026).
- HexOS — site officiel : [hexos.com](https://hexos.com/), [fonctionnalités](https://hexos.com/features) et [documentation](https://docs.hexos.com) (consulté en décembre 2026).
- Brandon Lee, « HexOS NAS Operating System Runs on TrueNAS SCALE », VirtualizationHowto, 17 septembre 2024. [Lien](https://www.virtualizationhowto.com/2024/09/hexos-nas-operating-system-runs-on-truenas-scale/)
- Rob Andrews, « HexOS Gets Big NAS Software Updates – Is It Worth $299 Yet? », NASCompares, 16 novembre 2026. [Lien](https://nascompares.com/2026/11/16/hexos-gets-big-nas-software-updates-is-it-worth-299-yet/)
- XDA Developers, « HexOS is shaping up to be the best NAS OS for everyone ». [Lien](https://www.xda-developers.com/hexos-shaping-up-best-nas-os-everyone/)
