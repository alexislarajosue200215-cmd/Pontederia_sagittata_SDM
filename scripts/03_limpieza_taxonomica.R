# ==============================================================================
# 03_limpieza_taxonomica.R
# Confirma que todos los registros están bajo el taxonKey aceptado.
# GBIF normalmente ya colapsa los sinónimos (Pontederia cordata var./f.
# sagittata) al key aceptado en la descarga, pero se verifica explícitamente
# porque no siempre es el caso.
# ==============================================================================

source("scripts/01_setup.R")

occ_df <- read_csv("data/raw/pontederia_sagittata_gbif_raw.csv")

# Revisar qué nombres científicos aparecen realmente en los datos
cat("Nombres científicos presentes en la descarga:\n")
print(table(occ_df$scientificName))

# Si aparecen variantes de sinónimos sin colapsar al nombre aceptado,
# filtrar/unificar aquí manualmente antes de continuar:
# occ_df <- occ_df %>%
#   filter(taxonomicStatus == "ACCEPTED" | is.na(taxonomicStatus))

write_csv(occ_df, "data/processed/01_taxonomia_verificada.csv")

cat("Registros tras verificación taxonómica:", nrow(occ_df), "\n")
