# ============================================================
# ui.R — Interface utilisateur
# ============================================================

ui <- navbarPage(
  title = div(
    style = "display:flex;align-items:center;gap:12px;padding:4px 0;",
    div(
      style = "width:34px;height:34px;background:linear-gradient(135deg,#3b82f6,#6366f1);
               border-radius:10px;display:flex;align-items:center;justify-content:center;
               font-weight:800;font-size:15px;color:white;flex-shrink:0;
               box-shadow:0 0 12px rgba(59,130,246,0.4);",
      "A"
    ),
    div(
      div(style = "font-size:16px;font-weight:700;
                   background:linear-gradient(135deg,#3b82f6,#06b6d4);
                   -webkit-background-clip:text;-webkit-text-fill-color:transparent;
                   background-clip:text;letter-spacing:-0.3px;line-height:1.2;",
          "AramisAuto Analytics"),
      div(style = "font-size:10px;color:#475569;letter-spacing:0.05em;line-height:1;",
          "Data Mining · M1 MAS · Rennes 2")
    )
  ),
  id = "main_nav",
  header = tags$head(
    tags$link(rel = "stylesheet", href = "style.css"),
    tags$link(
      rel = "stylesheet",
      href = "https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap"
    ),
    tags$style(HTML("
      /* NAVBAR OVERRIDE */
      .navbar {
        background: linear-gradient(135deg, #0a0f1e 0%, #111827 100%) !important;
        border-bottom: 1px solid rgba(59,130,246,0.2) !important;
        box-shadow: 0 4px 24px rgba(0,0,0,0.4) !important;
        min-height: 64px !important;
      }
      .navbar-header { height: 64px; display:flex; align-items:center; }
      .navbar-brand { padding: 8px 20px !important; height: 64px !important;
                      display:flex !important; align-items:center !important; }

      /* NAV ITEMS */
      .navbar-nav > li > a {
        color: #94a3b8 !important;
        font-family: 'Inter', sans-serif !important;
        font-size: 13px !important;
        font-weight: 500 !important;
        padding: 0 18px !important;
        height: 64px !important;
        line-height: 64px !important;
        border-bottom: 2px solid transparent !important;
        transition: all 0.25s ease !important;
        letter-spacing: 0.01em !important;
      }
      .navbar-nav > li > a:hover {
        color: #f1f5f9 !important;
        background: rgba(59,130,246,0.08) !important;
        border-bottom-color: rgba(59,130,246,0.5) !important;
      }
      .navbar-nav > li.active > a,
      .navbar-nav > li.active > a:hover,
      .navbar-nav > li.active > a:focus {
        color: #3b82f6 !important;
        background: rgba(59,130,246,0.1) !important;
        border-bottom-color: #3b82f6 !important;
        font-weight: 600 !important;
      }

      /* BADGE VERSION */
      .navbar-nav { margin-top: 0 !important; }
      .navbar-collapse { padding: 0 !important; }

      /* INDICATEUR LIVE */
      .navbar-nav > li:first-child > a::before {
        content: '';
        display: inline-block;
        width: 6px; height: 6px;
        background: #10b981;
        border-radius: 50%;
        margin-right: 6px;
        vertical-align: middle;
        box-shadow: 0 0 6px rgba(16,185,129,0.6);
        animation: pulse-green 2s infinite;
      }

      @keyframes pulse-green {
        0%, 100% { opacity: 1; }
        50% { opacity: 0.4; }
      }

      /* BADGE COUNT en haut à droite du nav */
      .navbar-right-info {
        display: flex;
        align-items: center;
        gap: 16px;
        padding: 0 20px;
        height: 64px;
      }

      .nav-badge {
        background: rgba(59,130,246,0.12);
        border: 1px solid rgba(59,130,246,0.25);
        border-radius: 20px;
        padding: 4px 12px;
        font-size: 11px;
        font-weight: 600;
        color: #3b82f6;
        letter-spacing: 0.05em;
      }

      /* PAGE WRAPPER */
      .tab-content { padding-top: 0 !important; }
      .tab-pane { padding: 0 !important; }
    "))
  ),
  windowTitle = "AramisAuto Analytics",
  
  # ── ONGLET 1 : ACCUEIL ──
  tabPanel(
    title = tagList(
      span("🏠", style = "margin-right:6px;"),
      span("Accueil", style = "font-family:'Inter',sans-serif;")
    ),
    value = "accueil",
    div(class = "page-wrapper", accueilUI("accueil"))
  ),
  
  # ── ONGLET 2 : HYPOTHÈSE 1 ──
  tabPanel(
    title = tagList(
      span("📊", style = "margin-right:6px;"),
      span("H1 · Profil & Véhicule", style = "font-family:'Inter',sans-serif;")
    ),
    value = "h1",
    div(class = "page-wrapper", hypothese1UI("h1"))
  ),
  
  # ── ONGLET 3 : HYPOTHÈSE 2 ──
  tabPanel(
    title = tagList(
      span("🌐", style = "margin-right:6px;"),
      span("H2 · Navigation & Achat", style = "font-family:'Inter',sans-serif;")
    ),
    value = "h2",
    div(class = "page-wrapper", hypothese2UI("h2"))
  ),
  
  # ── ONGLET 4 : HYPOTHÈSE 3 ──
  tabPanel(
    title = tagList(
      span("📍", style = "margin-right:6px;"),
      span("H3 · Géographie & Panier", style = "font-family:'Inter',sans-serif;")
    ),
    value = "h3",
    div(class = "page-wrapper", hypothese3UI("h3"))
  ),
  
  tags$script(HTML("
  $(document).ready(function() {
    // Ajouter les badges à droite dans la navbar
    $('.navbar-nav').after(
      '<div class=\"navbar-right-info\" style=\"display:flex;align-items:center;gap:12px;margin-left:auto;padding:0 20px;\">' +
        '<div class=\"nav-badge\">5 661 clients</div>' +
        '<div class=\"nav-badge\">4 217 commandes</div>' +
        '<div style=\"width:8px;height:8px;background:#10b981;border-radius:50%;box-shadow:0 0 8px rgba(16,185,129,0.6);\"></div>' +
      '</div>'
    );
  });
"))
)
