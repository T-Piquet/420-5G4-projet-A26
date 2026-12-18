import os

from strands import Agent
from strands.models.ollama import OllamaModel

modele = OllamaModel(
    host=os.environ.get("OLLAMA_HOST", "http://localhost:11434"),
    model_id=os.environ.get("MODELE", "qwen2.5:3b"),
)

agent = Agent(
    model=modele,
    system_prompt="Tu es un assistant qui répond en français, en trois phrases maximum.",
)

agent("Explique ce qu'est un agent IA.")
