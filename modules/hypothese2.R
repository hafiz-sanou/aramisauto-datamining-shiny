# ============================================================
# modules/hypothese2.R
# H2 : Le comportement de navigation web influence-t-il
#      le type de financement et le montant du panier ?
# ============================================================

hypothese2UI <- function(id) {
  ns <- NS(id)
  tagList(
    
    # ── BANNIÈRE HYPOTHÈSE ─────────────────────────────────
    div(style = "background:linear-gradient(135deg,rgba(99,102,241,0.12),
                 rgba(139,92,246,0.08));border:1px solid rgba(99,102,241,0.25);
                 border-radius:24px;padding:36px 40px;margin-bottom:32px;
                 position:relative;overflow:hidden;",
        
        div(style = "position:absolute;top:-80px;right:-80px;width:400px;height:400px;
                   background:radial-gradient(circle,rgba(139,92,246,0.08) 0%,
                   transparent 70%);pointer-events:none;"),
        
        div(style = "font-size:11px;font-weight:700;text-transform:uppercase;
                   letter-spacing:0.2em;color:#8b5cf6;margin-bottom:12px;",
            "Hypothèse 2 · Comportement Digital"),
        
        div(style = "font-size:28px;font-weight:800;color:white;
                   letter-spacing:-0.5px;line-height:1.3;margin-bottom:16px;",
            "L'intensité de navigation web",
            br(),
            span(style = "background:linear-gradient(135deg,#6366f1,#8b5cf6);
                        -webkit-background-clip:text;-webkit-text-fill-color:transparent;
                        background-clip:text;",
                 "influence-t-elle le financement choisi et le panier ?")),
        
        div(style = "font-size:14px;color:#94a3b8;line-height:1.8;max-width:800px;
                   margin-bottom:16px;",
            tags$strong(style="color:#f1f5f9;", "Pourquoi cette hypothèse ? "),
            "Le comportement de navigation est un signal clé du parcours client digital.
           Un client qui consulte beaucoup de pages, compare des offres et demande
           un devis en ligne est plus engagé et potentiellement prêt à dépenser plus.
           Si l'intensité de navigation est liée au type de financement et au panier,
           Aramisauto peut ",
            tags$strong(style="color:#6366f1;",
                        "déclencher des actions commerciales ciblées en temps réel"),
            " selon le comportement de navigation du visiteur."),
        
        div(style = "font-size:14px;color:#94a3b8;line-height:1.8;max-width:800px;
                   margin-bottom:20px;",
            tags$strong(style="color:#f1f5f9;", "Données utilisées : "),
            "Table navigation web (361 252 logs) agrégée par client en 4 indicateurs :
           nombre de pages vues, nombre de sessions, consultation de fiches produit
           et demande de devis. Croisée avec la table financement (type LOA/Crédit)
           et la table commandes (prix TTC). Périmètre : ",
            tags$strong(style="color:#6366f1;", "5 661 clients acheteurs.")),
        
        div(style = "display:flex;gap:12px;flex-wrap:wrap;",
            div(style="background:rgba(99,102,241,0.12);border:1px solid
                     rgba(99,102,241,0.3);border-radius:12px;padding:10px 16px;",
                div(style="font-size:10px;color:#6366f1;font-weight:700;
                       text-transform:uppercase;letter-spacing:0.1em;",
                    "CORRÉLATION SPEARMAN"),
                div(style="font-size:13px;color:#f1f5f9;font-weight:600;margin-top:2px;",
                    "ρ = 0.053 · p < 7e-05")),
            div(style="background:rgba(99,102,241,0.12);border:1px solid
                     rgba(99,102,241,0.3);border-radius:12px;padding:10px 16px;",
                div(style="font-size:10px;color:#6366f1;font-weight:700;
                       text-transform:uppercase;letter-spacing:0.1em;",
                    "DEVIS → ACHAT"),
                div(style="font-size:13px;color:#f1f5f9;font-weight:600;margin-top:2px;",
                    "30% clients ont demandé un devis")),
            div(style="background:rgba(245,158,11,0.12);border:1px solid
                     rgba(245,158,11,0.3);border-radius:12px;padding:10px 16px;",
                div(style="font-size:10px;color:#f59e0b;font-weight:700;
                       text-transform:uppercase;letter-spacing:0.1em;",
                    "VERDICT"),
                div(style="font-size:13px;color:#f1f5f9;font-weight:600;margin-top:2px;",
                    "◎ Hypothèse PARTIELLEMENT CONFIRMÉE"))
        )
    ),
    
    # ── EXPLICATION DES TESTS ──────────────────────────────
    div(style="background:#1a2235;border:1px solid rgba(255,255,255,0.06);
               border-radius:16px;padding:24px 28px;margin-bottom:24px;",
        div(style="font-size:13px;font-weight:700;color:#f1f5f9;margin-bottom:16px;
                 display:flex;align-items:center;gap:8px;",
            span(style="font-size:16px;","🔬"),
            "Pourquoi ces tests statistiques ?"),
        fluidRow(
          column(6,
                 div(style="border-left:3px solid #6366f1;padding-left:16px;
                     margin-bottom:12px;",
                     div(style="font-size:12px;font-weight:700;color:#6366f1;
                       text-transform:uppercase;letter-spacing:0.08em;
                       margin-bottom:6px;",
                         "Corrélation de Spearman"),
                     div(style="font-size:12px;color:#94a3b8;line-height:1.7;",
                         "Mesure si deux variables évoluent dans le même sens, sans supposer
                 une relation linéaire. Utilisée ici pour tester si les clients qui
                 consultent plus de pages ont tendance à dépenser plus.
                 ρ = 0.053 est faible mais statistiquement significatif (p < 7e-05),
                 ce qui signifie que la relation existe mais est modérée.
                 Ce résultat nuance notre hypothèse : la navigation seule ne suffit
                 pas à prédire le panier, d'autres facteurs entrent en jeu.")
                 )
          ),
          column(6,
                 div(style="border-left:3px solid #8b5cf6;padding-left:16px;",
                     div(style="font-size:12px;font-weight:700;color:#8b5cf6;
                       text-transform:uppercase;letter-spacing:0.08em;
                       margin-bottom:6px;",
                         "Analyse par segments comportementaux"),
                     div(style="font-size:12px;color:#94a3b8;line-height:1.7;",
                         "Puisque tous les clients ont acheté (notre table ne contient que des
                 acheteurs), nous ne pouvons pas comparer acheteurs vs non-acheteurs.
                 L'analyse porte donc sur les différences de comportement ENTRE acheteurs :
                 ceux qui naviguent peu vs ceux qui naviguent beaucoup.
                 Cette approche révèle des profils d'engagement très distincts
                 qui influencent le type de financement choisi et le panier final.")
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
                        style="background:rgba(99,102,241,0.15);margin:0 auto 10px;","🌐"),
                    div(class="kpi-value","86"),
                    div(class="kpi-label","Pages vues moy. / client"),
                    div(class="kpi-delta",style="color:#6366f1;",
                        "Médiane : 6 pages · Max : 2 537")
      )),
      column(3, div(class="kpi-card",
                    div(class="kpi-icon",
                        style="background:rgba(139,92,246,0.15);margin:0 auto 10px;","📋"),
                    div(class="kpi-value","68%"),
                    div(class="kpi-label","Devis chez visiteurs intenses"),
                    div(class="kpi-delta",style="color:#10b981;","vs 0% sans visite web")
      )),
      column(3, div(class="kpi-card",
                    div(class="kpi-icon",
                        style="background:rgba(6,182,212,0.15);margin:0 auto 10px;","💰"),
                    div(class="kpi-value","24 690€"),
                    div(class="kpi-label","Panier moyen LOA"),
                    div(class="kpi-delta",style="color:#10b981;","+24% vs Crédit (19 969€)")
      )),
      column(3, div(class="kpi-card",
                    div(class="kpi-icon",
                        style="background:rgba(245,158,11,0.15);margin:0 auto 10px;","📊"),
                    div(class="kpi-value","30%"),
                    div(class="kpi-label","Clients ayant demandé un devis"),
                    div(class="kpi-delta",style="color:#f59e0b;","1 695 sur 5 661 clients")
      ))
    ),
    
    div(class="divider"),
    
    # ── SECTION 1 : PROFILS DE NAVIGATION ─────────────────
    div(style="font-size:10px;font-weight:700;text-transform:uppercase;
               letter-spacing:0.15em;color:#6366f1;background:rgba(99,102,241,0.1);
               border:1px solid rgba(99,102,241,0.2);padding:4px 10px;
               border-radius:20px;display:inline-block;margin-bottom:8px;",
        "Analyse 1 · Profils de Navigation"),
    div(style="font-size:22px;font-weight:700;color:#f1f5f9;margin-bottom:4px;",
        "4 profils d'engagement digital distincts"),
    div(style="font-size:13px;color:#64748b;margin-bottom:8px;line-height:1.7;",
        "Nous avons segmenté les clients en 4 profils selon leur intensité de
         navigation : ceux qui n'ont pas visité le site (achat en agence directement),
         ceux qui ont consulté peu de pages (1-9), ceux qui ont navigué modérément
         (10-49 pages) et les hyper-engagés (50+ pages). Cette segmentation permet
         de comprendre comment le comportement digital varie selon le type de client."),
    
    fluidRow(
      column(8,
             div(class="card-custom",
                 div(style="font-size:13px;font-weight:600;color:#f1f5f9;margin-bottom:4px;",
                     "Taux de demande de devis par profil de navigation"),
                 div(style="font-size:11px;color:#64748b;margin-bottom:6px;",
                     "Lecture : plus un client consulte de pages, plus il est susceptible
               de demander un devis en ligne. Le taux de devis est un indicateur
               clé d'intention d'achat avancée."),
                 plotlyOutput(ns("plot_profil_devis"), height="300px")
             )
      ),
      column(4,
             div(class="card-custom",style="height:100%;",
                 div(style="font-size:13px;font-weight:600;color:#f1f5f9;margin-bottom:4px;",
                     "Répartition des 4 profils"),
                 div(style="font-size:11px;color:#64748b;margin-bottom:6px;",
                     "La majorité des clients (48%) n'ont pas visité le site.
               Seulement 36% sont des visiteurs intenses."),
                 plotlyOutput(ns("plot_repartition_profils"), height="300px")
             )
      )
    ),
    
    br(),
    
    div(class="insight-box",
        div(class="insight-title blue","💡 Ce que ça signifie — Parcours Client Digital"),
        tags$strong(style="color:#f1f5f9;","Observation clé : "),
        "48% des clients ont acheté ",
        tags$strong(style="color:#3b82f6;","sans jamais visiter le site"),
        " (achat direct en agence ou via un autre canal). Parmi ceux qui naviguent,
       les visiteurs intenses (50+ pages) ont un taux de devis de ",
        tags$strong(style="color:#3b82f6;","68%"),
        " — ce sont des clients en phase de décision active.",
        br(), br(),
        tags$strong(style="color:#f1f5f9;","Impact business : "),
        "Un visiteur qui consulte 50+ pages et demande un devis est un lead chaud.
       Aramisauto devrait mettre en place une ",
        tags$strong(style="color:#f1f5f9;",
                    "relance automatique (email, rappel téléphonique)"),
        " dès qu'un visiteur dépasse 30 pages vues sans finaliser son achat."
    ),
    
    div(class="divider"),
    
    # ── SECTION 2 : NAVIGATION & FINANCEMENT ──────────────
    div(style="font-size:10px;font-weight:700;text-transform:uppercase;
               letter-spacing:0.15em;color:#8b5cf6;background:rgba(139,92,246,0.1);
               border:1px solid rgba(139,92,246,0.2);padding:4px 10px;
               border-radius:20px;display:inline-block;margin-bottom:8px;",
        "Analyse 2 · Navigation & Financement"),
    div(style="font-size:22px;font-weight:700;color:#f1f5f9;margin-bottom:4px;",
        "LOA vs Crédit : des profils digitaux différents ?"),
    div(style="font-size:13px;color:#64748b;margin-bottom:8px;line-height:1.7;",
        "La LOA (Location avec Option d'Achat) et le Crédit sont deux modes de
         financement très différents. La LOA implique des mensualités plus faibles
         pour des véhicules souvent plus chers. Le Crédit permet d'acquérir
         définitivement le véhicule. Voyons si le comportement web permet de
         prédire lequel sera choisi."),
    
    fluidRow(
      column(6,
             div(class="card-custom",
                 div(style="font-size:13px;font-weight:600;color:#f1f5f9;margin-bottom:4px;",
                     "Comportement web selon le type de financement"),
                 div(style="font-size:11px;color:#64748b;margin-bottom:6px;",
                     "Lecture : comparer les barres LOA vs Crédit sur chaque indicateur.
               Une différence visible indique que le type de financement est
               associé à un comportement digital différent."),
                 plotlyOutput(ns("plot_fi_comportement"), height="320px")
             )
      ),
      column(6,
             div(class="card-custom",
                 div(style="font-size:13px;font-weight:600;color:#f1f5f9;margin-bottom:4px;",
                     "Panier moyen et taux de devis : LOA vs Crédit"),
                 div(style="font-size:11px;color:#64748b;margin-bottom:6px;",
                     "Lecture : les deux indicateurs les plus importants pour comparer
               la valeur client selon le mode de financement choisi."),
                 plotlyOutput(ns("plot_fi_panier"), height="320px")
             )
      )
    ),
    
    br(),
    
    div(class="insight-box purple",
        div(class="insight-title purple","💡 Ce que ça signifie — Valeur Client LOA vs Crédit"),
        tags$strong(style="color:#f1f5f9;","Observation clé : "),
        "Les clients LOA dépensent en moyenne ",
        tags$strong(style="color:#8b5cf6;","24 690€ vs 19 969€ pour les clients Crédit"),
        ", soit +24% de panier. Leur comportement web est similaire (90 vs 85 pages vues),
       mais ils demandent légèrement plus de devis (36% vs 35%).",
        br(), br(),
        tags$strong(style="color:#f1f5f9;","Nuance importante : "),
        "La différence de panier entre LOA et Crédit s'explique davantage par ",
        tags$strong(style="color:#8b5cf6;",
                    "le type de véhicule visé (SUV premium vs citadine)"),
        " que par le comportement de navigation. Le choix de financement reflète
       le budget et les préférences produit, pas nécessairement l'engagement digital.",
        br(), br(),
        tags$strong(style="color:#f1f5f9;","Impact business : "),
        "Identifier les visiteurs qui consultent des véhicules > 20 000€ et leur
       proposer automatiquement une simulation LOA sur la page produit pourrait
       augmenter le taux de conversion sur les véhicules premium."
    ),
    
    div(class="divider"),
    
    # ── SECTION 3 : CORRÉLATION PAGES & PANIER ────────────
    div(style="font-size:10px;font-weight:700;text-transform:uppercase;
               letter-spacing:0.15em;color:#06b6d4;background:rgba(6,182,212,0.1);
               border:1px solid rgba(6,182,212,0.2);padding:4px 10px;
               border-radius:20px;display:inline-block;margin-bottom:8px;",
        "Analyse 3 · Corrélation Navigation & Panier"),
    div(style="font-size:22px;font-weight:700;color:#f1f5f9;margin-bottom:4px;",
        "Naviguer plus = dépenser plus ?"),
    div(style="font-size:13px;color:#64748b;margin-bottom:8px;line-height:1.7;",
        "La corrélation de Spearman mesure si le nombre de pages vues et le
         montant du panier évoluent dans le même sens. Une corrélation positive
         signifie que les clients qui consultent plus de pages ont tendance à
         dépenser plus. Mais une corrélation faible signifie que la relation
         existe sans être déterminante."),
    
    fluidRow(
      column(6,
             div(class="card-custom",
                 div(style="font-size:13px;font-weight:600;color:#f1f5f9;margin-bottom:4px;",
                     "Panier moyen par profil de navigation"),
                 div(style="font-size:11px;color:#64748b;margin-bottom:6px;",
                     "Lecture : chaque barre montre le panier moyen des clients
               selon leur intensité de navigation. Une progression de gauche
               à droite confirme la corrélation positive."),
                 plotlyOutput(ns("plot_pages_panier"), height="300px")
             )
      ),
      column(6,
             div(class="card-custom",
                 div(style="font-size:13px;font-weight:600;color:#f1f5f9;margin-bottom:4px;",
                     "Distribution des pages vues (échelle log)"),
                 div(style="font-size:11px;color:#64748b;margin-bottom:6px;",
                     "Lecture : la distribution est très asymétrique — la plupart des
               clients voient peu de pages (médiane = 6) mais quelques-uns
               en consultent des centaines. L'échelle logarithmique permet
               de visualiser cette forte disparité."),
                 plotlyOutput(ns("plot_dist_pages"), height="300px")
             )
      )
    ),
    
    br(),
    
    div(class="insight-box amber",
        div(class="insight-title amber","💡 Ce que ça signifie — Corrélation Faible mais Réelle"),
        tags$strong(style="color:#f1f5f9;","Lecture du résultat statistique : "),
        "La corrélation de Spearman ρ = 0.053 est faible mais statistiquement
       significative (p = 7.2e-05). Cela signifie que ",
        tags$strong(style="color:#f59e0b;",
                    "la relation entre pages vues et panier existe réellement"),
        " mais qu'elle est modérée. En clair : naviguer beaucoup est un signal
       d'intérêt, mais pas une garantie de dépenser plus.",
        br(), br(),
        tags$strong(style="color:#f1f5f9;","Pourquoi cette corrélation est faible ? "),
        "La médiane de pages vues est 6, mais la moyenne est 86 — quelques clients
       consultent des centaines de pages (max 2 537) et tirent la moyenne vers le haut.
       Ces 'hyper-navigateurs' ne sont pas nécessairement les plus gros dépenseurs,
       ils comparent simplement beaucoup avant de décider.",
        br(), br(),
        tags$strong(style="color:#f1f5f9;","Impact business : "),
        "Le nombre de pages vues est un meilleur indicateur ",
        tags$strong(style="color:#f59e0b;","d'intention d'achat"),
        " que de valeur du panier. Il faut donc l'utiliser pour identifier les leads
       chauds (relance commerciale) plutôt que pour prédire le montant de la vente."
    ),
    
    div(class="divider"),
    
    # ── SECTION 4 : DEVIS & ENGAGEMENT ────────────────────
    div(style="font-size:10px;font-weight:700;text-transform:uppercase;
               letter-spacing:0.15em;color:#10b981;background:rgba(16,185,129,0.1);
               border:1px solid rgba(16,185,129,0.2);padding:4px 10px;
               border-radius:20px;display:inline-block;margin-bottom:8px;",
        "Analyse 4 · Engagement & Devis"),
    div(style="font-size:22px;font-weight:700;color:#f1f5f9;margin-bottom:4px;",
        "La demande de devis : signal fort d'engagement"),
    div(style="font-size:13px;color:#64748b;margin-bottom:8px;line-height:1.7;",
        "Demander un devis est un acte actif qui révèle une intention d'achat
         avancée. Parmi les 5 661 clients acheteurs, 1 695 (30%) ont demandé
         un devis en ligne. Comparons leur comportement à ceux qui n'ont
         pas demandé de devis."),
    
    fluidRow(
      column(12,
             div(class="card-custom",
                 div(style="font-size:13px;font-weight:600;color:#f1f5f9;margin-bottom:4px;",
                     "Comparaison devis vs sans devis : navigation, financement et panier"),
                 div(style="font-size:11px;color:#64748b;margin-bottom:6px;",
                     "Lecture : chaque groupe de barres compare les clients ayant demandé
               un devis (vert) vs ceux qui n'en ont pas demandé (bleu).
               Les différences révèlent l'impact du devis sur le comportement final."),
                 plotlyOutput(ns("plot_devis_comparaison"), height="320px")
             )
      )
    ),
    
    br(),
    
    div(class="insight-box green",
        div(class="insight-title green","💡 Ce que ça signifie — Le Devis comme Prédicteur"),
        tags$strong(style="color:#f1f5f9;","Observation : "),
        "Les clients ayant demandé un devis consultent en moyenne ",
        tags$strong(style="color:#10b981;","beaucoup plus de pages"),
        " que ceux qui n'en ont pas demandé. Ils ont aussi un taux de financement
       légèrement supérieur, ce qui suggère qu'ils comparent les options avant
       de s'engager financièrement.",
        br(), br(),
        tags$strong(style="color:#f1f5f9;","Impact business : "),
        "La demande de devis est le signal le plus fort d'une intention d'achat
       avancée. Aramisauto devrait ",
        tags$strong(style="color:#10b981;",
                    "prioriser ces leads dans le suivi commercial"),
        " et réduire le délai de réponse au devis pour maximiser la conversion.
       Un devis non suivi dans les 24h est une opportunité de vente perdue."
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
        "H2 révèle que le comportement digital est un prédicteur partiel mais utile.
         Il faut combiner navigation ET demande de devis pour identifier les leads
         les plus proches de l'achat."),
    
    fluidRow(
      column(4,
             div(style="background:linear-gradient(135deg,rgba(99,102,241,0.1),
                   rgba(99,102,241,0.05));border:1px solid rgba(99,102,241,0.25);
                   border-radius:16px;padding:24px;min-height:220px;",
                 div(style="font-size:20px;margin-bottom:10px;","🔔"),
                 div(style="font-size:14px;font-weight:700;color:#6366f1;margin-bottom:8px;",
                     "1. Scoring de Leads en Temps Réel"),
                 div(style="font-size:12px;color:#94a3b8;line-height:1.7;",
                     "Attribuer un score d'engagement à chaque visiteur selon ses pages
               vues, sessions et devis. Au-delà de 30 pages vues → déclencher
               une relance automatique par email ou chat.")
             )
      ),
      column(4,
             div(style="background:linear-gradient(135deg,rgba(139,92,246,0.1),
                   rgba(139,92,246,0.05));border:1px solid rgba(139,92,246,0.25);
                   border-radius:16px;padding:24px;min-height:220px;",
                 div(style="font-size:20px;margin-bottom:10px;","💳"),
                 div(style="font-size:14px;font-weight:700;color:#8b5cf6;margin-bottom:8px;",
                     "2. Proposition LOA Intelligente"),
                 div(style="font-size:12px;color:#94a3b8;line-height:1.7;",
                     "Afficher automatiquement une simulation LOA aux visiteurs qui
               consultent des véhicules > 20 000€. Les clients LOA dépensent
               24% de plus que les clients Crédit.")
             )
      ),
      column(4,
             div(style="background:linear-gradient(135deg,rgba(16,185,129,0.1),
                   rgba(16,185,129,0.05));border:1px solid rgba(16,185,129,0.25);
                   border-radius:16px;padding:24px;min-height:220px;",
                 div(style="font-size:20px;margin-bottom:10px;","⚡"),
                 div(style="font-size:14px;font-weight:700;color:#10b981;margin-bottom:8px;",
                     "3. Suivi Prioritaire des Devis"),
                 div(style="font-size:12px;color:#94a3b8;line-height:1.7;",
                     "Les 1 695 clients ayant demandé un devis sont les leads les plus
               qualifiés. Garantir un rappel sous 2h pour ces clients pourrait
               augmenter significativement le taux de conversion.")
             )
      )
    ),
    
    br(),
    
    # Verdict final
    div(style="background:linear-gradient(135deg,rgba(245,158,11,0.08),
               rgba(99,102,241,0.05));border:1px solid rgba(245,158,11,0.25);
               border-radius:20px;padding:32px;",
        div(style="display:flex;align-items:center;gap:16px;margin-bottom:16px;",
            div(style="width:48px;height:48px;background:rgba(245,158,11,0.15);
                   border-radius:12px;display:flex;align-items:center;
                   justify-content:center;font-size:24px;flex-shrink:0;","◎"),
            div(
              div(style="font-size:18px;font-weight:700;color:white;",
                  "Hypothèse H2 partiellement confirmée"),
              div(style="font-size:13px;color:#f59e0b;margin-top:4px;",
                  "Corrélation Spearman ρ=0.053 · p<7e-05 · 5 661 clients analysés")
            )
        ),
        div(style="font-size:14px;color:#94a3b8;line-height:1.8;",
            tags$strong(style="color:#f1f5f9;","Conclusion nuancée : "),
            "Le comportement de navigation influence partiellement le type de
           financement et le panier. La corrélation entre pages vues et panier
           est faible (ρ = 0.053) mais significative. ",
            tags$strong(style="color:#f59e0b;",
                        "Le vrai prédicteur de valeur reste le profil démographique (H1)"),
            " tandis que la navigation est surtout utile pour scorer l'intention
           d'achat en temps réel. Les clients LOA dépensent 24% de plus que les
           clients Crédit, mais cette différence est davantage liée au type de
           véhicule visé qu'à leur comportement digital. La recommandation
           opérationnelle clé : ",
            tags$strong(style="color:#f59e0b;",
                        "utiliser la navigation pour identifier les leads chauds"),
            " et le profil démographique pour prédire le panier."
        )
    ),
    
    br(), br()
  )
}

hypothese2Server <- function(id, DATA) {
  moduleServer(id, function(input, output, session) {
    
    df <- DATA$df
    
    # Profils de navigation
    df_profil <- df %>%
      mutate(profil_web = case_when(
        NB_PAGES_VUES == 0   ~ "Aucune visite",
        NB_PAGES_VUES < 10   ~ "Légère\n(1-9p)",
        NB_PAGES_VUES < 50   ~ "Modérée\n(10-49p)",
        TRUE                 ~ "Intense\n(50+p)"
      ),
      profil_web = factor(profil_web,
                          levels=c("Aucune visite","Légère\n(1-9p)",
                                   "Modérée\n(10-49p)","Intense\n(50+p)"))
      )
    
    # ── GRAPHIQUE 1 : Devis par profil ────────────────────
    output$plot_profil_devis <- renderPlotly({
      d <- df_profil %>%
        group_by(profil_web) %>%
        summarise(
          taux_devis   = mean(A_DEMANDE_DEVIS, na.rm=TRUE)*100,
          taux_finance = mean(A_FINANCE, na.rm=TRUE)*100,
          n            = n(),
          .groups="drop"
        )
      
      plot_ly(d) %>%
        add_trace(
          x=~profil_web, y=~taux_devis,
          name="Taux de devis (%)",
          type="bar",
          marker=list(color=COLORS$indigo,
                      line=list(color="rgba(0,0,0,0)")),
          text=~paste0(round(taux_devis,1),"%\n(n=",n,")"),
          textposition="outside",
          textfont=list(size=10,color="#94a3b8"),
          hovertemplate="<b>%{x}</b><br>Taux devis : %{y:.1f}%<extra></extra>"
        ) %>%
        add_trace(
          x=~profil_web, y=~taux_finance,
          name="Taux financement (%)",
          type="bar",
          marker=list(color=COLORS$cyan,
                      line=list(color="rgba(0,0,0,0)")),
          text=~paste0(round(taux_finance,1),"%"),
          textposition="outside",
          textfont=list(size=10,color="#94a3b8"),
          hovertemplate="<b>%{x}</b><br>Taux financement : %{y:.1f}%<extra></extra>"
        ) %>%
        layout(
          barmode="group",
          yaxis=list(ticksuffix="%",range=c(0,85)),
          legend=list(orientation="h",y=1.1,x=0.5,xanchor="center")
        ) %>% plotly_theme()
    })
    
    # ── GRAPHIQUE 2 : Répartition des profils ─────────────
    output$plot_repartition_profils <- renderPlotly({
      d <- df_profil %>%
        count(profil_web) %>%
        mutate(pct=n/sum(n)*100,
               label=gsub("\n"," ",as.character(profil_web)))
      
      plot_ly(d, labels=~label, values=~n, type="pie",
              hole=0.55,
              marker=list(
                colors=c(COLORS$muted,COLORS$cyan,
                         COLORS$indigo,COLORS$purple),
                line=list(color="#0a0f1e",width=2)
              ),
              textinfo="label+percent",
              textfont=list(color="white",size=11),
              hovertemplate="<b>%{label}</b><br>%{value} clients (%{percent})<extra></extra>"
      ) %>%
        layout(annotations=list(list(
          text="Profils",showarrow=FALSE,
          font=list(color="#94a3b8",size=12)
        ))) %>%
        plotly_theme()
    })
    
    # ── GRAPHIQUE 3 : Comportement web par financement ────
    output$plot_fi_comportement <- renderPlotly({
      d <- df %>%
        filter(A_FINANCE==TRUE, !is.na(FI_TYPE)) %>%
        group_by(FI_TYPE) %>%
        summarise(
          pages_moy    = mean(NB_PAGES_VUES, na.rm=TRUE),
          sessions_moy = mean(NB_SESSIONS, na.rm=TRUE),
          taux_devis   = mean(A_DEMANDE_DEVIS, na.rm=TRUE)*100,
          .groups="drop"
        )
      
      plot_ly(d) %>%
        add_trace(
          x=~FI_TYPE, y=~pages_moy,
          name="Pages vues moy.",
          type="bar",
          marker=list(color=COLORS$indigo),
          hovertemplate="<b>%{x}</b><br>Pages vues : %{y:.1f}<extra></extra>"
        ) %>%
        add_trace(
          x=~FI_TYPE, y=~sessions_moy,
          name="Sessions moy.",
          type="bar",
          marker=list(color=COLORS$cyan),
          hovertemplate="<b>%{x}</b><br>Sessions : %{y:.2f}<extra></extra>"
        ) %>%
        add_trace(
          x=~FI_TYPE, y=~taux_devis,
          name="Taux devis (%)",
          type="bar",
          marker=list(color=COLORS$purple),
          hovertemplate="<b>%{x}</b><br>Taux devis : %{y:.1f}%<extra></extra>"
        ) %>%
        layout(
          barmode="group",
          legend=list(orientation="h",y=1.1,x=0.5,xanchor="center")
        ) %>% plotly_theme()
    })
    
    # ── GRAPHIQUE 4 : Panier LOA vs Crédit ────────────────
    output$plot_fi_panier <- renderPlotly({
      d <- df %>%
        filter(A_FINANCE==TRUE, !is.na(FI_TYPE)) %>%
        group_by(FI_TYPE) %>%
        summarise(
          prix_moyen = mean(PRIX_VENTE_TTC_COM, na.rm=TRUE),
          taux_devis = mean(A_DEMANDE_DEVIS, na.rm=TRUE)*100,
          n          = n(),
          .groups="drop"
        )
      
      plot_ly(d) %>%
        add_trace(
          x=~FI_TYPE, y=~prix_moyen,
          name="Panier moyen (€)",
          type="bar",
          marker=list(color=c(COLORS$blue,COLORS$purple),
                      line=list(color="rgba(0,0,0,0)")),
          text=~paste0(format(round(prix_moyen),big.mark=" "),"€\n(n=",n,")"),
          textposition="outside",
          textfont=list(size=11,color="#94a3b8"),
          hovertemplate="<b>%{x}</b><br>Panier : %{y:,.0f}€<extra></extra>"
        ) %>%
        layout(
          yaxis=list(tickformat=",.0f",ticksuffix="€",
                     range=c(0,30000)),
          showlegend=FALSE
        ) %>% plotly_theme()
    })
    
    # ── GRAPHIQUE 5 : Pages vues & Panier ─────────────────
    output$plot_pages_panier <- renderPlotly({
      d <- df_profil %>%
        filter(A_ACHETE==TRUE) %>%
        group_by(profil_web) %>%
        summarise(
          prix_moyen = mean(PRIX_VENTE_TTC_COM, na.rm=TRUE),
          n          = n(),
          .groups="drop"
        )
      
      plot_ly(d,
              x=~profil_web, y=~prix_moyen,
              type="bar",
              marker=list(
                color=c(COLORS$muted,COLORS$cyan,
                        COLORS$indigo,COLORS$purple),
                line=list(color="rgba(0,0,0,0)")
              ),
              text=~paste0(format(round(prix_moyen),big.mark=" "),"€"),
              textposition="outside",
              textfont=list(size=11,color="#94a3b8"),
              hovertemplate="<b>%{x}</b><br>Panier moyen : %{y:,.0f}€<extra></extra>"
      ) %>%
        layout(
          yaxis=list(tickformat=",.0f",ticksuffix="€",
                     range=c(18000,25000)),
          showlegend=FALSE
        ) %>% plotly_theme()
    })
    
    # ── GRAPHIQUE 6 : Distribution pages vues ─────────────
    output$plot_dist_pages <- renderPlotly({
      d <- df %>%
        filter(A_ACHETE==TRUE, NB_PAGES_VUES > 0)
      
      plot_ly(x=~log10(d$NB_PAGES_VUES+1),
              type="histogram",
              nbinsx=40,
              marker=list(
                color="rgba(99,102,241,0.7)",
                line=list(color="rgba(99,102,241,1)",width=0.5)
              ),
              hovertemplate="log10(pages+1) : %{x:.2f}<br>Nb clients : %{y}<extra></extra>"
      ) %>%
        layout(
          xaxis=list(
            title=list(text="log10(Pages vues + 1)",
                       font=list(color="#94a3b8")),
            tickvals=c(0,1,2,3),
            ticktext=c("0","10","100","1000")
          ),
          shapes=list(list(
            type="line",
            x0=log10(6+1),x1=log10(6+1),
            y0=0,y1=1,yref="paper",
            line=list(color=COLORS$amber,width=2,dash="dot")
          )),
          annotations=list(list(
            x=log10(6+1),y=0.95,yref="paper",
            text="Médiane : 6 pages",
            showarrow=FALSE,
            font=list(color=COLORS$amber,size=11),
            xanchor="left",xshift=8
          ))
        ) %>% plotly_theme()
    })
    
    # ── GRAPHIQUE 7 : Devis vs Sans devis ─────────────────
    output$plot_devis_comparaison <- renderPlotly({
      d <- df %>%
        mutate(label_devis=ifelse(A_DEMANDE_DEVIS,
                                  "Avec devis","Sans devis")) %>%
        group_by(label_devis) %>%
        summarise(
          pages_moy    = mean(NB_PAGES_VUES, na.rm=TRUE),
          taux_finance = mean(A_FINANCE, na.rm=TRUE)*100,
          prix_moyen   = mean(PRIX_VENTE_TTC_COM, na.rm=TRUE),
          n            = n(),
          .groups="drop"
        )
      
      plot_ly(d) %>%
        add_trace(
          x=~label_devis, y=~pages_moy,
          name="Pages vues moy.",
          type="bar",
          marker=list(color=c(COLORS$indigo,COLORS$green),
                      line=list(color="rgba(0,0,0,0)")),
          text=~round(pages_moy,1),
          textposition="outside",
          textfont=list(size=11,color="#94a3b8"),
          hovertemplate="<b>%{x}</b><br>Pages vues : %{y:.1f}<extra></extra>"
        ) %>%
        add_trace(
          x=~label_devis, y=~taux_finance,
          name="Taux financement (%)",
          type="bar",
          marker=list(color=c(COLORS$cyan,COLORS$amber),
                      line=list(color="rgba(0,0,0,0)")),
          text=~paste0(round(taux_finance,1),"%"),
          textposition="outside",
          textfont=list(size=11,color="#94a3b8"),
          hovertemplate="<b>%{x}</b><br>Financement : %{y:.1f}%<extra></extra>"
        ) %>%
        layout(
          barmode="group",
          legend=list(orientation="h",y=1.1,x=0.5,xanchor="center")
        ) %>% plotly_theme()
    })
  })
}