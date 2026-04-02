# ============================================================
# global.R — Chargement données & fonctions utilitaires
# ============================================================

library(shiny)
library(shinydashboard)
library(dplyr)
library(ggplot2)
library(plotly)
library(scales)
library(tidyr)
library(stringr)
library(lubridate)
library(DT)
library(htmltools)

# ── Palette cohérente ─────────────────────────────────────
COLORS <- list(
  blue    = "#3b82f6",
  indigo  = "#6366f1",
  cyan    = "#06b6d4",
  green   = "#10b981",
  amber   = "#f59e0b",
  red     = "#ef4444",
  purple  = "#8b5cf6",
  bg      = "#0a0f1e",
  bg_card = "#1a2235",
  text    = "#f1f5f9",
  muted   = "#94a3b8"
)

PALETTE <- c(COLORS$blue, COLORS$indigo, COLORS$cyan,
             COLORS$green, COLORS$amber, COLORS$purple,
             COLORS$red, "#ec4899", "#14b8a6", "#f97316")

# ── Thème Plotly global ───────────────────────────────────
plotly_theme <- function(p, title = NULL) {
  p %>% layout(
    title = if (!is.null(title)) list(
      text = title,
      font = list(color = "#f1f5f9", size = 16, family = "Inter"),
      x = 0, xanchor = "left"
    ),
    paper_bgcolor = "rgba(0,0,0,0)",
    plot_bgcolor  = "rgba(0,0,0,0)",
    font = list(color = "#94a3b8", family = "Inter", size = 12),
    xaxis = list(
      gridcolor = "rgba(255,255,255,0.05)",
      zerolinecolor = "rgba(255,255,255,0.1)",
      tickfont = list(color = "#94a3b8")
    ),
    yaxis = list(
      gridcolor = "rgba(255,255,255,0.05)",
      zerolinecolor = "rgba(255,255,255,0.1)",
      tickfont = list(color = "#94a3b8")
    ),
    legend = list(
      bgcolor = "rgba(26,34,53,0.8)",
      bordercolor = "rgba(255,255,255,0.08)",
      font = list(color = "#94a3b8")
    ),
    margin = list(t = 50, r = 20, b = 40, l = 60),
    hoverlabel = list(
      bgcolor = "#1a2235",
      bordercolor = "#3b82f6",
      font = list(color = "#f1f5f9", family = "Inter")
    )
  ) %>%
  config(
    displayModeBar = TRUE,
    modeBarButtonsToRemove = c("lasso2d", "select2d", "autoScale2d"),
    displaylogo = FALSE,
    toImageButtonOptions = list(
      format = "png", filename = "aramisauto_graph",
      height = 600, width = 1000, scale = 2
    )
  )
}

# ── Chargement & préparation des données ─────────────────
load_data <- function() {

  clients   <- read.csv("data/table_client.csv",            stringsAsFactors = FALSE)
  commandes <- read.csv("data/table_commande_reprise.csv",  stringsAsFactors = FALSE)
  vehicules <- read.csv("data/table_vehicule.csv",          stringsAsFactors = FALSE)
  finance   <- read.csv("data/table_financement.csv",       stringsAsFactors = FALSE)
  nav       <- read.csv("data/table_navigation_web.csv",    stringsAsFactors = FALSE)
  agences   <- read.csv("data/table_nearest_agency.csv",    stringsAsFactors = FALSE)

  # Nettoyage clients
  clients <- clients %>%
    mutate(
      DATE_CREATION = lubridate::ymd_hms(DATE_CREATION, quiet = TRUE),
      AGE            = 2024 - YEAR_NAISSANCE,
      AGE_GROUP      = cut(AGE,
                           breaks = c(18, 30, 40, 50, 60, 100),
                           labels = c("18-30", "31-40", "41-50", "51-60", "60+"),
                           right  = FALSE)
    ) %>%
    filter(AGE >= 18, AGE <= 90)

  # Nettoyage commandes — séparer achats et reprises
  commandes_only <- commandes %>%
    filter(TYPE_PANIER == "Commande") %>%
    mutate(
      DATE_PANIER        = as.POSIXct(DATE_PANIER),
      PRIX_VENTE_TTC_COM = as.numeric(PRIX_VENTE_TTC_COM)
    )

  reprises <- commandes %>%
    filter(TYPE_PANIER == "Reprise")

  # Nettoyage véhicules
  vehicules <- vehicules %>%
    mutate(
      VEHICULE_MEC = as.POSIXct(VEHICULE_MEC),
      VEHICULE_AGE = as.numeric(format(Sys.Date(), "%Y")) -
                     as.numeric(format(VEHICULE_MEC, "%Y"))
    ) %>%
    select(VEHICULE_ID, VEHICULE_TYPE, VEHICULE_MODELE, VEHICULE_MARQUE,
           VEHICULE_ENERGIE, VEHICULE_CATEGORIE, VEHICULE_BOITE_VITESSE,
           VEHICULE_COULEUR, VEHICULE_KM, VEHICULE_AGE)

  # Navigation — résumé par client
  nav_summary <- nav %>%
    group_by(ID_LEAD) %>%
    summarise(
      NB_PAGES_VUES    = n(),
      NB_SESSIONS      = n_distinct(as.Date(DT)),
      A_VU_PRODUIT     = any(grepl("product|offre", FULL_PAGE_NAME, ignore.case = TRUE)),
      A_DEMANDE_DEVIS  = any(grepl("devis|quote|financ", FULL_PAGE_NAME, ignore.case = TRUE)),
      .groups = "drop"
    )

  # Table analytique principale (jointure)
  df <- clients %>%
    left_join(commandes_only %>%
                select(LEAD_ID, VEHICULE_ID, PRIX_VENTE_TTC_COM,
                       TYPE_LIVRAISON_COM, AGENCE_LIVRAISON_COM),
              by = c("ID_LEAD" = "LEAD_ID")) %>%
    left_join(vehicules, by = "VEHICULE_ID") %>%
    left_join(finance %>%
                select(LEAD_ID, FI_TYPE) %>%
                distinct(LEAD_ID, .keep_all = TRUE),
              by = c("ID_LEAD" = "LEAD_ID")) %>%
    left_join(nav_summary, by = "ID_LEAD") %>%
    left_join(agences %>%
                mutate(ZIP_CODE = as.integer(ZIP_CODE)),
              by = c("CODE_POSTAL" = "ZIP_CODE")) %>%
    mutate(
      A_ACHETE          = !is.na(PRIX_VENTE_TTC_COM),
      A_FINANCE         = !is.na(FI_TYPE),
      A_REPRISE         = ID_LEAD %in% reprises$LEAD_ID,
      LIVRAISON_DOMICILE= ifelse(!is.na(TYPE_LIVRAISON_COM),
                                  TYPE_LIVRAISON_COM == "A Domicile", FALSE),
      NB_PAGES_VUES     = replace_na(NB_PAGES_VUES, 0),
      NB_SESSIONS       = replace_na(NB_SESSIONS, 0),
      A_VU_PRODUIT      = replace_na(A_VU_PRODUIT, FALSE),
      A_DEMANDE_DEVIS   = replace_na(A_DEMANDE_DEVIS, FALSE),
      PANIER_LABEL      = case_when(
        PRIX_VENTE_TTC_COM < 15000 ~ "< 15k€",
        PRIX_VENTE_TTC_COM < 25000 ~ "15-25k€",
        PRIX_VENTE_TTC_COM < 35000 ~ "25-35k€",
        TRUE                        ~ "> 35k€"
      )
    )

  list(
    df         = df,
    clients    = clients,
    commandes  = commandes_only,
    reprises   = reprises,
    vehicules  = vehicules,
    finance    = finance,
    nav        = nav,
    nav_summary= nav_summary,
    agences    = agences
  )
}

# Chargement au démarrage
DATA <- load_data()

# ── Fonctions UI helpers ──────────────────────────────────
kpi_card <- function(value, label, icon, color = "#3b82f6", delta = NULL) {
  delta_html <- if (!is.null(delta)) {
    col <- if (grepl("^\\+", delta)) "#10b981" else "#ef4444"
    sprintf('<div class="kpi-delta" style="color:%s">%s</div>', col, delta)
  } else ""

  HTML(sprintf('
    <div class="kpi-card">
      <div class="kpi-icon" style="background:rgba(%s,0.15)">
        <span style="font-size:22px">%s</span>
      </div>
      <div class="kpi-value" style="background:linear-gradient(135deg,%s,#06b6d4);
           -webkit-background-clip:text;-webkit-text-fill-color:transparent;
           background-clip:text">%s</div>
      <div class="kpi-label">%s</div>
      %s
    </div>',
    paste(col2rgb(color), collapse = ","),
    icon, color, value, label, delta_html
  ))
}

insight_box <- function(title, text, color = "blue") {
  HTML(sprintf('
    <div class="insight-box %s">
      <div class="insight-title %s">%s</div>
      %s
    </div>', color, color, title, text))
}

section_header <- function(tag, title, subtitle = NULL) {
  sub <- if (!is.null(subtitle))
    sprintf('<div class="section-subtitle">%s</div>', subtitle) else ""
  HTML(sprintf('
    <div class="section-header">
      <div class="section-tag">%s</div>
      <div class="section-title">%s</div>
      %s
    </div>', tag, title, sub))
}

hypothesis_banner <- function(num, question, desc) {
  HTML(sprintf('
    <div class="hypothesis-banner">
      <div class="hypothesis-number">Hypothèse %s</div>
      <div class="hypothesis-question">%s</div>
      <div class="hypothesis-desc">%s</div>
    </div>', num, question, desc))
}

verdict <- function(type = "confirmed", text) {
  icons <- list(confirmed = "✓", rejected = "✗", partial = "◎")
  HTML(sprintf('<div class="verdict-badge verdict-%s">%s %s</div>',
               type, icons[[type]], text))
}

conclusion_card <- function(title, text, color = "green", icon = "💡") {
  HTML(sprintf('
    <div class="conclusion-card %s">
      <div class="conclusion-title">%s %s</div>
      <div class="conclusion-text">%s</div>
    </div>', color, icon, title, text))
}
