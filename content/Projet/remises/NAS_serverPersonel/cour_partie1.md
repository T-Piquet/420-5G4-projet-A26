+++
title = "NAS partie 1: Introduction"
weight = 40
+++

## Cour Partie 1: Introduction aux Serveurs NAS

### 1. Vocabulaire important pour le cours

#### a. Serveur
Le serveur est un ordinateur qu'on utilise pour le traitement de données et le traitement de ressources. Ils ne sont pas pour être utilisés directement.

Les serveurs reçoivent une requête et répondent avec le service demandé.

Le mot serveur est souvent relié aux compagnies ou aux fins de production. Mais il est très possible d'utiliser un serveur en local.

#### b. NAS (Network Attached Storage)
Un NAS est un type de serveur lié, comme le nom dit, au stockage de données. Les NAS sont la colonne vertébrale de tout serveur personnel. Vous stockez des photos, vidéos, musique, documents.

La technologie des NAS a évolué énormément au fil des années, au point que le NAS est devenu la base du serveur local et souvent interchangable avec celui-ci.

<!-- Image : exemple de NAS domestique (serveur de stockage personnel). -->
![](../imageNote/NAS.jpg)
Example de NAS personel

#### c. TrueNAS
TrueNAS est un OS, open-source, basé sur Linux. Historiquement, TrueNAS était basé sur FreeNAS qui était un OS FreeBSD. Depuis, les éditions CORE et SCALE ont été unifiées sous le nom TrueNAS (TrueNAS, 2026).

Ce qui rend le TrueNAS moderne incroyable est comment il est facile à utiliser (comparaison aux anciens NAS) et qu'il permet l'installation d'applications, de conteneurs et de VM rapidement (TrueNAS, 2026).

#### d. HexOS
HexOS est une couche logicielle construite sur TrueNAS qui simplifie énormément l'installation et la gestion d'un NAS. Elle permet de rapidement configurer les disques, les applications et les VM (HexOS, 2026).
IMPORTANT : HexOS est très bien, mais rappelez-vous que si quelque chose manque, vous pouvez le faire avec TrueNAS, qui tourne en dessous de HexOS et reste accessible (VirtualizationHowto, 2024).

### 2. Pourquoi le NAS
Environ 50 %+ des utilisateurs moyens vont avoir au moins 2 abonnements mensuels. Mais il est fort probable que vous en avez plus.

Musique, vidéo, stockage sont tous des services qui ont commencé avec un prix raisonnable mais où le service baisse pendant que les prix augmentent.

Ou même, vous avez acheté une licence de film et vous l'avez perdue?

Le serveur NAS est une alternative privée, avec un seul prix au début (l'électricité et la panne de disque restent des paiements). Vous construisez le serveur, vous l'implémentez.

Normalement, en quelques années, le serveur va se payer par lui-même.

### 3. Ce que vous avez besoin pour créer un NAS
Un ordinateur, n'importe lequel. Vraiment.

Que vous ayez un Raspberry Pi, un vieux ordinateur portable ou des pièces non utilisées, vous pouvez créer un NAS.

TrueNAS a des exigences un peu plus hautes, surtout si on recherche des conteneurs/apps/VMs en même temps.

Et encore, HexOS a des exigences encore plus hautes.

Vous pouvez avoir un NAS sur une installation Windows, Linux (Debian, Fedora, Ubuntu, etc.), TrueNAS, ou un logiciel propriétaire.

Si vous achetez une boîte (ex. : Ugreen), elle vient avec son propre NAS manager.

Le plus cher ? La RAM et le stockage. Surtout avec le "Rampocalypse" de ce moment. Il est vraiment cher/compliqué à trouver ces pièces nécessaires à un serveur. Par contre, en ce moment, il y a un espoir, la bulle agentique est instable et les demandes sont à la baisse.

Il est important d'avoir un SSD pour le boot drive pour avoir plus de vitesse ! Celui-ci n'a pas besoin d'être énorme, 250 Go est plus que parfait. En même temps, si vous êtes intéressé aux VMs, vous devriez avoir un autre SSD pour celles-ci. (Par contre, si vous avez une installation hors TrueNAS ou similaire, un SSD central peut marcher.)

> [!info]
> Commencez avec votre demande minimale + une marge de manœuvre :
> Pas besoin de commencer votre serveur avec le meilleur des CPU, 128 Go de RAM, 200 Go de stockage en miroir.
> Si vous voulez seulement stocker des données, trouvez une bonne caisse et achetez/améliorez le serveur au besoin.

<!-- Image : intérieur d'un NAS (disques, SSD, RAM). Source : Backblaze (nas-buying-guide). -->
![](../imageNote/interior.png)
source - https://www.backblaze.com/blog/nas-buying-guide/

Dans la prochaine partie, nous allons parler du serveur tel quel.

## Sources

- TrueNAS — site officiel : [truenas.com](https://www.truenas.com/) et [TrueNAS Community Edition](https://www.truenas.com/truenas-community-edition/) (consulté en décembre 2026).
- HexOS — site officiel : [hexos.com](https://hexos.com/) (consulté en décembre 2026).
- Brandon Lee, « HexOS NAS Operating System Runs on TrueNAS SCALE », VirtualizationHowto, 17 septembre 2024. [Lien](https://www.virtualizationhowto.com/2024/09/hexos-nas-operating-system-runs-on-truenas-scale/)
