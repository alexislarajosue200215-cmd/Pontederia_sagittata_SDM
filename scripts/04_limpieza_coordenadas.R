# ==============================================================================
# 04_limpieza_coordenadas.R
# Limpieza estándar de coordenadas: ceros, centroides de país/capital,
# duplicados exactos, puntos en el mar, coordenadas institucionales por
# defecto (ej. jardines botánicos, GBIF headquarters).
# ==============================================================================

source("scripts/01_setup.R")

occ_df <- read_csv("data/processed/01_taxonomia_verificada.csv")

occ_df <- occ_df %>%
  rename(decimalLongitude = decimalLongitude, decimalLatitude = decimalLatitude) %>%
  filter(!is.na(decimalLongitude), !is.na(decimalLatitude))

n_inicial <- nrow(occ_df)

flags <- clean_coordinates(
  x = occ_df,
  lon = "decimalLongitude",
  lat = "decimalLatitude",
  species = "species",
  tests = c(
    "capitals",   # centroides de capitales
    "centroids",  # centroides de país/provincia
    "equal",      # lat == lon (error común de columnas invertidas)
    "gbif",       # coordenadas por defecto de sede GBIF
    "institutions", # coordenadas de instituciones/jardines botánicos
    "seas",       # puntos en el mar
    "zeros",      # (0,0) y coordenadas redondeadas sospechosas
    "duplicates"  # duplicados exactos
  )
)

occ_limpio <- occ_df[flags$.summary, ]

cat("Registros antes de limpieza:", n_inicial, "\n")
cat("Registros después de limpieza:", nrow(occ_limpio), "\n")
cat("Registros eliminados:", n_inicial - nrow(occ_limpio), "\n")

write_csv(occ_limpio, "data/processed/02_coordenadas_limpias.csv")
