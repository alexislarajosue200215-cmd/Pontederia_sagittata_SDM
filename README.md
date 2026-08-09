# SDM Pontederia sagittata

Modelado de nicho ecológico (maxnet vía ENMeval 2.0) para *Pontederia sagittata*
en México y Centroamérica contigua (excluyendo la población disyunta de Brasil).

## Decisiones metodológicas ya tomadas (no reabrir sin justificación nueva)

- **M (área accesible)**: México + istmo centroamericano (Guatemala, Honduras,
  Costa Rica, El Salvador, Panamá). Se EXCLUYE Brasil (n=23, geográficamente
  desconectado por miles de km sin registros intermedios — posible población
  disyunta, no se modela junto).
- **Ocurrencias GBIF**: México concentra 1067 registros; resto de Centroamérica
  suma 52. Riesgo principal: autocorrelación espacial / sobremuestreo en
  México, NO n mínimo (a diferencia de *Sagittaria macrophylla*, que estaba en
  el límite con n=30).
- **Taxonomía**: verificar sinónimos formales antes de descargar/filtrar:
  - `Pontederia cordata var. sagittata`
  - `Pontederia cordata f. sagittata`
- **Rango altitudinal reportado**: 0–1500 msnm (Kew POWO). Fuera del rango de
  la Cuenca del Alto Lerma (~2570 msnm) — este análisis NO tiene continuidad
  geográfica con el trabajo de Ciénegas del Alto Lerma / Bordo Las Maravillas.

## Flujo de trabajo

Scripts numerados en `scripts/`, correr en orden:

| Script | Propósito |
|---|---|
| `01_setup.R` | Instala/activa renv y carga librerías del proyecto |
| `02_descarga_gbif.R` | Verificación de taxón aceptado + descarga vía rgbif |
| `03_limpieza_taxonomica.R` | Colapsa sinónimos, confirma taxonKey aceptado |
| `04_limpieza_coordenadas.R` | CoordinateCleaner: ceros, centroides, duplicados |
| `05_filtro_geografico_M.R` | Aplica el M definido (excluye Brasil) |
| `06_thinning_espacial.R` | Adelgazamiento espacial (spThin) |

## Reproducibilidad

Este proyecto usa `renv`. Al clonar:

```r
renv::restore()
```

para instalar exactamente las versiones de paquetes usadas.
# SDM Pontederia sagittata

Modelado de nicho ecológico (maxnet vía ENMeval 2.0) para *Pontederia sagittata*
en México y Centroamérica contigua (excluyendo la población disyunta de Brasil).

## Decisiones metodológicas ya tomadas (no reabrir sin justificación nueva)

- **M (área accesible)**: México + istmo centroamericano (Guatemala, Honduras,
  Costa Rica, El Salvador, Panamá). Se EXCLUYE Brasil (n=23 sin filtro de
  fecha, n=1 dentro de 1970-2000) por desconexión geográfica de miles de km
  sin registros intermedios — posible población disyunta, no se modela junto.
- **Ocurrencias GBIF**: México concentra la abrumadora mayoría de registros
  (1067 sin filtro de fecha; 969 dentro de 1970-2000). Riesgo principal:
  autocorrelación espacial / sobremuestreo en México, NO n mínimo (a
  diferencia de *Sagittaria macrophylla*, que estaba en el límite con n=30).
- **Taxonomía**: se identificaron 2 keys de GBIF con el mismo nombre binomial
  pero autoría distinta (homónimo, no sinónimo del mismo taxón):
  - `2766001` → *Pontederia sagittata* C.Presl → ACCEPTED (la especie de
    interés: México/Centroamérica/Brasil, descrita 1827). **Key usado.**
  - `8038899` → *Pontederia sagittata* Roxb. → HETEROTYPIC_SYNONYM (especie
    distinta, no corresponde a este proyecto).
  - Sinónimos formales adicionales documentados (no confundir):
    `Pontederia cordata var. sagittata`, `Pontederia cordata f. sagittata`.
- **Filtro temporal 1970–2000**: se restringen las ocurrencias GBIF a este
  rango por congruencia con la ventana temporal de las normales climáticas de
  WorldClim (Fick & Hijmans 2017), que usan 1970–2000 como periodo base.
  Mismo criterio aplicado en el trabajo de *Sagittaria macrophylla*, mantenido
  aquí por consistencia metodológica entre ambos artículos. Nota: no es el
  único criterio válido en la literatura — existe evidencia a favor del
  *matching* temporal estricto para algunas especies (Ecology & Evolution,
  2025) y también trabajos que usan rangos de fecha más amplios sin filtrar
  por la ventana climática exacta; se documenta aquí como decisión consciente,
  no como omisión.
- **Rango altitudinal reportado**: 0–1500 msnm (Kew POWO). Fuera del rango de
  la Cuenca del Alto Lerma (~2570 msnm) — este análisis NO tiene continuidad
  geográfica con el trabajo de Ciénegas del Alto Lerma / Bordo Las Maravillas.

## Flujo de trabajo

Scripts numerados en `scripts/`, correr en orden:

| Script | Propósito |
|---|---|
| `01_setup.R` | Instala/activa renv y carga librerías del proyecto |
| `02_descarga_gbif.R` | Verificación de taxón aceptado + descarga vía rgbif |
| `03_limpieza_taxonomica.R` | Colapsa sinónimos, confirma taxonKey aceptado |
| `04_limpieza_coordenadas.R` | CoordinateCleaner: ceros, centroides, duplicados |
| `05_filtro_geografico_M.R` | Aplica el M definido (excluye Brasil) |
| `06_thinning_espacial.R` | Adelgazamiento espacial (spThin) |

## Reproducibilidad

Este proyecto usa `renv`. Al clonar:

```r
renv::restore()
```

para instalar exactamente las versiones de paquetes usadas.