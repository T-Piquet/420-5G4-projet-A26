+++
title = "Partie 4 : Automatiser l'envoi de courriels"
weight = 4
+++

## 4.1 Générer un mot de passe d’application

Pour permettre à n8n d’envoyer des courriels depuis notre compte Gmail, il faudra générer un mot de passe d’application. Ce mot de passe permettra à n8n de s’authentifier sans utiliser directement notre mot de passe Google.

1. Activer la validation en deux étapes.
2. Accéder à [myaccount.google.com/apppasswords](https://myaccount.google.com/apppasswords).
3. Créer un mot de passe d’application nommé `n8n`.
4. Copier les 16 caractères sans espaces.

Ne pas partager ce mot de passe ni l’inclure dans les captures d’écran de l’atelier.

## 4.2 Configurer le nœud Send Email

Nous allons connecter le nœud Send Email à la branche True du nœud If. Ce nœud permettra d’envoyer automatiquement les articles sélectionnés à l’aide du protocole SMTP.

**Configuration SMTP :**

| Paramètre | Valeur |
| --- | --- |
| User | Votre adresse Gmail |
| Password | Mot de passe d’application |
| Host | `smtp.gmail.com` |
| Port | `465` |
| SSL/TLS | Activé |

![Identifiants SMTP à remplir dans n8n](credential-smtp.webp)

**Subject :**

```text
Veille technologique : {{ $json.title }}
```

**Text :**

```text
Titre : {{ $json.title }}

Note : {{ $json.output.note }}/10

Résumé : {{ $json.output.resume }}

Lien : {{ $json.link }}
```

Il faudra passer les champs **Subject** et **Text** en mode **Expression** afin que n8n puisse récupérer les données des nœuds précédents.

![Nœud Send Email](send-email.webp)

## 4.3 Résoudre les problèmes de connexion

Lors de nos tests, nous avons rencontré l’erreur `ECONNREFUSED`, indiquant que la connexion au serveur SMTP n’avait pas pu être établie. Pour vérifier si le port SMTP est accessible depuis notre réseau, nous pouvons exécuter la commande suivante dans PowerShell.

```powershell
Test-NetConnection smtp.gmail.com -Port 465
```

Si `TcpTestSucceeded` retourne `False`, il faudra vérifier la configuration réseau. Dans notre cas, l’utilisation d’un partage de connexion mobile a permis de résoudre le problème.
