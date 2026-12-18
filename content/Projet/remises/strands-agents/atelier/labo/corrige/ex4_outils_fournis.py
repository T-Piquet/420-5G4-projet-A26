from strands import Agent
from strands.vended_tools import http_request

from modele import modele_local

agent = Agent(
    model=modele_local(),
    tools=[http_request],
    system_prompt="Tu réponds en français, en trois phrases maximum.",
)

agent("Va lire https://pypi.org/pypi/strands-agents/json et dis-moi quelle est la dernière version de strands-agents.")
