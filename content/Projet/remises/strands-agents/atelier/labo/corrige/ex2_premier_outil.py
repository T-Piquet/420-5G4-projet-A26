from strands import Agent, tool

from modele import modele_local


@tool
def prime_assurance(age: int, valeur_vehicule: float) -> float:
    """Calcule la prime annuelle d'assurance auto, en dollars.

    Args:
        age: L'âge du conducteur, en années.
        valeur_vehicule: La valeur du véhicule, en dollars.
    """
    print(f"\n[outil appelé] prime_assurance(age={age}, valeur_vehicule={valeur_vehicule})")
    taux = 0.08 if age < 25 else 0.05
    return round(valeur_vehicule * taux, 2)


agent = Agent(
    model=modele_local(),
    tools=[prime_assurance],
    system_prompt="Tu es un conseiller en assurance. Réponds en français.",
)

agent("Combien paierait un conducteur de 22 ans pour une voiture de 30 000 $ ?")
