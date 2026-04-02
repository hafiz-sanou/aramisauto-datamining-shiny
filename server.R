# ============================================================
# server.R — Logique serveur
# ============================================================

server <- function(input, output, session) {
  accueilServer("accueil", DATA)
  hypothese1Server("h1", DATA)
  hypothese2Server("h2", DATA)
  hypothese3Server("h3", DATA)
}