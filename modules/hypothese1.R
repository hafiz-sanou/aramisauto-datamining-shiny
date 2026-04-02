# ============================================================
# modules/hypothese1.R
# H1 : Le profil démographique influence-t-il le type
#       et le prix du véhicule acheté ?
# ============================================================

hypothese1UI <- function(id) {
  ns <- NS(id)
  tagList(
    
    # ── BANNIÈRE HYPOTHÈSE ─────────────────────────────────
    div(style = "background:linear-gradient(135deg,rgba(59,130,246,0.12),
                 rgba(99,102,241,0.08));border:1px solid rgba(59,130,246,0.25);
                 border-radius:24px;padding:36px 40px;margin-bottom:32px;
                 position:relative;overflow:hidden;",
        
        div(style = "position:absolute;top:-80px;right:-80px;width:400px;height:400px;
                   background:radial-gradient(circle,rgba(99,102,241,0.08) 0%,
                   transparent 70%);pointer-events:none;"),
        
        div(style = "font-size:11px;font-weight:700;text-transform:uppercase;
                   letter-spacing:0.2em;color:#06b6d4;margin-bottom:12px;",
            "Hypothèse 1 · Analyse Démographique"),
        
        div(style = "font-size:28px;font-weight:800;color:white;
                   letter-spacing:-0.5px;line-height:1.3;margin-bottom:16px;",
            "Le profil démographique du client",
            br(),
            span(style = "background:linear-gradient(135deg,#3b82f6,#06b6d4);
                        -webkit-background-clip:text;-webkit-text-fill-color:transparent;
                        background-clip:text;",
                 "influence-t-il ses choix de véhicule et son panier ?")),
        
        div(style = "font-size:14px;color:#94a3b8;line-height:1.8;max-width:800px;
                   margin-bottom:16px;",
            tags$strong(style="color:#f1f5f9;", "Pourquoi cette hypothèse ? "),
            "En marketing automobile, l'âge et le genre sont considérés comme
           des variables segmentantes fondamentales. Si ces caractéristiques
           influencent significativement le type de véhicule acheté et le montant
           dépensé, Aramisauto peut adapter ses offres, sa communication et
           ses recommandations produits à chaque profil client pour maximiser
           la conversion et le panier moyen."),
        
        div(style = "font-size:14px;color:#94a3b8;line-height:1.8;max-width:800px;
                   margin-bottom:20px;",
            tags$strong(style="color:#f1f5f9;", "Données utilisées : "),
            "Table clients (âge, genre) croisée avec la table commandes (prix, type de
           livraison) et la table véhicules (catégorie, énergie). Périmètre : ",
            tags$strong(style="color:#3b82f6;", "5 661 clients ayant effectué un achat.")),
        
        # Résultats des tests
        div(style = "display:flex;gap:12px;flex-wrap:wrap;",
            div(style = "background:rgba(16,185,129,0.12);border:1px solid
                       rgba(16,185,129,0.3);border-radius:12px;padding:10px 16px;",
                div(style="font-size:10px;color:#10b981;font-weight:700;
                       text-transform:uppercase;letter-spacing:0.1em;", "ANOVA"),
                div(style="font-size:13px;color:#f1f5f9;font-weight:600;margin-top:2px;",
                    "F = 53.44 · p < 2e-16 ***")),
            div(style = "background:rgba(16,185,129,0.12);border:1px solid
                       rgba(16,185,129,0.3);border-radius:12px;padding:10px 16px;",
                div(style="font-size:10px;color:#10b981;font-weight:700;
                       text-transform:uppercase;letter-spacing:0.1em;",
                    "KRUSKAL-WALLIS"),
                div(style="font-size:13px;color:#f1f5f9;font-weight:600;margin-top:2px;",
                    "χ² = 217.24 · p < 2e-16 ***")),
            div(style = "background:rgba(245,158,11,0.12);border:1px solid
                       rgba(245,158,11,0.3);border-radius:12px;padding:10px 16px;",
                div(style="font-size:10px;color:#f59e0b;font-weight:700;
                       text-transform:uppercase;letter-spacing:0.1em;", "VERDICT"),
                div(style="font-size:13px;color:#f1f5f9;font-weight:600;margin-top:2px;",
                    "✓ Hypothèse CONFIRMÉE"))
        )
    ),
    
    # ── EXPLICATION DES TESTS ──────────────────────────────
    div(style="background:#1a2235;border:1px solid rgba(255,255,255,0.06);
               border-radius:16px;padding:24px 28px;margin-bottom:24px;",
        div(style="font-size:13px;font-weight:700;color:#f1f5f9;margin-bottom:16px;
                 display:flex;align-items:center;gap:8px;",
            span(style="font-size:16px;","🔬"), "Pourquoi ces tests statistiques ?"),
        fluidRow(
          column(6,
                 div(style="border-left:3px solid #3b82f6;padding-left:16px;margin-bottom:12px;",
                     div(style="font-size:12px;font-weight:700;color:#3b82f6;
                       text-transform:uppercase;letter-spacing:0.08em;margin-bottom:6px;",
                         "Test ANOVA (Analyse de Variance)"),
                     div(style="font-size:12px;color:#94a3b8;line-height:1.7;",
                         "L'ANOVA teste si les moyennes de prix sont statistiquement différentes
                 entre les 5 tranches d'âge. Un score F élevé (53.44) signifie que
                 la variabilité entre groupes est bien plus grande que la variabilité
                 à l'intérieur de chaque groupe. La p-value < 2e-16 (soit < 0.000...001)
                 indique que ces différences ne sont PAS dues au hasard — elles sont
                 réelles et statistiquement certaines.")
                 )
          ),
          column(6,
                 div(style="border-left:3px solid #06b6d4;padding-left:16px;",
                     div(style="font-size:12px;font-weight:700;color:#06b6d4;
                       text-transform:uppercase;letter-spacing:0.08em;margin-bottom:6px;",
                         "Test de Kruskal-Wallis (non paramétrique)"),
                     div(style="font-size:12px;color:#94a3b8;line-height:1.7;",
                         "Ce test est la version robuste de l'ANOVA : il ne suppose pas que
                 les prix suivent une loi normale. Il compare les rangs des valeurs
                 plutôt que les moyennes. Avec χ² = 217.24 et p < 2e-16, les deux
                 tests concordent parfaitement. Cela renforce la fiabilité du
                 résultat : l'âge influence bien le panier, quelle que soit la
                 méthode utilisée.")
                 )
          )
        )
    ),
    
    # ── KPIs CLÉS ──────────────────────────────────────────
    div(style="font-size:10px;font-weight:700;text-transform:uppercase;
               letter-spacing:0.15em;color:#94a3b8;margin-bottom:12px;",
        "CHIFFRES CLÉS · LES 4 RÉSULTATS ESSENTIELS"),
    
    fluidRow(
      column(3, div(class="kpi-card",
                    div(class="kpi-icon",
                        style="background:rgba(59,130,246,0.15);margin:0 auto 10px;","📈"),
                    div(class="kpi-value","+25%"),
                    div(class="kpi-label","Écart panier H vs F (60+)"),
                    div(class="kpi-delta",style="color:#10b981;","24 015€ vs 19 958€")
      )),
      column(3, div(class="kpi-card",
                    div(class="kpi-icon",
                        style="background:rgba(99,102,241,0.15);margin:0 auto 10px;","🚗"),
                    div(class="kpi-value","63%"),
                    div(class="kpi-label","Part SUV chez les 60+"),
                    div(class="kpi-delta",style="color:#3b82f6;","vs 31% chez 18-30 ans")
      )),
      column(3, div(class="kpi-card",
                    div(class="kpi-icon",
                        style="background:rgba(16,185,129,0.15);margin:0 auto 10px;","🔄"),
                    div(class="kpi-value","+68%"),
                    div(class="kpi-label","Taux reprise 60+ vs 18-30"),
                    div(class="kpi-delta",style="color:#10b981;","57.4% vs 34.1%")
      )),
      column(3, div(class="kpi-card",
                    div(class="kpi-icon",
                        style="background:rgba(245,158,11,0.15);margin:0 auto 10px;","💳"),
                    div(class="kpi-value","-34%"),
                    div(class="kpi-label","Financement 60+ vs 18-30"),
                    div(class="kpi-delta",style="color:#ef4444;","32.3% vs 49.3%")
      ))
    ),
    
    div(class="divider"),
    
    # ── SECTION 1 : PRIX & GENRE ───────────────────────────
    div(style="font-size:10px;font-weight:700;text-transform:uppercase;
               letter-spacing:0.15em;color:#3b82f6;background:rgba(59,130,246,0.1);
               border:1px solid rgba(59,130,246,0.2);padding:4px 10px;
               border-radius:20px;display:inline-block;margin-bottom:8px;",
        "Analyse 1 · Prix & Démographie"),
    div(style="font-size:22px;font-weight:700;color:#f1f5f9;margin-bottom:4px;",
        "Impact de l'âge et du genre sur le panier moyen"),
    div(style="font-size:13px;color:#64748b;margin-bottom:8px;line-height:1.7;",
        "Le graphique ci-dessous compare le prix moyen d'achat selon la tranche d'âge
         (axe horizontal) et le genre (barres bleues = hommes, violettes = femmes).
         Chaque barre représente la moyenne des prix TTC payés par les clients de ce
         groupe. On peut ainsi lire directement si l'âge et le genre modifient le
         budget alloué à l'achat d'un véhicule."),
    
    fluidRow(
      column(8,
             div(class="card-custom",
                 div(style="font-size:13px;font-weight:600;color:#f1f5f9;margin-bottom:4px;",
                     "Prix moyen d'achat par âge et genre (€)"),
                 div(style="font-size:11px;color:#64748b;margin-bottom:14px;",
                     "ANOVA significative · p < 2e-16 · F = 53.44 — Les différences observées
               ne sont pas dues au hasard"),
                 plotlyOutput(ns("plot_prix_age_genre"), height="320px")
             )
      ),
      column(4,
             div(class="card-custom",style="height:100%;",
                 div(style="font-size:13px;font-weight:600;color:#f1f5f9;margin-bottom:4px;",
                     "Écart de panier Hommes / Femmes"),
                 div(style="font-size:11px;color:#64748b;margin-bottom:14px;",
                     "Différence absolue en € — plus la barre est longue, plus l'écart est
               important entre hommes et femmes dans cette tranche d'âge"),
                 plotlyOutput(ns("plot_ecart_genre"), height="320px")
             )
      )
    ),
    
    br(),
    
    div(class="insight-box",
        div(class="insight-title blue","💡 Ce que ça signifie — Ciblage par Genre"),
        tags$strong(style="color:#f1f5f9;","Lecture du graphique : "),
        "Les barres bleues (hommes) sont systématiquement plus hautes que les barres
       violettes (femmes) dans toutes les tranches d'âge. Cela montre que les hommes
       dépensent en moyenne ",
        tags$strong(style="color:#3b82f6;","+2 000€ à +4 000€ de plus"),
        " selon la tranche d'âge. L'écart maximal est observé chez les 60+ avec ",
        tags$strong(style="color:#3b82f6;","4 057€ de différence"),
        " (24 015€ vs 19 958€).",
        br(), br(),
        tags$strong(style="color:#f1f5f9;","Impact business : "),
        "Aramisauto gagnerait à différencier ses messages selon le genre.
       Pour les hommes : valoriser la puissance, la technologie et le prestige.
       Pour les femmes : mettre en avant la sécurité, la praticité et les coûts
       d'entretien. Une même voiture peut être présentée différemment selon le profil."
    ),
    
    div(class="divider"),
    
    # ── SECTION 2 : CATÉGORIE & ÉNERGIE ───────────────────
    div(style="font-size:10px;font-weight:700;text-transform:uppercase;
               letter-spacing:0.15em;color:#6366f1;background:rgba(99,102,241,0.1);
               border:1px solid rgba(99,102,241,0.2);padding:4px 10px;
               border-radius:20px;display:inline-block;margin-bottom:8px;",
        "Analyse 2 · Préférences Véhicule"),
    div(style="font-size:22px;font-weight:700;color:#f1f5f9;margin-bottom:4px;",
        "Quels véhicules chaque segment achète-t-il ?"),
    div(style="font-size:13px;color:#64748b;margin-bottom:8px;line-height:1.7;",
        "Ces deux graphiques montrent la composition des achats selon la catégorie
         (type de carrosserie) et l'énergie du véhicule, pour chaque tranche d'âge.
         Les graphiques sont exprimés en pourcentage pour permettre une comparaison
         équitable entre les groupes, qui n'ont pas tous le même nombre de clients."),
    
    fluidRow(
      column(6,
             div(class="card-custom",
                 div(style="font-size:13px;font-weight:600;color:#f1f5f9;margin-bottom:4px;",
                     "Répartition des catégories de véhicule par tranche d'âge"),
                 div(style="font-size:11px;color:#64748b;margin-bottom:6px;",
                     "Lecture : chaque barre = 100% des achats de ce groupe d'âge.
               La couleur montre la part de chaque catégorie."),
                 plotlyOutput(ns("plot_categorie_age"), height="340px")
             )
      ),
      column(6,
             div(class="card-custom",
                 div(style="font-size:13px;font-weight:600;color:#f1f5f9;margin-bottom:4px;",
                     "Type d'énergie choisi par tranche d'âge"),
                 div(style="font-size:11px;color:#64748b;margin-bottom:6px;",
                     "Lecture : chaque courbe suit l'évolution d'un type d'énergie selon
               l'âge. Une courbe qui monte = adoption croissante avec l'âge."),
                 plotlyOutput(ns("plot_energie_age"), height="340px")
             )
      )
    ),
    
    br(),
    
    div(class="insight-box green",
        div(class="insight-title green","💡 Ce que ça signifie — Préférences Produit"),
        tags$strong(style="color:#f1f5f9;","Lecture du graphique catégories : "),
        "À 18-30 ans, la citadine domine (45% des achats) — les jeunes cherchent
       un véhicule abordable, facile à garer en ville. Dès 31 ans, le SUV/4x4
       prend le dessus et atteint ",
        tags$strong(style="color:#10b981;","63% des achats chez les 60+."),
        " Ce basculement reflète l'évolution des besoins : famille, espace, confort.",
        br(), br(),
        tags$strong(style="color:#f1f5f9;","Lecture du graphique énergie : "),
        "L'essence reste dominante dans tous les groupes, mais l'hybride progresse
       régulièrement avec l'âge (11% à 18-30 ans → 23% à 60+). Les seniors
       semblent plus sensibles à la consommation et à l'écologie.",
        br(), br(),
        tags$strong(style="color:#f1f5f9;","Impact business : "),
        "La page d'accueil du site Aramisauto devrait afficher des SUV hybrides aux
       clients de 50+ ans et des citadines essence aux clients de 18-30 ans.
       Cette personnalisation de l'affichage peut augmenter significativement
       le taux de clic et de conversion."
    ),
    
    div(class="divider"),
    
    # ── SECTION 3 : REPRISE & FINANCEMENT ─────────────────
    div(style="font-size:10px;font-weight:700;text-transform:uppercase;
               letter-spacing:0.15em;color:#06b6d4;background:rgba(6,182,212,0.1);
               border:1px solid rgba(6,182,212,0.2);padding:4px 10px;
               border-radius:20px;display:inline-block;margin-bottom:8px;",
        "Analyse 3 · Comportement d'Achat"),
    div(style="font-size:22px;font-weight:700;color:#f1f5f9;margin-bottom:4px;",
        "Reprise véhicule & financement selon l'âge"),
    div(style="font-size:13px;color:#64748b;margin-bottom:8px;line-height:1.7;",
        "La reprise consiste à échanger son ancien véhicule lors de l'achat.
         Le financement correspond à un paiement par LOA (Location avec Option d'Achat)
         ou crédit plutôt qu'en comptant. Ces deux comportements révèlent la
         situation financière et la fidélité du client selon son âge."),
    
    fluidRow(
      column(6,
             div(class="card-custom",
                 div(style="font-size:13px;font-weight:600;color:#f1f5f9;margin-bottom:4px;",
                     "Taux de reprise et de financement par tranche d'âge"),
                 div(style="font-size:11px;color:#64748b;margin-bottom:6px;",
                     "Lecture : la courbe cyan = % de clients qui ont fait une reprise.
               La courbe jaune = % qui ont souscrit un financement.
               L'écartement des deux courbes révèle un profil financier opposé
               entre jeunes et seniors."),
                 plotlyOutput(ns("plot_reprise_finance"), height="300px")
             )
      ),
      column(6,
             div(class="card-custom",
                 div(style="font-size:13px;font-weight:600;color:#f1f5f9;margin-bottom:4px;",
                     "Segmentation clients : Panier moyen vs Taux de reprise"),
                 div(style="font-size:11px;color:#64748b;margin-bottom:6px;",
                     "Lecture : chaque bulle = un groupe âge × genre. La position horizontale
               = panier moyen, la position verticale = fidélité (taux reprise).
               La taille de la bulle = nombre de clients dans ce groupe.
               Les bulles en haut à droite sont les segments les plus rentables."),
                 plotlyOutput(ns("plot_bubble"), height="300px")
             )
      )
    ),
    
    br(),
    
    div(class="insight-box amber",
        div(class="insight-title amber","💡 Ce que ça signifie — Fidélisation & Finance"),
        tags$strong(style="color:#f1f5f9;","Lecture des courbes : "),
        "Les deux courbes évoluent en sens inverse avec l'âge. Plus le client est âgé,
       plus il reprend son véhicule (57.4% chez les 60+ vs 34.1% chez les 18-30),
       mais moins il finance son achat (32.3% vs 49.3%). ",
        tags$strong(style="color:#f59e0b;",
                    "Les seniors paient cash et sont fidèles.
                   Les jeunes financent et sont moins attachés à la marque."),
        br(), br(),
        tags$strong(style="color:#f1f5f9;","Lecture du graphique bulles : "),
        "Les bulles bleues (hommes) sont systématiquement plus à droite que les bulles
       violettes (femmes), confirmant un panier plus élevé. La plus grosse bulle
       (hommes 60+, 1 456 clients) est aussi celle en haut à droite : c'est le
       segment le plus rentable et le plus fidèle d'Aramisauto.",
        br(), br(),
        tags$strong(style="color:#f1f5f9;","Impact business : "),
        "Concentrer les efforts de fidélisation sur les 60+ (programmes de reprise
       privilégiés, offres VIP) et les offres de financement sur les 18-30 ans
       (taux attractifs, mensualités faibles) pour convertir ce segment moins
       stable mais à fort potentiel."
    ),
    
    div(class="divider"),
    
    # ── CONCLUSION & STRATÉGIE ─────────────────────────────
    div(style="font-size:10px;font-weight:700;text-transform:uppercase;
               letter-spacing:0.15em;color:#10b981;background:rgba(16,185,129,0.1);
               border:1px solid rgba(16,185,129,0.2);padding:4px 10px;
               border-radius:20px;display:inline-block;margin-bottom:8px;",
        "Synthèse & Recommandations"),
    div(style="font-size:22px;font-weight:700;color:#f1f5f9;margin-bottom:4px;",
        "Ce que cela signifie concrètement pour Aramisauto"),
    div(style="font-size:13px;color:#64748b;margin-bottom:20px;line-height:1.7;",
        "Les analyses précédentes convergent vers 3 recommandations opérationnelles
         directement actionnables par les équipes marketing et commerciales."),
    
    fluidRow(
      column(4,
             div(style="background:linear-gradient(135deg,rgba(59,130,246,0.1),
                   rgba(59,130,246,0.05));border:1px solid rgba(59,130,246,0.25);
                   border-radius:16px;padding:24px;min-height:220px;",
                 div(style="font-size:20px;margin-bottom:10px;","🎯"),
                 div(style="font-size:14px;font-weight:700;color:#3b82f6;margin-bottom:8px;",
                     "1. Ciblage Publicitaire Personnalisé"),
                 div(style="font-size:12px;color:#94a3b8;line-height:1.7;",
                     "Segmenter les campagnes par âge ET genre.
               Afficher des SUV premium aux hommes de 41-60 ans.
               Proposer des citadines aux femmes de 18-30 ans.
               Mettre en avant l'hybride pour les 50+ ans.")
             )
      ),
      column(4,
             div(style="background:linear-gradient(135deg,rgba(16,185,129,0.1),
                   rgba(16,185,129,0.05));border:1px solid rgba(16,185,129,0.25);
                   border-radius:16px;padding:24px;min-height:220px;",
                 div(style="font-size:20px;margin-bottom:10px;","💰"),
                 div(style="font-size:14px;font-weight:700;color:#10b981;margin-bottom:8px;",
                     "2. Politique Commerciale Différenciée"),
                 div(style="font-size:12px;color:#94a3b8;line-height:1.7;",
                     "Pour les 60+ : mettre en avant les options premium et
               les programmes de reprise. Pour les 18-30 : proposer
               des offres de financement à taux avantageux et des
               mensualités adaptées aux petits budgets.")
             )
      ),
      column(4,
             div(style="background:linear-gradient(135deg,rgba(245,158,11,0.1),
                   rgba(245,158,11,0.05));border:1px solid rgba(245,158,11,0.25);
                   border-radius:16px;padding:24px;min-height:220px;",
                 div(style="font-size:20px;margin-bottom:10px;","🔄"),
                 div(style="font-size:14px;font-weight:700;color:#f59e0b;margin-bottom:8px;",
                     "3. Programme de Fidélisation Ciblé"),
                 div(style="font-size:12px;color:#94a3b8;line-height:1.7;",
                     "Créer un programme VIP pour les 60+ (segment le plus rentable
               avec 1 456 hommes à 24 015€ de panier moyen). Développer
               des offres de premier achat pour convertir les jeunes en
               clients récurrents.")
             )
      )
    ),
    
    br(),
    
    # Verdict final
    div(style="background:linear-gradient(135deg,rgba(16,185,129,0.08),
               rgba(6,182,212,0.05));border:1px solid rgba(16,185,129,0.25);
               border-radius:20px;padding:32px;",
        div(style="display:flex;align-items:center;gap:16px;margin-bottom:16px;",
            div(style="width:48px;height:48px;background:rgba(16,185,129,0.15);
                   border-radius:12px;display:flex;align-items:center;
                   justify-content:center;font-size:24px;flex-shrink:0;","✓"),
            div(
              div(style="font-size:18px;font-weight:700;color:white;",
                  "Hypothèse H1 confirmée avec très haute significativité statistique"),
              div(style="font-size:13px;color:#10b981;margin-top:4px;",
                  "p < 2.2e-16 · ANOVA F=53.44 · Kruskal-Wallis χ²=217.24 · 5 661 obs.")
            )
        ),
        div(style="font-size:14px;color:#94a3b8;line-height:1.8;",
            tags$strong(style="color:#f1f5f9;","Conclusion : "),
            "Oui, le profil démographique influence fortement les comportements d'achat.
           L'âge détermine la catégorie de véhicule préférée (citadine chez les jeunes
           → SUV chez les seniors) et le montant dépensé (18 374€ → 22 995€).
           Le genre introduit un écart de panier systématique de +2 000€ à +4 000€
           en faveur des hommes. Ces résultats sont statistiquement certains
           (p < 2e-16) et permettent une ",
            tags$strong(style="color:#10b981;",
                        "segmentation démographique directement actionnable"),
            " pour optimiser le ciblage, les offres et la communication commerciale
           d'Aramisauto."
        )
    ),
    
    br(), br()
  )
}

hypothese1Server <- function(id, DATA) {
  moduleServer(id, function(input, output, session) {
    
    df <- DATA$df %>% filter(A_ACHETE == TRUE)
    
    # ── GRAPHIQUE 1 : Prix par âge et genre ───────────────
    output$plot_prix_age_genre <- renderPlotly({
      d <- df %>%
        filter(!is.na(AGE_GROUP), !is.na(GENDER)) %>%
        group_by(AGE_GROUP, GENDER) %>%
        summarise(prix = mean(PRIX_VENTE_TTC_COM, na.rm=TRUE),
                  n = n(), .groups="drop") %>%
        mutate(GENDER_label = ifelse(GENDER=="H","Hommes","Femmes"))
      
      plot_ly(d, x=~AGE_GROUP, y=~prix, color=~GENDER_label,
              type="bar", barmode="group",
              colors=c("Hommes"=COLORS$blue,"Femmes"=COLORS$purple),
              text=~paste0(format(round(prix),big.mark=" "),"€\n(n=",n,")"),
              textposition="outside",
              textfont=list(size=10,color="#94a3b8"),
              hovertemplate="<b>%{x} — %{fullData.name}</b><br>
                             Prix moyen : %{y:,.0f}€<extra></extra>"
      ) %>%
        layout(
          yaxis=list(tickformat=",.0f",ticksuffix="€",range=c(14000,26000)),
          legend=list(orientation="h",y=1.1,x=0.5,xanchor="center"),
          bargap=0.25
        ) %>% plotly_theme()
    })
    
    # ── GRAPHIQUE 2 : Écart H/F ────────────────────────────
    output$plot_ecart_genre <- renderPlotly({
      d <- df %>%
        filter(!is.na(AGE_GROUP), !is.na(GENDER)) %>%
        group_by(AGE_GROUP, GENDER) %>%
        summarise(prix=mean(PRIX_VENTE_TTC_COM,na.rm=TRUE),.groups="drop") %>%
        tidyr::pivot_wider(names_from=GENDER,values_from=prix) %>%
        mutate(ecart=H-F)
      
      plot_ly(d, x=~ecart, y=~AGE_GROUP, type="bar", orientation="h",
              marker=list(
                color=COLORS$blue,
                line=list(color="rgba(0,0,0,0)")
              ),
              text=~paste0("+",format(round(ecart),big.mark=" "),"€"),
              textposition="outside",
              textfont=list(color="#94a3b8",size=11),
              hovertemplate="<b>%{y}</b><br>Écart : +%{x:,.0f}€<extra></extra>"
      ) %>%
        layout(xaxis=list(tickformat=",.0f",ticksuffix="€")) %>%
        plotly_theme()
    })
    
    # ── GRAPHIQUE 3 : Catégorie par âge ───────────────────
    output$plot_categorie_age <- renderPlotly({
      d <- df %>%
        filter(!is.na(AGE_GROUP),!is.na(VEHICULE_CATEGORIE)) %>%
        count(AGE_GROUP,VEHICULE_CATEGORIE) %>%
        group_by(AGE_GROUP) %>%
        mutate(pct=n/sum(n)*100) %>% ungroup()
      
      cats <- c("4x4 et SUV","Citadine","Berline Compacte",
                "Break","Monospace","Autre")
      cols <- c(COLORS$blue,COLORS$cyan,COLORS$indigo,
                COLORS$green,COLORS$amber,COLORS$muted)
      
      p <- plot_ly()
      for(i in seq_along(cats)){
        sub <- d %>% filter(VEHICULE_CATEGORIE==cats[i])
        p <- p %>% add_trace(
          x=sub$AGE_GROUP, y=sub$pct,
          name=cats[i], type="bar",
          marker=list(color=cols[i]),
          hovertemplate=paste0("<b>",cats[i]," — %{x}</b><br>",
                               "%{y:.1f}%<extra></extra>")
        )
      }
      p %>%
        layout(
          barmode="stack",
          yaxis=list(ticksuffix="%",range=c(0,105)),
          legend=list(orientation="h",y=-0.15,x=0.5,
                      xanchor="center",font=list(size=11))
        ) %>% plotly_theme()
    })
    
    # ── GRAPHIQUE 4 : Énergie par âge ─────────────────────
    output$plot_energie_age <- renderPlotly({
      d <- df %>%
        filter(!is.na(AGE_GROUP),!is.na(VEHICULE_ENERGIE)) %>%
        count(AGE_GROUP,VEHICULE_ENERGIE) %>%
        group_by(AGE_GROUP) %>%
        mutate(pct=n/sum(n)*100) %>% ungroup()
      
      energies <- c("Essence","Hybride","Diesel","Electrique","Autre")
      cols <- c(COLORS$amber,COLORS$green,COLORS$blue,
                COLORS$cyan,COLORS$muted)
      
      p <- plot_ly()
      for(i in seq_along(energies)){
        sub <- d %>% filter(VEHICULE_ENERGIE==energies[i])
        p <- p %>% add_trace(
          x=sub$AGE_GROUP, y=sub$pct,
          name=energies[i], type="scatter", mode="lines+markers",
          line=list(color=cols[i],width=3),
          marker=list(color=cols[i],size=8,
                      line=list(color="white",width=1.5)),
          fill="tozeroy",
          fillcolor=paste0(substr(cols[i],1,7),"22"),
          hovertemplate=paste0("<b>",energies[i]," — %{x}</b><br>",
                               "%{y:.1f}%<extra></extra>")
        )
      }
      p %>%
        layout(
          yaxis=list(ticksuffix="%"),
          legend=list(orientation="h",y=-0.15,x=0.5,
                      xanchor="center",font=list(size=11))
        ) %>% plotly_theme()
    })
    
    # ── GRAPHIQUE 5 : Reprise & Financement ───────────────
    output$plot_reprise_finance <- renderPlotly({
      d <- df %>%
        filter(!is.na(AGE_GROUP)) %>%
        group_by(AGE_GROUP) %>%
        summarise(
          taux_reprise = mean(A_REPRISE,na.rm=TRUE)*100,
          taux_finance = mean(A_FINANCE,na.rm=TRUE)*100,
          .groups="drop"
        )
      
      plot_ly(d) %>%
        add_trace(x=~AGE_GROUP,y=~taux_reprise,
                  name="Taux reprise",type="scatter",mode="lines+markers",
                  line=list(color=COLORS$cyan,width=3),
                  marker=list(color=COLORS$cyan,size=9,
                              line=list(color="white",width=2)),
                  hovertemplate="<b>%{x}</b><br>Reprise : %{y:.1f}%<extra></extra>") %>%
        add_trace(x=~AGE_GROUP,y=~taux_finance,
                  name="Taux financement",type="scatter",mode="lines+markers",
                  line=list(color=COLORS$amber,width=3,dash="dot"),
                  marker=list(color=COLORS$amber,size=9,
                              line=list(color="white",width=2)),
                  hovertemplate="<b>%{x}</b><br>Financement : %{y:.1f}%<extra></extra>") %>%
        layout(
          yaxis=list(ticksuffix="%",range=c(25,65)),
          legend=list(orientation="h",y=1.1,x=0.5,xanchor="center")
        ) %>% plotly_theme()
    })
    
    # ── GRAPHIQUE 6 : Bubble chart RFM ────────────────────
    output$plot_bubble <- renderPlotly({
      d <- df %>%
        filter(!is.na(AGE_GROUP),!is.na(GENDER)) %>%
        group_by(AGE_GROUP,GENDER) %>%
        summarise(
          prix_moyen=mean(PRIX_VENTE_TTC_COM,na.rm=TRUE),
          taux_reprise=mean(A_REPRISE,na.rm=TRUE)*100,
          n=n(), .groups="drop"
        ) %>%
        mutate(label=paste0(AGE_GROUP," · ",
                            ifelse(GENDER=="H","Hommes","Femmes")))
      
      plot_ly(d,
              x=~prix_moyen, y=~taux_reprise, size=~n,
              color=~GENDER,
              colors=c("H"=COLORS$blue,"F"=COLORS$purple),
              type="scatter", mode="markers",
              text=~label,
              marker=list(opacity=0.8,sizemode="diameter",sizeref=2,
                          line=list(color="white",width=1.5)),
              hovertemplate=paste0(
                "<b>%{text}</b><br>",
                "Panier moyen : %{x:,.0f}€<br>",
                "Taux reprise : %{y:.1f}%<br>",
                "Nb clients : %{marker.size}<extra></extra>")
      ) %>%
        layout(
          xaxis=list(tickformat=",.0f",ticksuffix="€",
                     title=list(text="Panier moyen (€)",
                                font=list(color="#94a3b8"))),
          yaxis=list(ticksuffix="%",
                     title=list(text="Taux de reprise (%)",
                                font=list(color="#94a3b8"))),
          legend=list(orientation="h",y=1.1,x=0.5,xanchor="center")
        ) %>% plotly_theme()
    })
  })
}