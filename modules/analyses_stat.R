# ============================================================
# Calculs H2 — Navigation web & Comportement d'achat
# ============================================================


# Résultats pour H1
df <- DATA$df %>% filter(A_ACHETE == TRUE)

# 1. Prix moyen par groupe d'âge et genre
df %>% group_by(AGE_GROUP, GENDER) %>%
  summarise(prix_moyen = mean(PRIX_VENTE_TTC_COM, na.rm=TRUE),
            n = n(), .groups="drop") %>% print()

# 2. Catégorie véhicule par groupe d'âge
df %>% group_by(AGE_GROUP, VEHICULE_CATEGORIE) %>%
  summarise(n = n(), .groups="drop") %>%
  arrange(AGE_GROUP, desc(n)) %>% print(n=30)

# 3. Énergie par groupe d'âge
df %>% group_by(AGE_GROUP, VEHICULE_ENERGIE) %>%
  summarise(n = n(), .groups="drop") %>%
  arrange(AGE_GROUP, desc(n)) %>% print(n=30)

# 4. Taux reprise et financement par groupe d'âge
df %>% group_by(AGE_GROUP) %>%
  summarise(
    taux_reprise  = mean(A_REPRISE, na.rm=TRUE)*100,
    taux_finance  = mean(A_FINANCE, na.rm=TRUE)*100,
    prix_moyen    = mean(PRIX_VENTE_TTC_COM, na.rm=TRUE),
    n             = n(),
    .groups="drop"
  ) %>% print()

# 5. Test ANOVA prix ~ AGE_GROUP
summary(aov(PRIX_VENTE_TTC_COM ~ AGE_GROUP, data=df))

# 6. Test Kruskal-Wallis (non paramétrique)
kruskal.test(PRIX_VENTE_TTC_COM ~ AGE_GROUP, data=df)


df_nav <- DATA$df

# 1. Taux de conversion selon l'activité web
df_nav %>%
  mutate(
    profil_web = case_when(
      NB_PAGES_VUES == 0                ~ "Aucune visite",
      NB_PAGES_VUES < 10                ~ "Visite légère (1-9p)",
      NB_PAGES_VUES < 50                ~ "Visite modérée (10-49p)",
      TRUE                              ~ "Visite intense (50+p)"
    )
  ) %>%
  group_by(profil_web) %>%
  summarise(
    n               = n(),
    taux_achat      = mean(A_ACHETE, na.rm=TRUE)*100,
    taux_devis      = mean(A_DEMANDE_DEVIS, na.rm=TRUE)*100,
    taux_finance    = mean(A_FINANCE, na.rm=TRUE)*100,
    pages_moy       = mean(NB_PAGES_VUES, na.rm=TRUE),
    .groups="drop"
  ) %>% print()

# 2. Pages vues moyennes selon achat ou non
df_nav %>%
  group_by(A_ACHETE) %>%
  summarise(
    pages_moy    = mean(NB_PAGES_VUES, na.rm=TRUE),
    sessions_moy = mean(NB_SESSIONS, na.rm=TRUE),
    taux_devis   = mean(A_DEMANDE_DEVIS, na.rm=TRUE)*100,
    n            = n(),
    .groups="drop"
  ) %>% print()

# 3. Type de financement selon comportement web
df_nav %>%
  filter(A_FINANCE == TRUE, !is.na(FI_TYPE)) %>%
  group_by(FI_TYPE) %>%
  summarise(
    pages_moy      = mean(NB_PAGES_VUES, na.rm=TRUE),
    sessions_moy   = mean(NB_SESSIONS, na.rm=TRUE),
    taux_devis     = mean(A_DEMANDE_DEVIS, na.rm=TRUE)*100,
    prix_moyen     = mean(PRIX_VENTE_TTC_COM, na.rm=TRUE),
    n              = n(),
    .groups="drop"
  ) %>% print()

# 4. Corrélation pages vues ~ prix achat
cor.test(df_nav$NB_PAGES_VUES, df_nav$PRIX_VENTE_TTC_COM,
         method="spearman", use="complete.obs")

# 5. Test Mann-Whitney corrigé
wilcox.test(NB_PAGES_VUES ~ A_ACHETE,
            data = df_nav %>% mutate(A_ACHETE = as.factor(A_ACHETE)))

# 6. Devis → conversion
df_nav %>%
  mutate(
    A_DEMANDE_DEVIS = as.factor(A_DEMANDE_DEVIS),
    A_ACHETE = as.factor(A_ACHETE)
  ) %>%
  group_by(A_DEMANDE_DEVIS, A_ACHETE) %>%
  summarise(n=n(), .groups="drop") %>%
  group_by(A_DEMANDE_DEVIS) %>%
  mutate(pct=n/sum(n)*100) %>% print()

# 7. Distribution pages vues acheteurs
df_nav %>%
  filter(A_ACHETE == TRUE) %>%
  summarise(
    min    = min(NB_PAGES_VUES),
    q25    = quantile(NB_PAGES_VUES, 0.25),
    median = median(NB_PAGES_VUES),
    mean   = mean(NB_PAGES_VUES),
    q75    = quantile(NB_PAGES_VUES, 0.75),
    max    = max(NB_PAGES_VUES)
  ) %>% print()



# ============================================================
# Calculs H3 — Géographie & Segmentation
# ============================================================

df_h3 <- DATA$df %>% filter(A_ACHETE == TRUE)

# 1. Distance agence → mode de livraison
df_h3 %>%
  filter(!is.na(NEAREST_AGENCY_DISTANCE),
         !is.na(LIVRAISON_DOMICILE)) %>%
  group_by(LIVRAISON_DOMICILE) %>%
  summarise(
    dist_moy    = mean(NEAREST_AGENCY_DISTANCE, na.rm=TRUE),
    dist_med    = median(NEAREST_AGENCY_DISTANCE, na.rm=TRUE),
    prix_moyen  = mean(PRIX_VENTE_TTC_COM, na.rm=TRUE),
    n           = n(),
    .groups="drop"
  ) %>% print()

# 2. Test Wilcoxon distance : livraison domicile vs agence
wilcox.test(NEAREST_AGENCY_DISTANCE ~ LIVRAISON_DOMICILE,
            data = df_h3 %>%
              filter(!is.na(NEAREST_AGENCY_DISTANCE),
                     !is.na(LIVRAISON_DOMICILE)) %>%
              mutate(LIVRAISON_DOMICILE = as.factor(LIVRAISON_DOMICILE)))

# 3. Panier moyen par quartile de distance
df_h3 %>%
  filter(!is.na(NEAREST_AGENCY_DISTANCE)) %>%
  mutate(
    quartile_dist = ntile(NEAREST_AGENCY_DISTANCE, 4),
    label_dist = case_when(
      quartile_dist == 1 ~ "Q1 · Très proche\n(< 34km)",
      quartile_dist == 2 ~ "Q2 · Proche\n(34-71km)",
      quartile_dist == 3 ~ "Q3 · Éloigné\n(71-112km)",
      quartile_dist == 4 ~ "Q4 · Très éloigné\n(> 112km)"
    )
  ) %>%
  group_by(label_dist) %>%
  summarise(
    prix_moyen        = mean(PRIX_VENTE_TTC_COM, na.rm=TRUE),
    taux_domicile     = mean(LIVRAISON_DOMICILE, na.rm=TRUE)*100,
    taux_reprise      = mean(A_REPRISE, na.rm=TRUE)*100,
    taux_finance      = mean(A_FINANCE, na.rm=TRUE)*100,
    dist_moy          = mean(NEAREST_AGENCY_DISTANCE, na.rm=TRUE),
    n                 = n(),
    .groups="drop"
  ) %>% print()

# 4. Top agences par volume et panier
df_h3 %>%
  filter(!is.na(NEAREST_AGENCY_LABEL)) %>%
  group_by(NEAREST_AGENCY_LABEL) %>%
  summarise(
    n           = n(),
    prix_moyen  = mean(PRIX_VENTE_TTC_COM, na.rm=TRUE),
    taux_dom    = mean(LIVRAISON_DOMICILE, na.rm=TRUE)*100,
    .groups="drop"
  ) %>%
  arrange(desc(n)) %>%
  head(15) %>% print()

# 5. Corrélation distance ~ panier
cor.test(df_h3$NEAREST_AGENCY_DISTANCE,
         df_h3$PRIX_VENTE_TTC_COM,
         method="spearman", use="complete.obs")

# 6. SEGMENTATION K-MEANS
library(cluster)

# Préparer les features pour le clustering
df_km <- df_h3 %>%
  filter(!is.na(NEAREST_AGENCY_DISTANCE),
         !is.na(PRIX_VENTE_TTC_COM),
         !is.na(AGE)) %>%
  select(AGE, PRIX_VENTE_TTC_COM, NEAREST_AGENCY_DISTANCE,
         NB_PAGES_VUES, A_REPRISE, A_FINANCE,
         LIVRAISON_DOMICILE) %>%
  mutate(across(everything(), as.numeric)) %>%
  na.omit()

# Normalisation
df_scaled <- scale(df_km)

# Score silhouette corrigé
set.seed(42)
sil_scores <- sapply(2:6, function(k) {
  km <- kmeans(df_scaled, centers=k, nstart=25)
  idx <- sample(nrow(df_scaled), min(1000, nrow(df_scaled)))
  ss <- silhouette(km$cluster[idx], dist(df_scaled[idx, ]))
  mean(ss[, 3])
})
print(data.frame(k=2:6, silhouette=round(sil_scores,4)))

# K-Means final k=4
set.seed(42)
km_final <- kmeans(df_scaled, centers=4, nstart=25)
df_km$CLUSTER <- km_final$cluster

# Profil clusters
df_km %>%
  group_by(CLUSTER) %>%
  summarise(
    age_moy   = mean(AGE),
    prix_moy  = mean(PRIX_VENTE_TTC_COM),
    dist_moy  = mean(NEAREST_AGENCY_DISTANCE),
    pages_moy = mean(NB_PAGES_VUES),
    taux_rep  = mean(A_REPRISE)*100,
    taux_fi   = mean(A_FINANCE)*100,
    taux_dom  = mean(LIVRAISON_DOMICILE)*100,
    n         = n(),
    .groups="drop"
  ) %>% print()
