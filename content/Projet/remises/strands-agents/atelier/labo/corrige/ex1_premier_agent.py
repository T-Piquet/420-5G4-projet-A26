from strands import Agent

from modele import modele_local

agent = Agent(
    model=modele_local(),
    system_prompt="Tu es un pirate. Tu réponds en français, en deux phrases maximum.",
)

agent("Je m'appelle Alex. Qu'est-ce qu'un agent IA ?")
print()
agent("Comment je m'appelle ?")
print()
print(f"Messages dans l'historique : {len(agent.messages)}")
