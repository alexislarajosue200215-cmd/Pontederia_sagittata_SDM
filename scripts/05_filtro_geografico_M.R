# ==============================================================================
# 05_filtro_geografico_M.R
# Aplica el M (área accesible) ya definido: México + istmo centroamericano
# contiguo. Excluye Brasil (n=23) por desconexión geográfica y falta de masa
# crítica de datos - ver README para la justificación completa.
# ==============================================================================

source("scripts/01_setup.R")

occ_df <- read_csv("data/processed/02_coordenadas_limpias.csv")

paises_M <- c(
  "Mexico", "Guatemala", "Honduras", "Costa Rica", "El Salvador", "Panama"
  # Brasil EXCLUIDO deliberadamente - ver README
)

cat("Países presentes antes del filtro:\n")
print(table(occ_df$country))

occ_M <- occ_df %>% filter(country %in% paises_M)

cat("\nRegistros dentro de M (México + Centroamérica contigua):", nrow(occ_M), "\n")
cat("Registros excluidos (ej. Brasil):", nrow(occ_df) - nrow(occ_M), "\n")

write_csv(occ_M, "data/processed/03_filtrado_M.csv")

# --- Nota metodológica ---
# Si en algún momento se decide modelar la población de Brasil como caso
# aparte (disyunción biogeográfica), usar un M independiente delimitado por
# ecorregiones de esa región - NO agregar esos puntos a este M.
