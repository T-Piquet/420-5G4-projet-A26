+++
title = "Partie 3 : Analyser les articles avec l'IA"
weight = 3
+++

## 3.1 Configurer le modèle Ollama

Nous allons ajouter le nœud Basic LLM Chain et y connecter un Ollama Chat Model. Il faudra créer les identifiants de connexion permettant à n8n de communiquer avec Ollama, puis sélectionner notre modèle local.

**Paramètres :**

- Base URL : `http://host.docker.internal:11434`
- Model : `llama3.2`
- Sampling Temperature : `0`

Une température de 0 permet de limiter la variation des réponses du modèle et de favoriser un format de sortie plus stable.

![Nœud Ollama Chat Model](ollama-chat-model.webp)

## 3.2 Configurer le prompt et le format de sortie

Dans le nœud Basic LLM Chain, nous allons définir les consignes permettant au modèle d’évaluer chaque article sur 10 et de produire un résumé en français. L’utilisation d’une expression permet de transmettre dynamiquement les données récupérées par le flux RSS.

**Prompt en mode Expression :**

```text
Tu notes des articles pour des étudiants en informatique.
Réponds SEULEMENT avec un objet JSON. Pas de texte avant ou après. Ne recopie pas le schéma.

Exemple de format :
{"output": {"note": 7, "resume": "Une phrase qui résume le sujet de l'article."}}

Titre : {{ $json.title }}
```

Activer l’option **Require Specific Output Format**, puis ajouter un Structured Output Parser avec l’exemple JSON suivant :

```json
{
  "note": 7,
  "resume": "Résumé de l'article."
}
```

Activer également la correction automatique du format, si l’option Auto-Fix est disponible, ou utiliser le nœud Auto-fixing Output Parser avec un modèle connecté. Dans les paramètres du Basic LLM Chain, sélectionner **On Error → Continue** pour éviter d’interrompre complètement le workflow en cas d’erreur.

![Basic LLM Chain : prompt et sortie](basic-llm-chain.webp)

![Structured Output Parser](structured-output-parser.webp)

## 3.3 Récupérer les données originales avec Merge

Le Basic LLM Chain retourne principalement les données générées par le modèle, sans nécessairement conserver le titre et le lien de l’article dans sa sortie. Nous allons utiliser le nœud Merge pour regrouper les données originales avec la note et le résumé générés par le LLM.

**Configuration du Merge :**

- Input 1 : Basic LLM Chain
- Input 2 : Limit
- Mode : Combine
- Combine By : Position

![Regroupement des données originales et des résultats du LLM](merge.webp)

Il faudra vérifier que les deux branches conservent le même nombre d’éléments et le même ordre avant la fusion.

## 3.4 Filtrer les articles

Nous allons ajouter un nœud If afin de sélectionner uniquement les articles ayant obtenu une note suffisamment élevée. Les articles ayant une note supérieure ou égale à 7 seront transmis au prochain nœud.

**Configuration de la condition :**

- Value 1 : `{{ $json.output.note }}`
- Type : Number
- Condition : Is greater than or equal to
- Value 2 : `7`

![Nœud If](if.webp)
