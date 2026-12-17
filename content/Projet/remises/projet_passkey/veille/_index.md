+++
title = "Veille technologique pour passkey"
weight = 3
+++


## Interrogation à une intelligence artificielle

La question a été posée à GPT-6 Luna en passant par Duck.ai comme intermédiaire.

Question: qu'est qu'un passkey et comment cela se distingue d'un mot de passe?

Réponse: Une **passkey** (clé d’accès) est un moyen de se connecter sans saisir de mot de passe. Elle repose sur une paire de clés cryptographiques : une clé privée conservée sur votre appareil et une clé publique enregistrée par le service. Pour vous connecter, vous confirmez généralement avec le code de déverrouillage, l’empreinte digitale ou la reconnaissance faciale de votre appareil.

La différence principale :

- **Mot de passe :** un secret que vous mémorisez et saisissez. Il peut être deviné, réutilisé ou intercepté par un faux site.
- **Passkey :** rien à mémoriser ni à taper. Elle est conçue pour fonctionner avec le vrai site ou l’application, ce qui la rend beaucoup plus résistante à l’hameçonnage.

Selon le service et l’appareil, une passkey peut être synchronisée entre plusieurs appareils ou rester liée à un seul. Donc, si vous perdez votre appareil, l’accès à la passkey dépend de la façon dont elle a été sauvegardée ou synchronisée.


## Analyse de la réponse fournie par l'IA

La réponse fournie peut fonctionner comme une introduction aux clés d’accès pour une personne n'ayant aucune expérience avec la technologie. Les deux sources fournies, [fidoalliance.org](https://fidoalliance.org/) et [passkeycentral.org](https://www.passkeycentral.org/), sont légitimes, car Fido Alliance est l’organisation qui crée les standards pour les passkeys et passkeycentral est la section de leur site Web qui explique les bases des clés d’accès.

Pour un sujet dont il y une référence principale comme l’organisation responsable des standards, l’IA fonctionne bien, car elle reprend les informations d’un seul site Web, donc il y a peu de conflits d’information parce qu'il n’y pas a plusieurs sources dont certaines expliquent de manières différentes ou il y a des erreurs. GPT-6 Luna résume donc bien les bases d’une clé d’accès.

Par contre, il aurait été facile de simplement aller directement au site de Fido Alliance et simplement lire sur les clés d’accès là-bas. L'IA est une étape supplémentaire qui aurait pu halluciner des informations pour ce sujet. Dans ce cas-ci, le résumé est fidèle aux sources fournies.

## Sources pour une veille technologique des passkeys

* https://fidoalliance.org/
    * Association ouverte qui crée les spécifications afin de maintenir la sécurité des clés d’accès et la certification de l’implémentation de la technologie. Des grandes compagnies comme Microsoft, Amazon, Google et Cisco sont présentes pour maintenir les standards.
* https://groups.google.com/a/fidoalliance.org/g/fido-dev
    * Groupe de réseau social présenté par Fido Alliance pour le développement et l’implémentation de clé d’accès.
* https://passkeys.dev/
    * Site qui se concentre sur l’aspect de développement des passkey en présentant des ressources pour programmer une authentification avec une passkey.
* https://fosstodon.org/@passkeysdev
    * Compte Mastodon officiel fourni par passkeys.dev pour surveiller le développement de l’implémentation de l’authentification par passkey.
* https://github.com/orgs/passkeydeveloper/discussions
    * Forum de discussion Github fournie par passkeys.dev pour discuter du développement de l’authentification par passkeys.