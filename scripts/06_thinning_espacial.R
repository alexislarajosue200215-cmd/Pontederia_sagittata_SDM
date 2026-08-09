# ==============================================================================
# 06_thinning_espacial.R
# Con 1067 registros solo en México, el riesgo aquí es autocorrelación
# espacial / sobremuestreo cerca de sitios accesibles - lo opuesto al reto
# de n=30 que hubo con Sagittaria. Se adelgaza espacialmente antes de
# delimitar M/correr el modelo.
#
# thin.par se define en km: ajustar según resolución de las variables
# ambientales que se vayan a usar (ej. 1 km si WorldClim a 30 arc-seg,
# más si se usan variables de menor resolución).
# ==============================================================================

source("scripts/01_setup.R")

occ_M <- read_csv("data/processed/03_filtrado_M.csv")

occ_M <- occ_M %>%
  mutate(species = "Pontederia_sagittata") %>%
  filter(!is.na(decimalLongitude), !is.na(decimalLatitude))

n_antes <- nrow(occ_M)

thinned <- thin(
  loc.data = occ_M,
  lat.col = "decimalLatitude",
  long.col = "decimalLongitude",
  spec.col = "species",
  thin.par = 1,       # km - AJUSTAR según resolución de predictores
  reps = 100,
  locs.thinned.list.return = TRUE,
  write.files = FALSE,
  write.log.file = FALSE
)

# spThin genera múltiples repeticiones; se toma la que retiene más puntos
mejor_rep <- thinned[[which.max(sapply(thinned, nrow))]]

cat("Registros antes de thinning:", n_antes, "\n")
cat("Registros después de thinning:", nrow(mejor_rep), "\n")

write_csv(mejor_rep, "data/processed/04_thinned_final.csv")

# --- Checkpoint ---
# Este es el set final de ocurrencias listo para:
#   - Delimitación de M por ecorregiones (siguiente paso, no incluido aún)
#   - Extracción de variables ambientales
#   - ENMeval / maxnet
