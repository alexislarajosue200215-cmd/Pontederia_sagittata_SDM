# ==============================================================================
# 01_setup.R
# Inicializa renv y declara las librerías del proyecto.
# Correr UNA VEZ al clonar el proyecto por primera vez; después basta con
# abrir el .Rproj (renv se activa solo) y correr renv::restore() si hace falta.
# ==============================================================================

# --- Primera vez en este proyecto (descomenta la línea que aplique) ---

# Si es la PRIMERA vez que se crea el proyecto en esta máquina:
# renv::init()

# Si el proyecto YA tiene renv.lock (ej. lo acabas de clonar de GitHub):
# renv::restore()

# --- Librerías del proyecto ---
paquetes <- c(
  "tidyverse",
  "rgbif",
  "CoordinateCleaner",
  "spThin",
  "sf",
  "terra",
  "maxnet",
  "ENMeval",
  "usdm",
  "corrplot",
  "ntbox"
)

instalar_faltantes <- setdiff(paquetes, rownames(installed.packages()))
if (length(instalar_faltantes) > 0) {
  install.packages(instalar_faltantes)
}

invisible(lapply(paquetes, library, character.only = TRUE))

# --- Snapshot: guarda las versiones exactas en renv.lock ---
# Correr después de instalar/actualizar cualquier paquete:
# renv::snapshot()

cat("Setup listo. Librerías cargadas:\n")
print(paquetes)
