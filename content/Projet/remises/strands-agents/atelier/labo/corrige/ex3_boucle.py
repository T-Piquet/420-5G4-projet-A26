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


agent = Agent(
    model=modele_local(),
    tools=[prime_assurance],
    system_prompt="Tu es un conseiller en assurance. Réponds en français.",
    callback_handler=None,
)

resultat = agent(
    "Calcule la prime pour ces deux clients, puis dis-moi lequel paie le plus : "
    "Julie, 19 ans, voiture de 20 000 $ ; Marc, 45 ans, voiture de 40 000 $."
)

for numero, message in enumerate(agent.messages, start=1):
    for bloc in message["content"]:
        if "toolUse" in bloc:
            print(f"{numero}. [{message['role']}] demande l'outil {bloc['toolUse']['name']} {bloc['toolUse']['input']}")
        elif "toolResult" in bloc:
            print(f"{numero}. [{message['role']}] résultat de l'outil : {bloc['toolResult']['content']}")
        elif "text" in bloc:
            print(f"{numero}. [{message['role']}] {bloc['text'][:120]}")

print(f"\nRéponse finale : {resultat}")
