from strands import Agent, tool

from modele import modele_local


@tool
def prime_assurance(age: int, valeur_vehicule: float) -> float:
    """Calcule la prime annuelle d'assurance auto, en dollars.

    Args:
        age: L'âge du conducteur, en années.
        valeur_vehicule: La valeur du véhicule, en dollars.
    """
    taux = 0.08 if age < 25 else 0.05
    return round(valeur_vehicule * taux, 2)


agent_calcul = Agent(
    model=modele_local(),
    tools=[prime_assurance],
    system_prompt="Tu calcules des primes d'assurance avec ton outil. Réponds seulement avec le montant.",
    callback_handler=None,
)


@tool
def specialiste_primes(question: str) -> str:
    """Calcule une prime d'assurance auto à partir d'une question en langage naturel.

    Args:
        question: La question complète, avec l'âge du conducteur et la valeur du véhicule.
    """
    print(f"\n[orchestrateur -> spécialiste] {question}")
    reponse = str(agent_calcul(question))
    print(f"[spécialiste -> orchestrateur] {reponse.strip()}\n")
    return reponse


orchestrateur = Agent(
    model=modele_local(),
    tools=[specialiste_primes],
    system_prompt=(
        "Tu es un conseiller en assurance qui répond en français. "
        "Pour tout calcul de prime, utilise l'outil specialiste_primes."
    ),
)

orchestrateur("Mon fils de 20 ans veut assurer une voiture de 18 000 $. Combien ça coûterait par mois ?")
