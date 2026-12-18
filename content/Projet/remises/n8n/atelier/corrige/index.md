+++
title = "Corrigé"
weight = 7
+++

Workflow complet à importer dans n8n : [veille-techno.json](veille-techno.json)

![Workflow complet exécuté](workflow-complet.webp)

## Parties 1 et 2 : Installation et récupération des données

À cette étape, n8n doit être accessible depuis `http://localhost:5678` et le modèle Llama 3.2 doit être fonctionnel.

```bash
ollama run llama3.2
```

Si le flux RSS retourne 30 articles, le nœud Limit doit permettre de conserver uniquement les trois premiers.

## Partie 3 : Analyse des articles

Chaque article doit maintenant disposer de son titre, de son lien, d’une note et d’un résumé généré par le LLM.

**Exemple de résultat après le Merge (obtenu lors de nos tests) :**

```json
{
  "output": {
    "note": 8,
    "resume": "Article sur Anna's Archive, une archive de données et de documents."
  },
  "title": "Long Live Anna's Archive",
  "link": "https://murugappan.com/long-live-annas-archive/"
}
```

## Partie 4 : Envoi du courriel

Un courriel contenant les informations de l’article doit être reçu pour chaque article ayant obtenu une note supérieure ou égale à 7.

> **Veille technologique : Long Live Anna's Archive**
>
> Titre : Long Live Anna's Archive
>
> Note : 8/10
>
> Résumé : Article sur Anna's Archive, une archive de données et de documents.
>
> Lien : https://murugappan.com/long-live-annas-archive/

## Partie 5 : Protection contre le Prompt Injection

![Résultat de l'article piégé](article-piege-resultat.webp)

Pour limiter les risques liés au Prompt Injection, plusieurs solutions peuvent être mises en place :

- Ajouter un System Prompt demandant au modèle d’ignorer les instructions contenues dans les articles.
- Ajouter une validation humaine avant l’envoi des courriels.
- Ajouter un filtre permettant de détecter certaines instructions suspectes.

Ces mécanismes permettent de réduire les risques, mais ne garantissent pas une protection complète contre le Prompt Injection.
