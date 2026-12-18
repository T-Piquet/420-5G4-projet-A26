+++
title = "Notes de cours pour passkey"
weight = 1
+++

## Introduction

Les mots de passe, les questions de sécurité, l'authentification multifactorielle et le NIP sont tous des méthodes de sécurité et d'authentification pour valider à un site Web ou une application notre identité. Ces informations sont également la cible des pirates afin de compromettre des comptes à l'issu de l'utilisateur.

La clé d'accès (passkey en anglais) est une nouvelle méthode d'authentification récente qui utilise une cryptographie à clé publique afin de préserver l'intégrité de l'utilisateur et elle est plus difficile à compromettre. Pour ce cours, nous allons couvrir les standards FIDO2, la cryptographie et son rôle pour les passkeys pendant la création et connexion à un compte, les types de passkeys, les avantages et limites des clés d'accès.

## Standards FIDO2

FIDO Alliance est l’organisation responsable de maintenir les standards techniques de FIDO2 (Fast Identity Online 2). FIDO2 est le nom technique pour les passkeys, c’est-à-dire l’authentification sans mot de passe.

Les normes établies consistent à une authentification sans mot de passe avec la cryptographie asymétrique, l’utilisation de l’API WebAuthn pour les sites afin que les utilisateurs puissent se connecter avec des passkeys et les spécifications CTAP2 (Client-to-Authenticator Protocol 2) pour pouvoir utiliser des appareils itinérants.

## Cryptographie

La cryptographie est une fondation majeure des passkeys. L’aspect mathématique dépasse le cadre du cours, donc la partie essentielle à retenir est qu’en utilisant une clé cryptographique, un message normal sera transformé en une suite aléatoire de caractères qui n’est pas reconnaissable et sans cette clé, il est très difficile de retourner au message original.

Dans l'exemple suivant, le message est « hello » et la clé est 2jd8932kd8.

```
hello + 2jd8932kd8 = X5xJCSycg14=
```

Maintenant, la clé 2jd8932kd8 est utilisée sur le message crypté pour revenir à « hello ».

```
X5xJCSycg14= + 2jd8932kd8 = hello
```

### Cryptographie asymétrique

Aussi connu sous le nom de cryptographie à clé publique, la cryptographie asymétrique dépend de deux clés, une est privée et l'autre est publique. La clé publique est utilisée pour encrypter le message et est envoyée aux autres pour s'en servir, tandis que la clé privée est la seule à pouvoir décrypter un message et reste avec l'utilisateur. Il est extrêmement difficile de reconstruire la clé privée en ayant seulement la clé publique dû à l’aspect mathématique de la cryptographie asymétrique.

## Cryptographie avec passkey

### Création d’un compte

Pour les passkeys, la cryptographie asymétrique est utilisée de la manière suivante lors de la création d’un compte:
1.	Le site, aussi appelé le Relying Party (RP), envoie d’abord un challenge cryptographique, c’est-à-dire une valeur générée par hasard, afin de s’assurer que la passkey a bien été créée comme réponse à ce challenge. La requête inclut le RP ID comme origine.
2.	Selon les paramètres utilisés du site Web ou de l’authentificateur, la personne va devoir s’authentifier localement en utilisant un NIP ou une donnée biométrique, deux méthodes souvent utilisées pour un téléphone intelligent. Ces deux données ne sont pas partagées avec le site.
3.	Une fois l’utilisateur authentifié, une paire de clés est générée du côté de l’utilisateur. La clé privée est associée à un compte d’un site en particulier et reste avec l’utilisateur. Puis, la requête du site est répondue en retournant la clé publique et le challenge signé.
4.	Le site reçoit la réponse. Il vérifie la valeur attendue du challenge et si l’origine de la réponse est le même RP ID initial. Si toute la réponse est valide, il crée un compte dont la clé publique est associée.
5.	La clé privée reste avec l’utilisateur de manière encryptée et n’est pas partagée.

![Création d'un compte avec passkey](passkey-creation.png)

Cette procédure se répète pour chaque site Web et par conséquent, toutes les passkeys sont uniques. Il est aussi possible de créer plusieurs comptes sur une plateforme et si c’est le cas, celles-ci auront chacune des paires de clés distinctes. Il est également possible d’associer plusieurs passkeys à un même compte comme méthode de sauvegarde si jamais l’accès à une clé d’accès est perdu et les supprimer selon les besoins.

### Connexion à un compte

Pour se connecter à un site où une clé d’accès a déjà été générée, la procédure est:
1.	Lorsqu’un utilisateur veut se connecter à un compte, le site va utiliser la clé publique pour créer un challenge cryptographique et l’envoie à l’utilisateur afin d’attester que c’est une connexion légitime qui provient de la bonne personne. La requête envoyée inclut le RP ID du site comme origine.
2.	Lors de la réception, l’utilisateur doit s’authentifier localement pour confirmer qu’il est la bonne personne comme c'était fait lors de la création d'un compte. La donnée utilisée pour l'authentification locale n’est pas partagée avec le site.
3.	Après cela, la clé privée sera utilisée pour créer une assertion digitale en incluant le challenge signé, le RP ID comme origine. La réponse inclut ces données et est envoyée au site.
4.	Le site reçoit l’assertion et valide la signature avec la clé publique ainsi que l’origine. Si la vérification est réussite, l’utilisateur peut se connecter.

![Connexion à un compte avec passkey](passkey-connexion.png)

## Types de passkey

Il y a deux types principaux de clé d’accès : la passkey synchronisée et la passkey attachée à un appareil. Elles ne sont pas mutuellement exclusives et une application peut avoir des passkeys qui sont synchronisées à d’autres appareils, mais ne peuvent pas être retirées de l’appareil.

### Passkey attachée à un appareil

Aussi appelé l’authentificateur de plateforme (platform authenticator ou device-bound passkey), ce type de passkey est uniquement accessible sur un seul appareil et est donc plus sécuritaire, car les clés d’accès ne sont pas sur un serveur ou une application en ligne. L’authentificateur est plus résilient, car les clés d’accès ne peuvent pas être retirées de la machine.

En revanche, cela veut aussi dire que si l’utilisateur perd accès à l’appareil, il ne peut plus utiliser les passkeys générées par celui-ci.

### Passkey synchronisée

Aussi appelé authentificateur itinérant ou transversal (roaming authenticator ou synced passkey), un utilisateur peut synchroniser ses clés d’accès afin de pouvoir les utiliser sur plusieurs machines, utiliser un authentificateur sur un appareil différent de la machine se connectant à un compte ou se servir d’une clé USB comme clé de sécurité ayant la passkey.

Les passkeys sont encryptées de bout en bout (end-to-end encryption), donc le décryptage et l’accès aux passkeys en cours de synchronisation n’est pas possible. Cela permet de bénéficier de la sécurité des passkeys tout en pouvant les utiliser sur plusieurs appareils plutôt qu’être limité à une machine. Toutefois, l’augmentation de points d’accès est aussi l’augmentation de points vulnérables à considérer.

## Avantages

### Facilité d’utilisation

Pour un mot de passe complexe, il doit souvent être créé selon certains critères comme respecter une certaine longueur de chaîne, avoir une variété de caractères ou il doit être changé après une certaine période de temps. De plus, il faut le mémoriser et taper fréquemment pour accéder aux comptes. Certains vont choisir de le noter quelque part sur un bout de papier ou un fichier texte s'il est difficile à retenir en mémoire.

Pour la passkey, simplement avoir un authentificateur et accès à son téléphone intelligent suffisent par exemple. Cela retire beaucoup de friction lors de la connexion à un compte en plus d’être plus rapide.

### Sécurité

La passkey permet de résoudre plusieurs faiblesses des mots de passe. 

- L’hammeçonnage ne fonctionne pas, car la passkey est associée avec un domaine spécifique. Par exemple, une clé d’accès est associée à site.com comme RP et elle ne peut pas être utilisée sur s1te.com avec un « 1 » plutôt que « i » du côté de l’utilisateur.
- Pour le côté du site, l’attaque de l’homme du milieu (man-in-the-middle attack) est une tactique qui peut fonctionner contre l’authentification multi-facteur, car un faux site peut utiliser le nom d’utilisateur et le mot de passe obtenus sur le vrai site et intercepter les codes. Pour une passkey, le RP va vérifier l’origine de la réponse, c’est-à-dire la destination, afin d’être certain qu’il n’y a pas eu d’interception.
- S’il y a une fuite de données, le mot de passe devient accessible à un pirate, peu importe qu’il soit hashé ou pas. Il est donc possible de compromettre un compte et si le même mot de passe est réutilisé, alors plusieurs comptes deviennent accessibles. Pour les passkeys, une base de données compromise ne fait que présenter une liste de clés publiques. Il est très difficile de déduire les clés privées et sans celles-ci, les comptes restent inaccessibles.
- Il n’y a pas de passkeys simples à deviner, car ce n’est pas l’utilisateur qui génère les clés d'accès comme les mots de passe, mais l’authentificateur.
- Les passkeys sont uniques à chaque compte. Donc dans un cas où un pirate réussit à avoir accès à une clé privée, un seul compte est compromis et pas plusieurs comme dans un cas de mot de passe réutilisé.

### Confidentialité

Puisque les clés d’accès sont uniques, cela veut dire qu’il n’est pas possible de surveiller un utilisateur en particulier à travers plusieurs sites à partir des clés publiques uniquement.


## Faiblesses

Bien que les passkeys résolvent plusieurs problèmes que les mots de passe ont, elles ne sont pas invulnérables et des défis restent présents.

- La clé d’accès est une nouvelle méthode d’authentification récente, elle n’est donc pas implémentée partout comme les mots de passe présentement. De plus, la technologie n’est pas mature et les connaissances sur les types d'attaques possibles contre les passkeys sont en cours de développement.
- Les passkeys ne couvrent pas d’autres aspects vulnérables à d’autres types d’attaques comme la possibilité d’installer un faux authentificateur ou un faible mécanisme de récupération de compte exploitable.
- L’authentificateur sur un téléphone intelligent représente un appareil de plus à utiliser pour se connecter à un compte, augmentant ainsi la nécessité d’avoir un smartphone.
- L’aspect convénient d’avoir les passkeys accessibles sur un seul appareil veut aussi dire que s’il est compromis en ayant connaissance du NIP ou en ayant possession les données biométriques, un acteur malveillant peut obtenir accès à toutes les comptes où une clé d’accès est utilisée.
- Si une personne utilise des passkeys attachées à un appareil, la perte de celui-ci veut dire aussi la perte d’accès aux passkeys générées par cet authentificateur et aux comptes si une seule passkey est associée à chaque site.


## Sources
* https://www.microsoft.com/en-us/security/business/security-101/what-is-fido2
* https://www.cloudflare.com/learning/ssl/how-does-public-key-encryption-work/
* https://en.wikipedia.org/wiki/Passkey
* https://fidoalliance.org/passkeys/
* https://www.passkeycentral.org/ 
* https://whatarepasskeys.info
* https://developer.mozilla.org/en-US/docs/Web/Security/Authentication/Passkeys
