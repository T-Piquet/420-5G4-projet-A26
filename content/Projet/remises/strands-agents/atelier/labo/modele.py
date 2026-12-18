import os

from strands.models.ollama import OllamaModel


def modele_local():
    return OllamaModel(
        host=os.environ.get("OLLAMA_HOST", "http://localhost:11434"),
        model_id=os.environ.get("MODELE", "qwen2.5:3b"),
        temperature=0.1,
    )
