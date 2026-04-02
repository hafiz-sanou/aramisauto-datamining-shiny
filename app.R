# ============================================================
# app.R — Point d'entrée
# ============================================================

source("global.R")
source("modules/accueil.R")
source("modules/hypothese1.R")
source("modules/hypothese2.R")
source("modules/hypothese3.R")
source("ui.R")
source("server.R")

shinyApp(ui = ui, server = server)
