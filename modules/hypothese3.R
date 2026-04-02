# ============================================================
# modules/hypothese3.R
# H3 : La proximité géographique influence-t-elle le mode
#      de livraison et le panier ? + Segmentation K-Means
# ============================================================

hypothese3UI <- function(id) {
  ns <- NS(id)
  tagList(
    
    # ── BANNIÈRE HYPOTHÈSE ─────────────────────────────────
    div(style = "background:linear-gradient(135deg,rgba(6,182,212,0.12),
                 rgba(16,185,129,0.08));border:1px solid rgba(6,182,212,0.25);
                 border-radius:24px;padding:36px 40px;margin-bottom:32px;
                 position:relative;overflow:hidden;",
        
        div(style = "position:absolute;top:-80px;right:-80px;width:400px;height:400px;
                   background:radial-gradient(circle,rgba(6,182,212,0.08) 0%,
                   transparent 70%);pointer-events:none;"),
        
        div(style = "font-size:11px;font-weight:700;text-transform:uppercase;
                   letter-spacing:0.2em;color:#06b6d4;margin-bottom:12px;",
            "Hypothèse 3 · Géographie & Segmentation"),
        
        div(style = "font-size:28px;font-weight:800;color:white;
                   letter-spacing:-0.5px;line-height:1.3;margin-bottom:16px;",
            "La distance à l'agence influence-t-elle",
            br(),
            span(style = "background:linear-gradient(135deg,#06b6d4,#10b981);
                        -webkit-background-clip:text;-webkit-text-fill-color:transparent;
                        background-clip:text;",
                 "le mode de livraison et le panier d'achat ?")),
        
        div(style = "font-size:14px;color:#94a3b8;line-height:1.8;max-width:800px;
                   margin-bottom:16px;",
            tags$strong(style="color:#f1f5f9;", "Pourquoi cette hypothèse ? "),
            "La localisation géographique du client par rapport aux agences Aramisauto
           est un facteur logistique clé. Un client éloigné ne peut pas facilement
           venir récupérer son véhicule en agence — il privilégiera la livraison à
           domicile. Si cette relation est statistiquement confirmée, Aramisauto peut
           ",
            tags$strong(style="color:#06b6d4;",
                        "adapter sa stratégie logistique et commerciale selon la zone géographique"),
            " du client. En bonus, une segmentation K-Means permet d'identifier des
           profils clients complets combinant géographie, comportement et achat."),
        
        div(style = "font-size:14px;color:#94a3b8;line-height:1.8;max-width:800px;
                   margin-bottom:20px;",
            tags$strong(style="color:#f1f5f9;", "Données utilisées : "),
            "Table agences (distance et durée d'accès par code postal) croisée avec
           la table commandes (mode de livraison, prix). La segmentation utilise
           7 variables : âge, prix, distance agence, pages vues, reprise, financement
           et livraison domicile. Périmètre : ",
            tags$strong(style="color:#06b6d4;", "5 649 clients avec données géographiques.")),
        
        div(style = "display:flex;gap:12px;flex-wrap:wrap;",
            div(style="background:rgba(6,182,212,0.12);border:1px solid
                     rgba(6,182,212,0.3);border-radius:12px;padding:10px 16px;",
                div(style="font-size:10px;color:#06b6d4;font-weight:700;
                       text-transform:uppercase;letter-spacing:0.1em;",
                    "TEST WILCOXON"),
                div(style="font-size:13px;color:#f1f5f9;font-weight:600;margin-top:2px;",
                    "W = 1 557 449 · p < 2.2e-16 ***")),
            div(style="background:rgba(16,185,129,0.12);border:1px solid
                     rgba(16,185,129,0.3);border-radius:12px;padding:10px 16px;",
                div(style="font-size:10px;color:#10b981;font-weight:700;
                       text-transform:uppercase;letter-spacing:0.1em;",
                    "CORRÉLATION SPEARMAN"),
                div(style="font-size:13px;color:#f1f5f9;font-weight:600;margin-top:2px;",
                    "ρ = 0.075 · p < 2e-08 ***")),
            div(style="background:rgba(16,185,129,0.12);border:1px solid
                     rgba(16,185,129,0.3);border-radius:12px;padding:10px 16px;",
                div(style="font-size:10px;color:#10b981;font-weight:700;
                       text-transform:uppercase;letter-spacing:0.1em;",
                    "K-MEANS · 4 CLUSTERS"),
                div(style="font-size:13px;color:#f1f5f9;font-weight:600;margin-top:2px;",
                    "Silhouette = 0.207 · n = 5 649")),
            div(style="background:rgba(16,185,129,0.12);border:1px solid
                     rgba(16,185,129,0.3);border-radius:12px;padding:10px 16px;",
                div(style="font-size:10px;color:#10b981;font-weight:700;
                       text-transform:uppercase;letter-spacing:0.1em;",
                    "VERDICT"),
                div(style="font-size:13px;color:#f1f5f9;font-weight:600;margin-top:2px;",
                    "✓ Hypothèse CONFIRMÉE"))
        )
    ),
    
    # ── EXPLICATION DES TESTS ──────────────────────────────
    div(style="background:#1a2235;border:1px solid rgba(255,255,255,0.06);
               border-radius:16px;padding:24px 28px;margin-bottom:24px;",
        div(style="font-size:13px;font-weight:700;color:#f1f5f9;margin-bottom:16px;
                 display:flex;align-items:center;gap:8px;",
            span(style="font-size:16px;","🔬"),
            "Pourquoi ces méthodes statistiques ?"),
        fluidRow(
          column(4,
                 div(style="border-left:3px solid #06b6d4;padding-left:16px;",
                     div(style="font-size:12px;font-weight:700;color:#06b6d4;
                       text-transform:uppercase;letter-spacing:0.08em;
                       margin-bottom:6px;", "Test de Wilcoxon"),
                     div(style="font-size:12px;color:#94a3b8;line-height:1.7;",
                         "Compare la distribution des distances entre deux groupes :
                 clients livrés en agence vs à domicile. Contrairement au test t
                 de Student, il ne suppose pas que les données suivent une loi normale
                 — ce qui est adapté ici car les distances sont très asymétriques
                 (beaucoup de clients proches, quelques-uns très éloignés).
                 W = 1 557 449 avec p < 2.2e-16 confirme que les deux groupes
                 ont des distances statistiquement différentes.")
                 )
          ),
          column(4,
                 div(style="border-left:3px solid #10b981;padding-left:16px;",
                     div(style="font-size:12px;font-weight:700;color:#10b981;
                       text-transform:uppercase;letter-spacing:0.08em;
                       margin-bottom:6px;", "Corrélation de Spearman"),
                     div(style="font-size:12px;color:#94a3b8;line-height:1.7;",
                         "Mesure si la distance à l'agence et le montant du panier
                 évoluent dans le même sens. ρ = 0.075 est faible mais
                 hautement significatif (p < 2e-08). Cela signifie que les
                 clients éloignés dépensent légèrement plus — peut-être parce
                 qu'ils sont prêts à faire plus d'efforts pour un véhicule
                 qui les satisfait vraiment.")
                 )
          ),
          column(4,
                 div(style="border-left:3px solid #8b5cf6;padding-left:16px;",
                     div(style="font-size:12px;font-weight:700;color:#8b5cf6;
                       text-transform:uppercase;letter-spacing:0.08em;
                       margin-bottom:6px;", "Segmentation K-Means"),
                     div(style="font-size:12px;color:#94a3b8;line-height:1.7;",
                         "Algorithme de clustering non supervisé qui regroupe les clients
                 en k groupes homogènes selon 7 variables normalisées. 'Non supervisé'
                 signifie que l'algorithme découvre seul les groupes sans étiquettes
                 prédéfinies. Le score silhouette (0.207 pour k=4) mesure la qualité
                 de la séparation : plus il est proche de 1, mieux les clusters sont
                 définis. k=4 a été choisi car il offre le meilleur équilibre entre
                 interprétabilité et qualité statistique.")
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
                        style="background:rgba(6,182,212,0.15);margin:0 auto 10px;","📍"),
                    div(class="kpi-value","2×"),
                    div(class="kpi-label","Distance domicile vs agence"),
                    div(class="kpi-delta",style="color:#06b6d4;","61km vs 30km · p < 2e-16")
      )),
      column(3, div(class="kpi-card",
                    div(class="kpi-icon",
                        style="background:rgba(16,185,129,0.15);margin:0 auto 10px;","🏠"),
                    div(class="kpi-value","38%"),
                    div(class="kpi-label","Livraison domicile à > 112km"),
                    div(class="kpi-delta",style="color:#10b981;","vs 11% à < 34km")
      )),
      column(3, div(class="kpi-card",
                    div(class="kpi-icon",
                        style="background:rgba(245,158,11,0.15);margin:0 auto 10px;","💰"),
                    div(class="kpi-value","24 008€"),
                    div(class="kpi-label","Panier moyen à Lille"),
                    div(class="kpi-delta",style="color:#f59e0b;","Agence la plus rentable")
      )),
      column(3, div(class="kpi-card",
                    div(class="kpi-icon",
                        style="background:rgba(139,92,246,0.15);margin:0 auto 10px;","🎯"),
                    div(class="kpi-value","4"),
                    div(class="kpi-label","Segments clients K-Means"),
                    div(class="kpi-delta",style="color:#8b5cf6;","Silhouette = 0.207")
      ))
    ),
    
    div(class="divider"),
    
    # ── SECTION 1 : DISTANCE & LIVRAISON ──────────────────
    div(style="font-size:10px;font-weight:700;text-transform:uppercase;
               letter-spacing:0.15em;color:#06b6d4;background:rgba(6,182,212,0.1);
               border:1px solid rgba(6,182,212,0.2);padding:4px 10px;
               border-radius:20px;display:inline-block;margin-bottom:8px;",
        "Analyse 1 · Distance & Mode de Livraison"),
    div(style="font-size:22px;font-weight:700;color:#f1f5f9;margin-bottom:4px;",
        "Plus on est loin, plus on choisit la livraison à domicile"),
    div(style="font-size:13px;color:#64748b;margin-bottom:8px;line-height:1.7;",
        "Nous avons découpé les clients en 4 quartiles selon leur distance à
         l'agence Aramisauto la plus proche. Q1 regroupe les 25% de clients
         les plus proches (< 34km), Q4 les 25% les plus éloignés (> 112km).
         Pour chaque groupe, on mesure le taux de livraison à domicile
         (% de clients ayant choisi ce mode) et le panier moyen.
         Si la distance influence vraiment ces comportements, les barres
         doivent progresser de Q1 à Q4."),
    
    fluidRow(
      column(7,
             div(class="card-custom",
                 div(style="font-size:13px;font-weight:600;color:#f1f5f9;margin-bottom:4px;",
                     "Taux de livraison domicile et panier par quartile de distance"),
                 div(style="font-size:11px;color:#64748b;margin-bottom:6px;",
                     "Lecture : les barres vertes (axe gauche) = % de clients choisissant
               la livraison domicile. La ligne jaune (axe droit) = panier moyen en €.
               Une progression de Q1 à Q4 confirme l'influence de la distance."),
                 plotlyOutput(ns("plot_distance_livraison"), height="320px")
             )
      ),
      column(5,
             div(class="card-custom",style="height:100%;",
                 div(style="font-size:13px;font-weight:600;color:#f1f5f9;margin-bottom:4px;",
                     "Distance médiane : livraison domicile vs agence"),
                 div(style="font-size:11px;color:#64748b;margin-bottom:6px;",
                     "Lecture : comparer les deux barres. La différence confirme que
               les clients livraison domicile sont géographiquement plus éloignés.
               Test de Wilcoxon : W = 1 557 449, p < 2.2e-16 — différence certaine."),
                 plotlyOutput(ns("plot_dist_boxplot"), height="320px")
             )
      )
    ),
    
    br(),
    
    div(class="insight-box",
        div(class="insight-title blue","💡 Ce que ça signifie — Logistique Géographique"),
        tags$strong(style="color:#f1f5f9;","Lecture des résultats : "),
        "Le test de Wilcoxon confirme avec une certitude quasi-absolue (p < 2.2e-16)
       que les clients choisissant la livraison domicile sont ",
        tags$strong(style="color:#3b82f6;","significativement plus éloignés"),
        " de leur agence : 61km de distance médiane contre 30km pour les clients
       venant en agence. Le taux de livraison domicile passe de ",
        tags$strong(style="color:#3b82f6;","11% (< 34km) à 38% (> 112km)"),
        " — une multiplication par 3.4 !",
        br(), br(),
        tags$strong(style="color:#f1f5f9;","Impact business : "),
        "La livraison à domicile est un service stratégique pour conquérir des
       clients hors zones urbaines. Aramisauto devrait ",
        tags$strong(style="color:#f1f5f9;",
                    "valoriser et promouvoir ce service dans les zones > 50km"),
        " de toute agence pour capter une clientèle rurale sous-représentée."
    ),
    
    div(class="divider"),
    
    # ── SECTION 2 : GÉOGRAPHIE & PANIER ───────────────────
    div(style="font-size:10px;font-weight:700;text-transform:uppercase;
               letter-spacing:0.15em;color:#10b981;background:rgba(16,185,129,0.1);
               border:1px solid rgba(16,185,129,0.2);padding:4px 10px;
               border-radius:20px;display:inline-block;margin-bottom:8px;",
        "Analyse 2 · Géographie & Valeur Client"),
    div(style="font-size:22px;font-weight:700;color:#f1f5f9;margin-bottom:4px;",
        "Quelles agences génèrent le plus de valeur ?"),
    div(style="font-size:13px;color:#64748b;margin-bottom:8px;line-height:1.7;",
        "Ce graphique classe les 15 principales agences Aramisauto selon le volume
         de clients qu'elles servent et le panier moyen de ces clients. Une agence
         avec un panier élevé ET un volume important est particulièrement stratégique.
         Le taux de livraison domicile indique la part de clients de cette zone
         qui ne viennent pas physiquement en agence."),
    
    fluidRow(
      column(8,
             div(class="card-custom",
                 div(style="font-size:13px;font-weight:600;color:#f1f5f9;margin-bottom:4px;",
                     "Top 15 agences : volume clients et panier moyen"),
                 div(style="font-size:11px;color:#64748b;margin-bottom:6px;",
                     "Lecture : barres bleues = nombre de clients (axe gauche).
               Points rouges = panier moyen en € (axe droit).
               Agences triées par volume décroissant.
               Lille se distingue avec le panier le plus élevé (24 008€)."),
                 plotlyOutput(ns("plot_agences"), height="380px")
             )
      ),
      column(4,
             div(class="card-custom",style="height:100%;",
                 div(style="font-size:13px;font-weight:600;color:#f1f5f9;margin-bottom:4px;",
                     "Taux de livraison domicile par agence"),
                 div(style="font-size:11px;color:#64748b;margin-bottom:6px;",
                     "Lecture : Paris affiche 31% de livraison domicile —
               paradoxalement élevé pour une grande ville, car beaucoup de
               clients parisiens habitent loin des agences de banlieue."),
                 plotlyOutput(ns("plot_taux_dom_agence"), height="380px")
             )
      )
    ),
    
    br(),
    
    div(class="insight-box green",
        div(class="insight-title green","💡 Ce que ça signifie — Valeur par Territoire"),
        tags$strong(style="color:#f1f5f9;","Observations clés : "),
        tags$strong(style="color:#10b981;","Lille (24 008€)"),
        " est l'agence avec le panier moyen le plus élevé malgré un volume modéré
       (219 clients). À l'opposé, ",
        tags$strong(style="color:#10b981;","Paris"),
        " cumule volume (639 clients) et panier élevé (22 655€) — c'est l'agence
       la plus stratégique. Strasbourg (20 537€) et Dijon (20 995€) ont les
       paniers les plus faibles mais des taux de livraison domicile significatifs.",
        br(), br(),
        tags$strong(style="color:#f1f5f9;","Impact business : "),
        "Les agences de Lille et Paris méritent des investissements prioritaires.
       Pour les agences à faible panier, une action sur le mix produit
       (pousser des SUV et véhicules premium) pourrait augmenter le chiffre
       d'affaires sans augmenter le volume."
    ),
    
    div(class="divider"),
    
    # ── SECTION 3 : SEGMENTATION K-MEANS ──────────────────
    div(style="font-size:10px;font-weight:700;text-transform:uppercase;
               letter-spacing:0.15em;color:#8b5cf6;background:rgba(139,92,246,0.1);
               border:1px solid rgba(139,92,246,0.2);padding:4px 10px;
               border-radius:20px;display:inline-block;margin-bottom:8px;",
        "Analyse 3 · Segmentation K-Means — Machine Learning"),
    div(style="font-size:22px;font-weight:700;color:#f1f5f9;margin-bottom:4px;",
        "4 profils clients découverts par intelligence artificielle"),
    div(style="font-size:13px;color:#64748b;margin-bottom:8px;line-height:1.7;",
        "L'algorithme K-Means a analysé simultanément 7 variables pour chaque
         client : âge, prix d'achat, distance à l'agence, pages web consultées,
         reprise véhicule, financement et mode de livraison. Sans aucune règle
         prédéfinie, il a automatiquement regroupé les 5 649 clients en 4 profils
         homogènes. Chaque profil regroupe des clients qui se ressemblent sur
         l'ensemble de ces dimensions. Le score silhouette de 0.207 indique une
         séparation correcte des clusters — les groupes sont réels et distincts,
         pas aléatoires."),
    
    # Cartes des 4 clusters
    div(style="font-size:13px;color:#64748b;margin-bottom:16px;line-height:1.7;",
        tags$strong(style="color:#f1f5f9;",
                    "Comment lire les cartes ci-dessous : "),
        "Chaque carte décrit un segment. Les indicateurs montrent les
         caractéristiques moyennes des clients de ce groupe. La taille
         (n = nombre de clients) indique l'importance du segment.
         Les recommandations sont directement actionnables par les équipes
         commerciales d'Aramisauto."),
    
    fluidRow(
      column(3,
             div(style="background:linear-gradient(135deg,rgba(59,130,246,0.12),
                   rgba(59,130,246,0.06));border:1px solid rgba(59,130,246,0.3);
                   border-top:4px solid #3b82f6;border-radius:16px;padding:20px;
                   min-height:340px;",
                 div(style="display:flex;justify-content:space-between;
                     align-items:start;margin-bottom:12px;",
                     div(style="font-size:11px;font-weight:700;color:#3b82f6;
                       text-transform:uppercase;letter-spacing:0.1em;","Cluster 1"),
                     div(style="background:rgba(59,130,246,0.15);border-radius:20px;
                       padding:3px 10px;font-size:11px;color:#3b82f6;
                       font-weight:600;","n = 2 600")
                 ),
                 div(style="font-size:18px;font-weight:700;color:white;margin-bottom:4px;",
                     "🏢 Les Autonomes Agence"),
                 div(style="font-size:11px;color:#64748b;margin-bottom:16px;",
                     "Le segment le plus large — 46% des clients"),
                 div(style="font-size:12px;color:#94a3b8;line-height:1.8;",
                     "• Âge moyen : 53 ans",br(),
                     "• Panier : 21 707€",br(),
                     "• Distance agence : 30km",br(),
                     "• 0% financement · 0% livraison domicile",br(),
                     "• Taux reprise : 52%",br(),br(),
                     tags$strong(style="color:#3b82f6;","Profil : "),
                     "Clients seniors qui paient cash, viennent en agence et
               reprennent leur ancien véhicule. Très autonomes et fidèles."
                 ),
                 br(),
                 div(style="background:rgba(59,130,246,0.1);border-radius:8px;
                     padding:10px;font-size:11px;color:#64748b;",
                     tags$strong(style="color:#3b82f6;","Recommandation : "),
                     "Programmes de fidélité et offres de reprise privilégiées.
               Ne pas surcharger de communication digitale.")
             )
      ),
      column(3,
             div(style="background:linear-gradient(135deg,rgba(139,92,246,0.12),
                   rgba(139,92,246,0.06));border:1px solid rgba(139,92,246,0.3);
                   border-top:4px solid #8b5cf6;border-radius:16px;padding:20px;
                   min-height:340px;",
                 div(style="display:flex;justify-content:space-between;
                     align-items:start;margin-bottom:12px;",
                     div(style="font-size:11px;font-weight:700;color:#8b5cf6;
                       text-transform:uppercase;letter-spacing:0.1em;","Cluster 2"),
                     div(style="background:rgba(139,92,246,0.15);border-radius:20px;
                       padding:3px 10px;font-size:11px;color:#8b5cf6;
                       font-weight:600;","n = 229")
                 ),
                 div(style="font-size:18px;font-weight:700;color:white;margin-bottom:4px;",
                     "🔍 Les Comparateurs Premium"),
                 div(style="font-size:11px;color:#64748b;margin-bottom:16px;",
                     "Segment rare mais très engagé digitalement"),
                 div(style="font-size:12px;color:#94a3b8;line-height:1.8;",
                     "• Âge moyen : 49 ans",br(),
                     "• Panier : 24 070€ ← le plus élevé",br(),
                     "• Distance agence : 43km",br(),
                     "• 37% financement · 11% livraison domicile",br(),
                     "• Pages vues : 738 ← exceptionnel",br(),br(),
                     tags$strong(style="color:#8b5cf6;","Profil : "),
                     "Clients qui comparent énormément avant d'acheter (738 pages
               vues en moyenne !). Ils finissent par acheter le plus cher."
                 ),
                 br(),
                 div(style="background:rgba(139,92,246,0.1);border-radius:8px;
                     padding:10px;font-size:11px;color:#64748b;",
                     tags$strong(style="color:#8b5cf6;","Recommandation : "),
                     "Relance personnalisée après 100 pages vues. Proposer un
               conseiller dédié pour accompagner leur décision.")
             )
      ),
      column(3,
             div(style="background:linear-gradient(135deg,rgba(6,182,212,0.12),
                   rgba(6,182,212,0.06));border:1px solid rgba(6,182,212,0.3);
                   border-top:4px solid #06b6d4;border-radius:16px;padding:20px;
                   min-height:340px;",
                 div(style="display:flex;justify-content:space-between;
                     align-items:start;margin-bottom:12px;",
                     div(style="font-size:11px;font-weight:700;color:#06b6d4;
                       text-transform:uppercase;letter-spacing:0.1em;","Cluster 3"),
                     div(style="background:rgba(6,182,212,0.15);border-radius:20px;
                       padding:3px 10px;font-size:11px;color:#06b6d4;
                       font-weight:600;","n = 1 766")
                 ),
                 div(style="font-size:18px;font-weight:700;color:white;margin-bottom:4px;",
                     "💳 Les Financés Agence"),
                 div(style="font-size:11px;color:#64748b;margin-bottom:16px;",
                     "31% des clients — tous financés"),
                 div(style="font-size:12px;color:#94a3b8;line-height:1.8;",
                     "• Âge moyen : 50 ans",br(),
                     "• Panier : 22 264€",br(),
                     "• Distance agence : 29km",br(),
                     "• 100% financement · 0% livraison domicile",br(),
                     "• Taux reprise : 53%",br(),br(),
                     tags$strong(style="color:#06b6d4;","Profil : "),
                     "Clients proches géographiquement, qui viennent en agence
               et financent systématiquement leur achat (LOA ou Crédit)."
                 ),
                 br(),
                 div(style="background:rgba(6,182,212,0.1);border-radius:8px;
                     padding:10px;font-size:11px;color:#64748b;",
                     tags$strong(style="color:#06b6d4;","Recommandation : "),
                     "Optimiser les offres de financement en agence.
               Proposer des simulations LOA dès l'accueil.")
             )
      ),
      column(3,
             div(style="background:linear-gradient(135deg,rgba(16,185,129,0.12),
                   rgba(16,185,129,0.06));border:1px solid rgba(16,185,129,0.3);
                   border-top:4px solid #10b981;border-radius:16px;padding:20px;
                   min-height:340px;",
                 div(style="display:flex;justify-content:space-between;
                     align-items:start;margin-bottom:12px;",
                     div(style="font-size:11px;font-weight:700;color:#10b981;
                       text-transform:uppercase;letter-spacing:0.1em;","Cluster 4"),
                     div(style="background:rgba(16,185,129,0.15);border-radius:20px;
                       padding:3px 10px;font-size:11px;color:#10b981;
                       font-weight:600;","n = 1 054")
                 ),
                 div(style="font-size:18px;font-weight:700;color:white;margin-bottom:4px;",
                     "🏠 Les Digitaux Distants"),
                 div(style="font-size:11px;color:#64748b;margin-bottom:16px;",
                     "19% des clients — 100% livraison domicile"),
                 div(style="font-size:12px;color:#94a3b8;line-height:1.8;",
                     "• Âge moyen : 51 ans",br(),
                     "• Panier : 21 385€",br(),
                     "• Distance agence : 62km ← le plus loin",br(),
                     "• 34% financement · 100% livraison domicile",br(),
                     "• Taux reprise : 29% ← le plus faible",br(),br(),
                     tags$strong(style="color:#10b981;","Profil : "),
                     "Clients éloignés qui achètent 100% en ligne et se font
               livrer. Faible taux de reprise — primo-acheteurs Aramisauto."
                 ),
                 br(),
                 div(style="background:rgba(16,185,129,0.1);border-radius:8px;
                     padding:10px;font-size:11px;color:#64748b;",
                     tags$strong(style="color:#10b981;","Recommandation : "),
                     "Simplifier le parcours d'achat 100% digital. Offrir la
               livraison gratuite comme argument de conversion.")
             )
      )
    ),
    
    br(),
    
    # Graphiques clustering
    div(style="font-size:13px;color:#64748b;margin-bottom:16px;line-height:1.7;",
        tags$strong(style="color:#f1f5f9;","Visualisation des clusters : "),
        "Le graphique de gauche montre le profil moyen de chaque cluster sur
         toutes les variables (radar chart). Chaque axe représente une variable
         normalisée — plus la surface colorée est grande, plus le cluster est
         'intense' sur cette variable. Le graphique de droite montre la
         distribution des clusters selon les deux variables les plus
         discriminantes : le panier et la distance à l'agence."),
    
    fluidRow(
      column(6,
             div(class="card-custom",
                 div(style="font-size:13px;font-weight:600;color:#f1f5f9;margin-bottom:4px;",
                     "Profil radar des 4 segments (variables normalisées)"),
                 div(style="font-size:11px;color:#64748b;margin-bottom:6px;",
                     "Lecture : chaque axe = une variable. Plus la surface est grande,
               plus le cluster a une valeur élevée sur cette dimension.
               Les formes très différentes confirment que les 4 clusters
               sont réellement distincts."),
                 plotlyOutput(ns("plot_radar"), height="380px")
             )
      ),
      column(6,
             div(class="card-custom",
                 div(style="font-size:13px;font-weight:600;color:#f1f5f9;margin-bottom:4px;",
                     "Scatter : Panier moyen vs Distance agence par cluster"),
                 div(style="font-size:11px;color:#64748b;margin-bottom:6px;",
                     "Lecture : chaque point = un cluster. Position horizontale =
               distance moyenne à l'agence. Position verticale = panier moyen.
               La taille = nombre de clients. Le cluster 2 (violet) se distingue
               nettement par son panier élevé."),
                 plotlyOutput(ns("plot_scatter_clusters"), height="380px")
             )
      )
    ),
    
    br(),
    
    div(class="insight-box purple",
        div(class="insight-title purple","💡 Ce que ça signifie — Valeur de la Segmentation"),
        tags$strong(style="color:#f1f5f9;","Pourquoi cette segmentation est précieuse : "),
        "L'algorithme K-Means a découvert des groupes que l'analyse traditionnelle
       par variable unique ne pouvait pas révéler. Par exemple, le Cluster 2
       (Comparateurs Premium) n'aurait pas été identifiable en regardant seulement
       l'âge ou le panier — c'est la combinaison de 738 pages vues ET un panier
       de 24 070€ qui les rend uniques.",
        br(), br(),
        tags$strong(style="color:#f1f5f9;","Découverte clé : "),
        "Le Cluster 1 (46% des clients, 0% financement, 0% livraison domicile)
       révèle qu'une large majorité de clients Aramisauto sont des acheteurs
       traditionnels qui contournent totalement les services digitaux.
       C'est une opportunité : les convertir vers le digital pourrait
       réduire les coûts opérationnels des agences.",
        br(), br(),
        tags$strong(style="color:#f1f5f9;","Impact business : "),
        "Chaque cluster mérite une stratégie dédiée.
       Cluster 1 → fidélisation · Cluster 2 → relance personnalisée ·
       Cluster 3 → optimisation financement · Cluster 4 → parcours digital."
    ),
    
    div(class="divider"),
    
    # ── CONCLUSION GÉNÉRALE ────────────────────────────────
    div(style="font-size:10px;font-weight:700;text-transform:uppercase;
               letter-spacing:0.15em;color:#10b981;background:rgba(16,185,129,0.1);
               border:1px solid rgba(16,185,129,0.2);padding:4px 10px;
               border-radius:20px;display:inline-block;margin-bottom:8px;",
        "Synthèse Globale · Les 3 Hypothèses"),
    div(style="font-size:22px;font-weight:700;color:#f1f5f9;margin-bottom:16px;",
        "Que retenir de l'ensemble des analyses ?"),
    
    div(style="background:#1a2235;border:1px solid rgba(255,255,255,0.06);
               border-radius:16px;padding:28px;margin-bottom:20px;",
        div(style="font-size:13px;color:#94a3b8;line-height:2;",
            div(style="display:flex;gap:12px;align-items:start;margin-bottom:12px;",
                div(style="background:rgba(59,130,246,0.15);border-radius:8px;
                       padding:4px 10px;font-size:11px;color:#3b82f6;
                       font-weight:700;white-space:nowrap;margin-top:2px;","H1 ✓"),
                div("Le profil démographique est le prédicteur le plus fort.
                 L'âge détermine la catégorie de véhicule et le panier croît
                 systématiquement avec l'âge. Le genre introduit un écart de
                 +2 000€ à +4 000€. Tests ANOVA et Kruskal-Wallis : p < 2e-16.")
            ),
            div(style="display:flex;gap:12px;align-items:start;margin-bottom:12px;",
                div(style="background:rgba(99,102,241,0.15);border-radius:8px;
                       padding:4px 10px;font-size:11px;color:#6366f1;
                       font-weight:700;white-space:nowrap;margin-top:2px;","H2 ◎"),
                div("La navigation web prédit l'intention d'achat mais pas le panier.
                 68% de taux devis chez les hyper-navigateurs. Les clients LOA
                 dépensent 24% de plus. Corrélation Spearman ρ = 0.053, faible
                 mais significative.")
            ),
            div(style="display:flex;gap:12px;align-items:start;",
                div(style="background:rgba(6,182,212,0.15);border-radius:8px;
                       padding:4px 10px;font-size:11px;color:#06b6d4;
                       font-weight:700;white-space:nowrap;margin-top:2px;","H3 ✓"),
                div("La distance à l'agence influence fortement le mode de livraison
                 (×3.4 entre Q1 et Q4). La segmentation K-Means révèle 4 profils
                 clients distincts avec des stratégies marketing dédiées.
                 Test Wilcoxon : p < 2.2e-16.")
            )
        )
    ),
    
    div(style="background:linear-gradient(135deg,rgba(16,185,129,0.08),
               rgba(6,182,212,0.05));border:1px solid rgba(16,185,129,0.25);
               border-radius:20px;padding:32px;",
        div(style="display:flex;align-items:center;gap:16px;margin-bottom:16px;",
            div(style="width:48px;height:48px;background:rgba(16,185,129,0.15);
                   border-radius:12px;display:flex;align-items:center;
                   justify-content:center;font-size:24px;flex-shrink:0;","✓"),
            div(
              div(style="font-size:18px;font-weight:700;color:white;",
                  "Hypothèse H3 confirmée — Géographie & Segmentation validées"),
              div(style="font-size:13px;color:#10b981;margin-top:4px;",
                  "Wilcoxon p<2.2e-16 · Spearman ρ=0.075 · K-Means silhouette=0.207")
            )
        ),
        div(style="font-size:14px;color:#94a3b8;line-height:1.8;",
            tags$strong(style="color:#f1f5f9;","Conclusion : "),
            "La distance à l'agence est un prédicteur fiable du mode de livraison
           choisi. Plus un client est éloigné, plus il opte pour la livraison
           domicile (11% → 38% selon la distance). La segmentation K-Means
           révèle 4 profils clients complets qui transcendent les analyses
           univariées. Le segment le plus précieux pour Aramisauto est le
           Cluster 2 (",
            tags$strong(style="color:#10b981;","Comparateurs Premium"),
            " : panier de 24 070€ après 738 pages vues) — un lead chaud à
           convertir par une relance personnalisée et urgente."
        )
    ),
    
    br(), br()
  )
}

hypothese3Server <- function(id, DATA) {
  moduleServer(id, function(input, output, session) {
    
    df <- DATA$df %>% filter(A_ACHETE == TRUE)
    
    # Données K-Means (recalculées dans le serveur)
    df_km_data <- reactive({
      df_km <- df %>%
        filter(!is.na(NEAREST_AGENCY_DISTANCE),
               !is.na(PRIX_VENTE_TTC_COM),
               !is.na(AGE)) %>%
        select(AGE, PRIX_VENTE_TTC_COM, NEAREST_AGENCY_DISTANCE,
               NB_PAGES_VUES, A_REPRISE, A_FINANCE,
               LIVRAISON_DOMICILE) %>%
        mutate(across(everything(), as.numeric)) %>%
        na.omit()
      
      df_scaled <- scale(df_km)
      set.seed(42)
      km <- kmeans(df_scaled, centers=4, nstart=25)
      df_km$CLUSTER <- as.factor(km$cluster)
      df_km
    })
    
    # ── GRAPHIQUE 1 : Distance & Livraison ────────────────
    output$plot_distance_livraison <- renderPlotly({
      d <- df %>%
        filter(!is.na(NEAREST_AGENCY_DISTANCE)) %>%
        mutate(
          quartile_dist = ntile(NEAREST_AGENCY_DISTANCE, 4),
          label_dist = case_when(
            quartile_dist == 1 ~ "Q1 < 34km",
            quartile_dist == 2 ~ "Q2 34-71km",
            quartile_dist == 3 ~ "Q3 71-112km",
            quartile_dist == 4 ~ "Q4 > 112km"
          ),
          label_dist = factor(label_dist,
                              levels=c("Q1 < 34km","Q2 34-71km",
                                       "Q3 71-112km","Q4 > 112km"))
        ) %>%
        group_by(label_dist) %>%
        summarise(
          taux_domicile = mean(LIVRAISON_DOMICILE, na.rm=TRUE)*100,
          prix_moyen    = mean(PRIX_VENTE_TTC_COM, na.rm=TRUE),
          .groups="drop"
        )
      
      plot_ly(d) %>%
        add_trace(
          x=~label_dist, y=~taux_domicile,
          type="bar", name="Taux livraison domicile (%)",
          marker=list(color=c(COLORS$muted,COLORS$cyan,
                              COLORS$green,COLORS$blue),
                      line=list(color="rgba(0,0,0,0)")),
          text=~paste0(round(taux_domicile,1),"%"),
          textposition="outside",
          textfont=list(size=11,color="#94a3b8"),
          hovertemplate="<b>%{x}</b><br>Livraison domicile : %{y:.1f}%<extra></extra>",
          yaxis="y"
        ) %>%
        add_trace(
          x=~label_dist, y=~prix_moyen,
          type="scatter", mode="lines+markers",
          name="Panier moyen (€)",
          line=list(color=COLORS$amber,width=3),
          marker=list(color=COLORS$amber,size=10,
                      line=list(color="white",width=2)),
          hovertemplate="<b>%{x}</b><br>Panier moyen : %{y:,.0f}€<extra></extra>",
          yaxis="y2"
        ) %>%
        layout(
          yaxis=list(ticksuffix="%",range=c(0,50),
                     title=list(text="Taux livraison domicile (%)",
                                font=list(color="#94a3b8"))),
          yaxis2=list(overlaying="y",side="right",
                      tickformat=",.0f",ticksuffix="€",
                      range=c(20000,24000),
                      title=list(text="Panier moyen (€)",
                                 font=list(color=COLORS$amber))),
          legend=list(orientation="h",y=1.12,x=0.5,xanchor="center")
        ) %>% plotly_theme()
    })
    
    # ── GRAPHIQUE 2 : Boxplot distances ───────────────────
    output$plot_dist_boxplot <- renderPlotly({
      d <- df %>%
        filter(!is.na(NEAREST_AGENCY_DISTANCE),
               !is.na(LIVRAISON_DOMICILE)) %>%
        mutate(mode=ifelse(LIVRAISON_DOMICILE,
                           "Livraison domicile","Retrait agence"))
      
      plot_ly(d, x=~mode, y=~NEAREST_AGENCY_DISTANCE,
              type="box", color=~mode,
              colors=c("Livraison domicile"=COLORS$green,
                       "Retrait agence"=COLORS$blue),
              boxmean=TRUE,
              hovertemplate="<b>%{x}</b><br>Distance : %{y:,.0f}m<extra></extra>"
      ) %>%
        layout(
          yaxis=list(title=list(text="Distance à l'agence (m)",
                                font=list(color="#94a3b8"))),
          showlegend=FALSE
        ) %>% plotly_theme()
    })
    
    # ── GRAPHIQUE 3 : Top agences ──────────────────────────
    output$plot_agences <- renderPlotly({
      d <- df %>%
        filter(!is.na(NEAREST_AGENCY_LABEL)) %>%
        group_by(NEAREST_AGENCY_LABEL) %>%
        summarise(
          n          = n(),
          prix_moyen = mean(PRIX_VENTE_TTC_COM, na.rm=TRUE),
          taux_dom   = mean(LIVRAISON_DOMICILE, na.rm=TRUE)*100,
          .groups="drop"
        ) %>%
        arrange(desc(n)) %>%
        head(15)
      
      plot_ly(d) %>%
        add_trace(
          x=~reorder(NEAREST_AGENCY_LABEL,-n),
          y=~n,
          type="bar",
          name="Nb clients",
          marker=list(color=COLORS$blue,
                      line=list(color="rgba(0,0,0,0)")),
          hovertemplate="<b>%{x}</b><br>Clients : %{y}<extra></extra>",
          yaxis="y"
        ) %>%
        add_trace(
          x=~reorder(NEAREST_AGENCY_LABEL,-n),
          y=~prix_moyen,
          type="scatter", mode="markers",
          name="Panier moyen (€)",
          marker=list(color=COLORS$red,size=10,
                      symbol="diamond",
                      line=list(color="white",width=1.5)),
          hovertemplate="<b>%{x}</b><br>Panier : %{y:,.0f}€<extra></extra>",
          yaxis="y2"
        ) %>%
        layout(
          xaxis=list(tickangle=-35),
          yaxis=list(title=list(text="Nombre de clients",
                                font=list(color="#94a3b8"))),
          yaxis2=list(overlaying="y",side="right",
                      tickformat=",.0f",ticksuffix="€",
                      title=list(text="Panier moyen (€)",
                                 font=list(color=COLORS$red))),
          legend=list(orientation="h",y=1.12,x=0.5,xanchor="center")
        ) %>% plotly_theme()
    })
    
    # ── GRAPHIQUE 4 : Taux domicile par agence ────────────
    output$plot_taux_dom_agence <- renderPlotly({
      d <- df %>%
        filter(!is.na(NEAREST_AGENCY_LABEL)) %>%
        group_by(NEAREST_AGENCY_LABEL) %>%
        summarise(
          taux_dom = mean(LIVRAISON_DOMICILE, na.rm=TRUE)*100,
          n        = n(),
          .groups="drop"
        ) %>%
        arrange(desc(n)) %>%
        head(15) %>%
        arrange(desc(taux_dom))
      
      plot_ly(d,
              x=~taux_dom,
              y=~reorder(NEAREST_AGENCY_LABEL,taux_dom),
              type="bar", orientation="h",
              marker=list(
                color=~taux_dom,
                colorscale=list(c(0,COLORS$blue),c(1,COLORS$green)),
                showscale=FALSE,
                line=list(color="rgba(0,0,0,0)")
              ),
              text=~paste0(round(taux_dom,1),"%"),
              textposition="outside",
              textfont=list(color="#94a3b8",size=10),
              hovertemplate="<b>%{y}</b><br>Taux domicile : %{x:.1f}%<extra></extra>"
      ) %>%
        layout(
          xaxis=list(ticksuffix="%",range=c(0,40))
        ) %>% plotly_theme()
    })
    
    # ── GRAPHIQUE 5 : Radar clusters ──────────────────────
    output$plot_radar <- renderPlotly({
      dm <- df_km_data() %>%
        group_by(CLUSTER) %>%
        summarise(
          Age           = mean(AGE)/max(df$AGE,na.rm=TRUE),
          Panier        = mean(PRIX_VENTE_TTC_COM)/
            max(df$PRIX_VENTE_TTC_COM,na.rm=TRUE),
          Distance      = mean(NEAREST_AGENCY_DISTANCE)/
            max(df$NEAREST_AGENCY_DISTANCE,na.rm=TRUE),
          Navigation    = mean(NB_PAGES_VUES)/
            max(df$NB_PAGES_VUES,na.rm=TRUE),
          Reprise       = mean(as.numeric(A_REPRISE)),
          Financement   = mean(as.numeric(A_FINANCE)),
          Domicile      = mean(as.numeric(LIVRAISON_DOMICILE)),
          .groups="drop"
        )
      
      vars   <- c("Age","Panier","Distance","Navigation",
                  "Reprise","Financement","Domicile")
      noms   <- c("Âge","Panier","Distance","Navigation",
                  "Reprise","Financement","Domicile")
      cols   <- c(COLORS$blue,COLORS$purple,COLORS$cyan,COLORS$green)
      labels <- c("Autonomes Agence","Comparateurs Premium",
                  "Financés Agence","Digitaux Distants")
      
      p <- plot_ly(type="scatterpolar", fill="toself")
      for(i in 1:4){
        vals <- as.numeric(dm[dm$CLUSTER==i, vars])
        p <- p %>% add_trace(
          r    = c(vals, vals[1]),
          theta= c(noms, noms[1]),
          name = paste0("C",i," · ",labels[i]),
          line = list(color=cols[i],width=2),
          fillcolor=paste0(substr(cols[i],1,7),"33"),
          hovertemplate=paste0("<b>",labels[i],"</b><br>%{theta}: %{r:.2f}<extra></extra>")
        )
      }
      p %>%
        layout(
          polar=list(
            radialaxis=list(visible=TRUE,range=c(0,1),
                            tickfont=list(color="#64748b",size=9)),
            angularaxis=list(tickfont=list(color="#94a3b8",size=11))
          ),
          legend=list(orientation="h",y=-0.15,x=0.5,
                      xanchor="center",font=list(size=10))
        ) %>% plotly_theme()
    })
    
    # ── GRAPHIQUE 6 : Scatter clusters ────────────────────
    output$plot_scatter_clusters <- renderPlotly({
      dm <- df_km_data() %>%
        group_by(CLUSTER) %>%
        summarise(
          prix_moy  = mean(PRIX_VENTE_TTC_COM),
          dist_moy  = mean(NEAREST_AGENCY_DISTANCE),
          pages_moy = mean(NB_PAGES_VUES),
          n         = n(),
          .groups="drop"
        ) %>%
        mutate(
          label  = c("Autonomes\nAgence","Comparateurs\nPremium",
                     "Financés\nAgence","Digitaux\nDistants"),
          couleur= c(COLORS$blue,COLORS$purple,COLORS$cyan,COLORS$green)
        )
      
      plot_ly(dm,
              x=~dist_moy, y=~prix_moy, size=~n,
              text=~label,
              type="scatter", mode="markers+text",
              textposition="top center",
              textfont=list(color="#f1f5f9",size=11),
              marker=list(
                color=~couleur,
                opacity=0.85,
                sizemode="diameter",
                sizeref=1.5,
                line=list(color="white",width=2)
              ),
              hovertemplate=paste0(
                "<b>%{text}</b><br>",
                "Distance moy : %{x:,.0f}m<br>",
                "Panier moy : %{y:,.0f}€<br>",
                "Nb clients : %{marker.size}<extra></extra>")
      ) %>%
        layout(
          xaxis=list(title=list(text="Distance moyenne à l'agence (m)",
                                font=list(color="#94a3b8")),
                     tickformat=",.0f"),
          yaxis=list(title=list(text="Panier moyen (€)",
                                font=list(color="#94a3b8")),
                     tickformat=",.0f",ticksuffix="€"),
          showlegend=FALSE
        ) %>% plotly_theme()
    })
  })
}