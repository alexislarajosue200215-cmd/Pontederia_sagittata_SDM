# ==============================================================================
# 02_descarga_gbif.R
# Verifica el taxonKey ACEPTADO en el GBIF Backbone antes de descargar
# (mismo workflow validado con Sagittaria macrophylla: name_suggest() +
# name_usage(), NO occ_search(genus=...) que es poco confiable en rgbif 3.8.5)
# ==============================================================================

source("scripts/01_setup.R")

# --- 1. Verificar taxón aceptado ---
backbone_key <- "d7dddbf4-2cf0-4f39-9b2a-bb099caae36c"  # GBIF Backbone Taxonomy

sugerencias <- name_suggest(q = "Pontederia sagittata", rank = "species")
print(sugerencias)

# Confirmar status ACCEPTED y revisar si arrastra sinónimos conocidos:
#   - Pontederia cordata var. sagittata
#   - Pontederia cordata f. sagittata
usage <- name_usage(key = sugerencias$data$key[1], data = "all")
print(usage$data[, c("scientificName", "taxonomicStatus", "acceptedKey")])

# Guardar el key aceptado manualmente tras revisar el resultado:
taxon_key_aceptado <- NA  # <-- reemplazar con el key confirmado

# --- 2. Descarga de ocurrencias ---
# hasCoordinate = TRUE y hasGeospatialIssue = FALSE filtran de entrada
# buena parte del ruido que CoordinateCleaner tendría que limpiar después.

occ_raw <- occ_search(
  taxonKey = taxon_key_aceptado,
  hasCoordinate = TRUE,
  hasGeospatialIssue = FALSE,
  limit = 5000
)

occ_df <- occ_raw$data

# --- 3. Guardar crudo (antes de cualquier limpieza) ---
write_csv(occ_df, "data/raw/pontederia_sagittata_gbif_raw.csv")

cat("Registros descargados:", nrow(occ_df), "\n")
cat("Por país:\n")
print(table(occ_df$country))
