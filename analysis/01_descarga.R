# ===============================================================
# FUNDAMENTOS DE CIENCIA DE DATOS - EVALUACION FINAL
# Script 1: cargar el archivo original y revisarlo
# ===============================================================
# Fuente: Osinergmin - Plataforma Nacional de Datos Abiertos (2026).
# Registro de precios de distribuidores minoristas de combustibles
# liquidos. Licencia ODC-By (se debe citar a OSINERGMIN).
# Copia usada: descargada el 19/12/2026.
# ===============================================================

# 1. UBICACION DEL ARCHIVO -----------------------------------------
archivo_raw <- "data/raw/CL-Registro-precios-DMIN_2026-12-19.csv"

# 2. CARGAR EL ARCHIVO ---------------------------------------------
# El archivo separa las columnas con punto y coma (;).
crudo <- read.csv(archivo_raw, sep = ";", stringsAsFactors = FALSE,
                  encoding = "UTF-8")

# 3. COMPROBAR LA CARGA --------------------------------------------
dim(crudo)      # Esperado: 1386 filas y 16 columnas
names(crudo)    # Nombres de las 16 columnas
