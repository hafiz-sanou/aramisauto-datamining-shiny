# ============================================================
# modules/accueil.R — Présentation des données
# ============================================================

accueilUI <- function(id) {
  ns <- NS(id)
  tagList(
    
    # HERO
    div(style = "margin-bottom:40px; padding:48px 40px;
                 background:linear-gradient(135deg,rgba(59,130,246,0.12),rgba(99,102,241,0.08));
                 border:1px solid rgba(59,130,246,0.2); border-radius:24px; position:relative;
                 overflow:hidden;",
        
        div(style = "position:absolute;top:-60px;right:-60px;width:300px;height:300px;
                   background:radial-gradient(circle,rgba(59,130,246,0.08) 0%,transparent 70%);
                   pointer-events:none;"),
        
        div(style = "font-size:11px;font-weight:600;text-transform:uppercase;
                   letter-spacing:0.15em;color:#06b6d4;margin-bottom:12px;",
            "Projet Data Mining · M1 MAS · Université Rennes 2"),
        
        div(style = "font-size:36px;font-weight:800;color:white;
                   letter-spacing:-1px;line-height:1.2;margin-bottom:16px;",
            "Comprendre le client Aramisauto"),
        
        div(style = "font-size:15px;color:#94a3b8;line-height:1.8;max-width:700px;",
            "Ce dashboard explore les comportements d'achat de ",
            tags$strong(style = "color:#f1f5f9;", "5 660 clients réels"),
            " d'Aramisauto à travers 6 tables de données interconnectées.
           Trois hypothèses métier sont analysées statistiquement pour extraire
           des insights actionnables sur les leviers de conversion et de valeur client."),
        
        div(style = "margin-top:20px; display:flex; gap:12px; flex-wrap:wrap;",
            lapply(c("R · Shiny","Clustering · K-Means","361K lignes web","6 sources de données"),
                   function(t) tags$span(style = "padding:6px 14px;background:rgba(59,130,246,0.1);
                   border:1px solid rgba(59,130,246,0.25);border-radius:20px;
                   font-size:12px;color:#94a3b8;", t))
        )
    ),
    
    # KPIs
    section_header("Vue d'ensemble", "Les chiffres clés", "Statistiques globales du jeu de données"),
    
    fluidRow(
      column(2, uiOutput(ns("kpi_clients"))),
      column(2, uiOutput(ns("kpi_achats"))),
      column(2, uiOutput(ns("kpi_prix"))),
      column(2, uiOutput(ns("kpi_web"))),
      column(2, uiOutput(ns("kpi_finance"))),
      column(2, uiOutput(ns("kpi_reprise")))
    ),
    
    div(class = "divider"),
    
    # PRÉSENTATION DES DONNÉES
    section_header("Structure", "Les 6 tables du jeu de données",
                   "Chaque table apporte une dimension différente de la connaissance client"),
    
    fluidRow(
      lapply(list(
        list("👤", "Clients", "5 660 clients", "Profil démographique : âge, genre, ville, code postal"),
        list("🛒", "Commandes", "5 561 lignes", "Achats et reprises : prix, livraison, agence, véhicule"),
        list("🚗", "Véhicules", "4 217 véhicules", "Caractéristiques : marque, énergie, kilométrage, catégorie"),
        list("💳", "Financement", "1 638 contrats", "Type de financement : LOA ou Crédit"),
        list("🌐", "Navigation web", "361 252 logs", "Comportement en ligne : pages vues, sessions, URLs"),
        list("📍", "Agences", "6 014 entrées", "Proximité géographique : distance et durée d'accès")
      ), function(t) {
        column(2,
               div(style = "background:#1a2235;border:1px solid rgba(255,255,255,0.06);
                       border-radius:16px;padding:20px;text-align:center;
                       transition:all 0.3s;margin-bottom:16px;height:170px;
                       display:flex;flex-direction:column;justify-content:center;",
                   div(style = "font-size:28px;margin-bottom:10px;", t[[1]]),
                   div(style = "font-size:14px;font-weight:700;color:#f1f5f9;margin-bottom:4px;", t[[2]]),
                   div(style = "font-size:12px;color:#3b82f6;font-weight:600;margin-bottom:6px;", t[[3]]),
                   div(style = "font-size:11px;color:#64748b;line-height:1.4;", t[[4]])
               )
        )
      })
    ),
    
    div(class = "divider"),
    
    # DISTRIBUTIONS
    section_header("Exploration", "Distributions clés",
                   "Aperçu visuel des principales variables du jeu de données"),
    
    fluidRow(
      column(6,
             div(class = "card-custom",
                 div(style = "font-size:13px;font-weight:600;color:#f1f5f9;margin-bottom:4px;",
                     "Distribution de l'âge des clients"),
                 div(style = "font-size:12px;color:#64748b;margin-bottom:16px;",
                     "Répartition par tranche d'âge — Population active 18-90 ans"),
                 plotlyOutput(ns("plot_age"), height = "280px")
             )
      ),
      column(6,
             div(class = "card-custom",
                 div(style = "font-size:13px;font-weight:600;color:#f1f5f9;margin-bottom:4px;",
                     "Distribution des prix de vente"),
                 div(style = "font-size:12px;color:#64748b;margin-bottom:16px;",
                     "Prix TTC des véhicules achetés — Médiane : 21 299€"),
                 plotlyOutput(ns("plot_prix"), height = "280px")
             )
      )
    ),
    
    br(),
    
    fluidRow(
      column(4,
             div(class = "card-custom",
                 div(style = "font-size:13px;font-weight:600;color:#f1f5f9;margin-bottom:4px;",
                     "Répartition par genre"),
                 div(style = "font-size:12px;color:#64748b;margin-bottom:16px;",
                     "66% Hommes · 34% Femmes"),
                 plotlyOutput(ns("plot_genre"), height = "240px")
             )
      ),
      column(4,
             div(class = "card-custom",
                 div(style = "font-size:13px;font-weight:600;color:#f1f5f9;margin-bottom:4px;",
                     "Énergie des véhicules"),
                 div(style = "font-size:12px;color:#64748b;margin-bottom:16px;",
                     "Essence domine · Hybride en progression"),
                 plotlyOutput(ns("plot_energie"), height = "240px")
             )
      ),
      column(4,
             div(class = "card-custom",
                 div(style = "font-size:13px;font-weight:600;color:#f1f5f9;margin-bottom:4px;",
                     "Type de financement"),
                 div(style = "font-size:12px;color:#64748b;margin-bottom:16px;",
                     "Crédit vs LOA — 39% des clients financés"),
                 plotlyOutput(ns("plot_finance"), height = "240px")
             )
      )
    ),
    
    div(class = "divider"),
    
    # HYPOTHÈSES
    section_header("Plan d'analyse", "Les 3 hypothèses étudiées",
                   "Cliquez sur un onglet pour explorer chaque hypothèse en détail"),
    
    fluidRow(
      lapply(list(
        list("H1", "📊", "#3b82f6",
             "Le profil démographique influence-t-il le type et le prix du véhicule ?",
             "Analyse de l'impact de l'âge et du genre sur les préférences véhicule et le panier moyen.",
             "Onglet H1 · Profil & Véhicule"),
        list("H2", "🌐", "#6366f1",
             "Le comportement web prédit-il la conversion et le type de financement ?",
             "Étude du lien entre navigation, engagement digital et probabilité d'achat.",
             "Onglet H2 · Navigation & Achat"),
        list("H3", "📍", "#06b6d4",
             "La proximité géographique influence-t-elle le mode de livraison et le panier ?",
             "Impact de la distance agence sur les choix logistiques et la valeur du panier.",
             "Onglet H3 · Géographie & Panier")
      ), function(h) {
        column(4,
               div(style = sprintf("background:#1a2235;border:1px solid rgba(255,255,255,0.06);
                               border-top:3px solid %s;border-radius:16px;padding:24px;
                               margin-bottom:16px;height:220px;", h[[3]]),
                   div(style = sprintf("font-size:11px;font-weight:700;text-transform:uppercase;
                                 letter-spacing:0.15em;color:%s;margin-bottom:8px;", h[[3]]),
                       paste(h[[2]], "Hypothèse", h[[1]])),
                   div(style = "font-size:14px;font-weight:600;color:#f1f5f9;
                         line-height:1.5;margin-bottom:10px;", h[[4]]),
                   div(style = "font-size:12px;color:#64748b;line-height:1.6;
                         margin-bottom:12px;", h[[5]]),
                   div(style = sprintf("font-size:11px;color:%s;font-weight:500;", h[[3]]),
                       paste("→", h[[6]]))
               )
        )
      })
    )
  )
}

accueilServer <- function(id, DATA) {
  moduleServer(id, function(input, output, session) {
    df <- DATA$df
    
    # KPIs
    output$kpi_clients  <- renderUI(kpi_card(
      format(nrow(DATA$clients), big.mark = " "), "Clients", "👤", COLORS$blue))
    output$kpi_achats   <- renderUI(kpi_card(
      format(nrow(DATA$commandes), big.mark = " "), "Commandes", "🛒", COLORS$indigo))
    output$kpi_prix     <- renderUI(kpi_card(
      paste0(round(mean(DATA$commandes$PRIX_VENTE_TTC_COM, na.rm=TRUE)/1000,1),"k€"),
      "Prix moyen", "💰", COLORS$green))
    output$kpi_web      <- renderUI(kpi_card(
      format(nrow(DATA$nav), big.mark = " "), "Logs web", "🌐", COLORS$cyan))
    output$kpi_finance  <- renderUI(kpi_card(
      paste0(round(mean(df$A_FINANCE, na.rm=TRUE)*100), "%"),
      "Taux financement", "💳", COLORS$amber))
    output$kpi_reprise  <- renderUI(kpi_card(
      paste0(round(mean(df$A_REPRISE, na.rm=TRUE)*100), "%"),
      "Taux reprise", "🔄", COLORS$purple))
    
    # Distribution âge
    output$plot_age <- renderPlotly({
      df_age <- DATA$clients %>%
        filter(!is.na(AGE_GROUP)) %>%
        count(AGE_GROUP) %>%
        mutate(pct = n / sum(n) * 100)
      
      plot_ly(df_age, x = ~AGE_GROUP, y = ~n, type = "bar",
              marker = list(
                color = PALETTE[1:nrow(df_age)],
                line  = list(color = "rgba(0,0,0,0)", width = 0)
              ),
              text  = ~paste0(round(pct,1), "%"),
              textposition = "outside",
              textfont = list(color = "#94a3b8", size = 11),
              hovertemplate = "<b>%{x}</b><br>%{y} clients (%{text})<extra></extra>"
      ) %>% plotly_theme()
    })
    
    # Distribution prix
    output$plot_prix <- renderPlotly({
      prix <- DATA$commandes$PRIX_VENTE_TTC_COM
      plot_ly(x = ~prix, type = "histogram",
              nbinsx = 40,
              marker = list(
                color = "rgba(59,130,246,0.7)",
                line  = list(color = "rgba(59,130,246,1)", width = 0.5)
              ),
              hovertemplate = "Prix : %{x}€<br>Nb clients : %{y}<extra></extra>"
      ) %>%
        layout(
          xaxis = list(tickformat = ",.0f", ticksuffix = "€"),
          shapes = list(list(
            type = "line", x0 = median(prix, na.rm=TRUE),
            x1 = median(prix, na.rm=TRUE), y0 = 0, y1 = 1,
            yref = "paper",
            line = list(color = COLORS$amber, width = 2, dash = "dot")
          )),
          annotations = list(list(
            x = median(prix, na.rm=TRUE), y = 0.95, yref = "paper",
            text = paste0("Médiane : ", format(median(prix, na.rm=TRUE), big.mark=" "), "€"),
            showarrow = FALSE,
            font = list(color = COLORS$amber, size = 11),
            xanchor = "left", xshift = 8
          ))
        ) %>% plotly_theme()
    })
    
    # Genre
    output$plot_genre <- renderPlotly({
      df_g <- DATA$clients %>% count(GENDER) %>%
        mutate(GENDER = ifelse(GENDER == "H", "Hommes", "Femmes"))
      plot_ly(df_g, labels = ~GENDER, values = ~n, type = "pie",
              marker = list(colors = c(COLORS$blue, COLORS$purple),
                            line = list(color = "#0a0f1e", width = 2)),
              textinfo = "label+percent",
              textfont = list(color = "white", size = 12),
              hovertemplate = "<b>%{label}</b><br>%{value} clients<br>%{percent}<extra></extra>"
      ) %>% plotly_theme()
    })
    
    # Énergie
    output$plot_energie <- renderPlotly({
      df_e <- DATA$vehicules %>%
        count(VEHICULE_ENERGIE, sort = TRUE)
      plot_ly(df_e,
              x = ~n, y = ~reorder(VEHICULE_ENERGIE, n),
              type = "bar", orientation = "h",
              marker = list(
                color = PALETTE[1:nrow(df_e)],
                line  = list(color = "rgba(0,0,0,0)", width = 0)
              ),
              hovertemplate = "<b>%{y}</b><br>%{x} véhicules<extra></extra>"
      ) %>% plotly_theme()
    })
    
    # Financement
    output$plot_finance <- renderPlotly({
      df_f <- DATA$finance %>% count(FI_TYPE)
      plot_ly(df_f, labels = ~FI_TYPE, values = ~n, type = "pie",
              hole = 0.55,
              marker = list(colors = c(COLORS$indigo, COLORS$cyan),
                            line = list(color = "#0a0f1e", width = 2)),
              textinfo = "label+percent",
              textfont = list(color = "white", size = 12),
              hovertemplate = "<b>%{label}</b><br>%{value} contrats<br>%{percent}<extra></extra>"
      ) %>%
        layout(annotations = list(list(
          text = "Financement", showarrow = FALSE,
          font = list(color = "#94a3b8", size = 12)
        ))) %>%
        plotly_theme()
    })
  })
}