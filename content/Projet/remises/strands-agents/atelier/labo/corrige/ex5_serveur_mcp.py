from mcp.server.mcpserver import MCPServer

serveur = MCPServer("reclamations")

RECLAMATIONS = {
    "R-1001": {"type": "auto", "montant": 4200, "statut": "ouverte"},
    "R-1002": {"type": "habitation", "montant": 15800, "statut": "fermée"},
    "R-1003": {"type": "auto", "montant": 950, "statut": "ouverte"},
}


@serveur.tool()
def statut_reclamation(numero: str) -> str:
    """Donne le type, le montant et le statut d'une réclamation d'assurance.

    Args:
        numero: Le numéro de la réclamation, par exemple R-1001.
    """
    reclamation = RECLAMATIONS.get(numero.upper())
    if reclamation is None:
        return f"Aucune réclamation trouvée pour {numero}."
    return f"{numero} : {reclamation['type']}, {reclamation['montant']} $, {reclamation['statut']}."


if __name__ == "__main__":
    serveur.run()
