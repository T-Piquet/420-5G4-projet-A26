from mcp import StdioServerParameters, stdio_client
from strands import Agent
from strands.tools.mcp import MCPClient

from modele import modele_local

client = MCPClient(
    lambda: stdio_client(StdioServerParameters(command="python", args=["ex5_serveur_mcp.py"]))
)

with client:
    outils = client.list_tools_sync()
    print(f"Outils reçus du serveur MCP : {[outil.tool_name for outil in outils]}\n")

    agent = Agent(
        model=modele_local(),
        tools=outils,
        system_prompt="Tu es un agent du service des réclamations. Réponds en français.",
    )
    agent("Où en est la réclamation R-1003 ?")
