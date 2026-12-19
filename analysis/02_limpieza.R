# ===============================================================
# FUNDAMENTOS DE CIENCIA DE DATOS - TRABAJO FINAL
# Script 2: limpieza y preparacion de los datos
# ===============================================================
# Filtro acordado: sin duplicados exactos + solo distribuidores
# minoristas + solo Diesel B5 S-50.
# ===============================================================

library(dplyr)

# 1. CARGAR LOS DATOS ----------------------------------------------
# read.csv2() lee archivos con punto y coma (;) y coma decimal.
# NUEVO (no visto en clase): encoding = "UTF-8" lee bien tildes y Ñ;
# strip.white = TRUE quita los espacios sobrantes de cada celda.
datos <- read.csv2("data/raw/CL-Registro-precios-DMIN_2026-12-19.csv",
                   stringsAsFactors = FALSE, encoding = "UTF-8",
                   strip.white = TRUE)
dim(datos)                 # Esperado: 1386 filas y 16 columnas
str(datos)                 # Los precios deben salir como num

# 2. REVISAR LA CALIDAD --------------------------------------------
colSums(is.na(datos))                      # Faltantes por columna
sum(duplicated(select(datos, -ID1)))       # Duplicados exactos (sin ID1)
table(datos$ACTIVIDAD)                     # 2 actividades
table(datos$PRODUCTO)                      # Nombres de producto
sum(datos$PROVINCIA_REPARTO == datos$DEPARTAMENTO_REPARTO)  # Copia exacta

# 3. QUITAR DUPLICADOS EXACTOS ---------------------------------------
# Se ignora ID1 porque es solo un numero de fila.
datos_sin_dup <- datos |>
  select(-ID1) |>
  distinct()
nrow(datos_sin_dup)        # Esperado: 1311

# 4. APLICAR EL FILTRO ACORDADO --------------------------------------
diesel <- datos_sin_dup |>
  filter(ACTIVIDAD == "DISTRIBUIDORES MINORISTAS DE COMBUSTIBLE LIQUIDOS" &
         PRODUCTO == "Diesel B5 S-50")
nrow(diesel)               # Esperado: 865

# 5. VERIFICAR LOS PRECIOS -------------------------------------------
summary(diesel$PRECIO_MIN_SOLES)
summary(diesel$PRECIO_MAX_SOLES)
sum(diesel$PRECIO_MIN_SOLES <= 0)                     # Esperado: 0
sum(diesel$PRECIO_MIN_SOLES > diesel$PRECIO_MAX_SOLES) # Esperado: 0

# 6. CONTROL ETICO: PERSONAS NATURALES -------------------------------
# Un RUC que empieza con 10 es de una persona natural.
# Como R leyo el RUC como numero, eso equivale a RUC < 20000000000.
sum(diesel$RUC < 20000000000)                          # Filas (esperado: 75)
length(unique(diesel$RUC[diesel$RUC < 20000000000]))   # RUC (esperado: 18)

# 7. ANONIMIZAR A LOS DISTRIBUIDORES ---------------------------------
# Cada registro de hidrocarburos recibe un codigo D1, D2, D3...
# paste0() es como paste() pero sin espacio entre las partes.
codigos <- data.frame(
  REGISTRO_DE_HIDROCARBUROS = sort(unique(diesel$REGISTRO_DE_HIDROCARBUROS))
)
codigos$id_distribuidor <- paste0("D", 1:nrow(codigos))
nrow(codigos)              # Esperado: 97 distribuidores

# 8. CREAR FECHAS Y QUEDARSE SOLO CON LO NECESARIO -------------------
# inner_join() une cada fila con su codigo (complemento de la semana 10).
# Se quitan RUC, razon social, direccion y registro de hidrocarburos.
precios_reparto <- diesel |>
  inner_join(codigos, by = "REGISTRO_DE_HIDROCARBUROS") |>
  mutate(fecha = as.Date(FECHA_DE_REGISTRO),
         mes = format(fecha, "%Y-%m")) |>
  select(id_distribuidor, DEPARTAMENTO_REPARTO, FECHA_DE_REGISTRO,
         fecha, mes, PRECIO_MIN_SOLES, PRECIO_MAX_SOLES)
nrow(precios_reparto)      # Esperado: 865
head(precios_reparto)

# Un mismo reporte aparece una vez por cada departamento que atiende.
# Para la evolucion mensual se cuenta cada reporte una sola vez.
precios_reporte <- precios_reparto |>
  select(-DEPARTAMENTO_REPARTO) |>
  distinct()
nrow(precios_reporte)      # Esperado: 783 (777 reportes; 6 con precios distintos por departamento)

# 9. GUARDAR LOS DATOS LIMPIOS ---------------------------------------
write.csv(precios_reparto, "data/clean/precios_reparto.csv", row.names = FALSE)
write.csv(precios_reporte, "data/clean/precios_reporte.csv", row.names = FALSE)

# 10. GUARDAR EL REGISTRO DE LA LIMPIEZA ------------------------------
# Cuantos registros quedan en cada paso. La pagina lee este archivo,
# asi las cifras de la limpieza tambien las calcula R.
registro_limpieza <- data.frame(
  paso = c("Archivo original",
           "Sin duplicados exactos",
           "Diesel B5 S-50 de distribuidores minoristas",
           "Precios declarados unicos"),
  registros = c(nrow(datos), nrow(datos_sin_dup), nrow(diesel), nrow(precios_reporte)))
registro_limpieza          # Esperado: 1386, 1311, 865, 783
write.csv(registro_limpieza, "outputs/registro_limpieza.csv", row.names = FALSE)
