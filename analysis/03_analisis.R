# ===============================================================
# FUNDAMENTOS DE CIENCIA DE DATOS - TRABAJO FINAL
# Script 3: estadistica descriptiva, 3 preguntas y 3 graficos
# ===============================================================
# Datos: salida de 02_limpieza.R (filtro acordado: sin duplicados
# exactos + solo distribuidores minoristas + solo Diesel B5 S-50).
# Fuente: Osinergmin - Plataforma Nacional de Datos Abiertos, 2026.
# ===============================================================

library(dplyr)
library(ggplot2)

fuente <- "Fuente: Osinergmin - Plataforma Nacional de Datos Abiertos, 2026."

# Colores (paleta del proyecto)
color_min <- "#308196"   # teal: precio minimo
color_max <- "#9E6987"   # malva: precio maximo
color_texto <- "#1A2656" # azul noche: textos

# ESTILO COMUN DE LOS 3 GRAFICOS ------------------------------------
# NUEVO (no visto en clase): theme() con element_text()/element_blank()
# cambia el tamanio de letra, pone el titulo en negrita, quita
# cuadriculas de mas y deja la fuente en gris abajo.
tema_proyecto <- theme_minimal(base_size = 14) +
  theme(plot.title = element_text(face = "bold", color = color_texto, size = 16),
        plot.subtitle = element_text(color = "#4a5270", size = 12),
        plot.caption = element_text(color = "grey50", size = 10, hjust = 0),
        plot.title.position = "plot",
        plot.caption.position = "plot",
        panel.grid.minor = element_blank(),
        axis.title = element_text(color = "#4a5270", size = 12),
        axis.text = element_text(color = "#2e3552"),
        plot.margin = margin(10, 20, 10, 10))

# 0. CARGAR LOS DATOS LIMPIOS ----------------------------------------
precios_reparto <- read.csv("data/clean/precios_reparto.csv", stringsAsFactors = FALSE)
precios_reporte <- read.csv("data/clean/precios_reporte.csv", stringsAsFactors = FALSE)
precios_reparto$fecha <- as.Date(precios_reparto$fecha)
precios_reporte$fecha <- as.Date(precios_reporte$fecha)

# Nombres de los departamentos bien escritos (con tilde y sin mayusculas)
# case_when() reemplaza cada nombre del archivo por su forma correcta.
precios_reparto <- precios_reparto |>
  mutate(DEPARTAMENTO_REPARTO = case_when(
    DEPARTAMENTO_REPARTO == "AMAZONAS" ~ "Amazonas",
    DEPARTAMENTO_REPARTO == "ANCASH" ~ "Áncash",
    DEPARTAMENTO_REPARTO == "APURIMAC" ~ "Apurímac",
    DEPARTAMENTO_REPARTO == "AREQUIPA" ~ "Arequipa",
    DEPARTAMENTO_REPARTO == "AYACUCHO" ~ "Ayacucho",
    DEPARTAMENTO_REPARTO == "CAJAMARCA" ~ "Cajamarca",
    DEPARTAMENTO_REPARTO == "CUSCO" ~ "Cusco",
    DEPARTAMENTO_REPARTO == "HUANCAVELICA" ~ "Huancavelica",
    DEPARTAMENTO_REPARTO == "HUANUCO" ~ "Huánuco",
    DEPARTAMENTO_REPARTO == "ICA" ~ "Ica",
    DEPARTAMENTO_REPARTO == "JUNIN" ~ "Junín",
    DEPARTAMENTO_REPARTO == "LA LIBERTAD" ~ "La Libertad",
    DEPARTAMENTO_REPARTO == "LAMBAYEQUE" ~ "Lambayeque",
    DEPARTAMENTO_REPARTO == "LIMA" ~ "Lima",
    DEPARTAMENTO_REPARTO == "MOQUEGUA" ~ "Moquegua",
    DEPARTAMENTO_REPARTO == "PASCO" ~ "Pasco",
    DEPARTAMENTO_REPARTO == "PIURA" ~ "Piura",
    DEPARTAMENTO_REPARTO == "PROV. CONST. DEL CALLAO" ~ "Callao",
    DEPARTAMENTO_REPARTO == "PUNO" ~ "Puno",
    DEPARTAMENTO_REPARTO == "TUMBES" ~ "Tumbes",
    TRUE ~ DEPARTAMENTO_REPARTO))   # Si aparece otro, se deja como esta
sort(unique(precios_reparto$DEPARTAMENTO_REPARTO))   # Revisar que todos salgan bien

# Registro de la limpieza (sale de 02_limpieza.R)
registro_limpieza <- read.csv("outputs/registro_limpieza.csv", stringsAsFactors = FALSE)
registro_limpieza
dim(precios_reparto)       # Esperado: 865 filas y 7 columnas
dim(precios_reporte)       # Esperado: 783 filas y 6 columnas

# 1. COMPROBACION DEL REGISTRO DE IA: AYACUCHO Y PASCO ----------------
# Filtro acordado, todo el anio. Esperado:
# Ayacucho: 2 filas, 20.7 y 20.7 | Pasco: 4 filas, 13.7 y 14.3
precios_reparto |>
  filter(DEPARTAMENTO_REPARTO == "Ayacucho" | DEPARTAMENTO_REPARTO == "Pasco") |>
  group_by(DEPARTAMENTO_REPARTO) |>
  summarise(filas = n(),
            mediana_min = median(PRECIO_MIN_SOLES),
            mediana_max = median(PRECIO_MAX_SOLES),
            desde = min(fecha),
            hasta = max(fecha),
            .groups = "drop")

# 2. ESTADISTICA DESCRIPTIVA -------------------------------------------
# Se usa precios_reporte: cada precio declarado cuenta una sola vez.
descriptiva <- precios_reporte |>
  summarise(registros = n(),
            media_min = mean(PRECIO_MIN_SOLES),
            mediana_min = median(PRECIO_MIN_SOLES),
            desviacion_min = sd(PRECIO_MIN_SOLES),
            minimo_min = min(PRECIO_MIN_SOLES),
            maximo_min = max(PRECIO_MIN_SOLES),
            media_max = mean(PRECIO_MAX_SOLES),
            mediana_max = median(PRECIO_MAX_SOLES),
            desviacion_max = sd(PRECIO_MAX_SOLES),
            minimo_max = min(PRECIO_MAX_SOLES),
            maximo_max = max(PRECIO_MAX_SOLES))
print(descriptiva)
quantile(precios_reporte$PRECIO_MIN_SOLES)
quantile(precios_reporte$PRECIO_MAX_SOLES)
write.csv(descriptiva, "outputs/tabla_descriptiva.csv", row.names = FALSE)

# 3. PREGUNTA 1: ¿COMO CAMBIO EL PRECIO EN 2026? -----------------------
por_mes <- precios_reporte |>
  group_by(mes) |>
  summarise(registros = n(),
            mediana_min = median(PRECIO_MIN_SOLES),
            mediana_max = median(PRECIO_MAX_SOLES),
            .groups = "drop")
# Nombre corto de cada mes para el eje X (hay 12 meses, de enero a diciembre)
nrow(por_mes)              # Esperado: 12
nombres_mes <- c("Ene", "Feb", "Mar", "Abr", "May", "Jun",
                 "Jul", "Ago", "Set", "Oct", "Nov", "Dic")
por_mes <- por_mes |>
  mutate(mes_corto = factor(nombres_mes, levels = nombres_mes))
print(por_mes)
write.csv(por_mes, "outputs/tabla_pregunta1_por_mes.csv", row.names = FALSE)

primer_mes <- filter(por_mes, mes == min(mes))   # Para poner los nombres de las lineas

grafico1 <- ggplot(por_mes, aes(x = mes_corto, group = 1)) +
  geom_line(aes(y = mediana_max), color = color_max, linewidth = 1) +
  geom_point(aes(y = mediana_max), color = color_max, size = 2.5) +
  geom_line(aes(y = mediana_min), color = color_min, linewidth = 1) +
  geom_point(aes(y = mediana_min), color = color_min, size = 2.5) +
  geom_text(data = primer_mes, aes(y = mediana_max, label = "Máximo"),
            vjust = -1.9, hjust = 0.1, size = 4.5, fontface = "bold", color = color_max) +
  geom_text(data = primer_mes, aes(y = mediana_min, label = "Mínimo"),
            vjust = 2.6, hjust = 0.1, size = 4.5, fontface = "bold", color = color_min) +
  # NUEVO (no visto en clase): expand_limits() hace que el eje Y empiece en 0.
  expand_limits(y = 0) +
  labs(title = "El diésel B5 S-50 subió con fuerza desde marzo de 2026",
       subtitle = "Mediana mensual del precio declarado por los distribuidores minoristas",
       x = "2026", y = "Soles por galón (S/)", caption = fuente) +
  tema_proyecto +
  theme(panel.grid.major.x = element_blank())
grafico1
# NUEVO (no visto en clase): ggsave() guarda el grafico como imagen.
ggsave("outputs/grafico1_evolucion_mensual.png", grafico1, width = 7.5, height = 5.4, dpi = 150, bg = "white")

# 4. PREGUNTA 2: ¿QUE DEPARTAMENTOS SON MAS CAROS HOY? -----------------
# Ventana: 01/09/2026 al 17/12/2026. Ultimo precio de cada distribuidor
# en cada departamento (el texto AAAA/MM/DD hh:mm:ss ordena bien).
# Distribuidores que declararon varios precios a la misma hora para el
# mismo departamento (en estos datos: D90 y D95, en Puno).
varios_precios <- precios_reparto |>
  group_by(id_distribuidor, DEPARTAMENTO_REPARTO, FECHA_DE_REGISTRO) |>
  filter(n() > 1) |>
  distinct(id_distribuidor, DEPARTAMENTO_REPARTO)
varios_precios             # Esperado: D90 y D95, en Puno

# En Puno, 2 distribuidores (D90 y D95) declararon varios precios a la
# misma hora para el mismo departamento. Para que cada distribuidor
# cuente UNA sola vez, se usa la mediana de esos precios.
ultimo_precio <- precios_reparto |>
  filter(fecha >= as.Date("2026-09-01")) |>
  group_by(id_distribuidor, DEPARTAMENTO_REPARTO) |>
  filter(FECHA_DE_REGISTRO == max(FECHA_DE_REGISTRO)) |>
  summarise(PRECIO_MIN_SOLES = median(PRECIO_MIN_SOLES),
            PRECIO_MAX_SOLES = median(PRECIO_MAX_SOLES),
            .groups = "drop")
nrow(ultimo_precio)        # Esperado: 59 (un precio por distribuidor y departamento)

por_departamento <- ultimo_precio |>
  group_by(DEPARTAMENTO_REPARTO) |>
  summarise(distribuidores = n(),
            mediana_min = median(PRECIO_MIN_SOLES),
            mediana_max = median(PRECIO_MAX_SOLES),
            .groups = "drop") |>
  arrange(desc(distribuidores))
print(por_departamento)        # Todos los departamentos de la ventana

# Solo departamentos con al menos 3 distribuidores
deptos_3 <- por_departamento |>
  filter(distribuidores >= 3) |>
  arrange(mediana_min)
print(deptos_3)
write.csv(deptos_3, "outputs/tabla_pregunta2_departamentos.csv", row.names = FALSE)

grafico2 <- ggplot(deptos_3, aes(x = reorder(DEPARTAMENTO_REPARTO, mediana_min))) +
  # NUEVO (no visto en clase): geom_segment() dibuja la linea entre
  # el precio minimo y el maximo de cada departamento.
  geom_segment(aes(xend = reorder(DEPARTAMENTO_REPARTO, mediana_min),
                   y = mediana_min, yend = mediana_max),
               color = "#d5d9e3", linewidth = 1.6) +
  geom_point(aes(y = mediana_min), color = color_min, shape = 16, size = 3.8) +   # circulo
  geom_point(aes(y = mediana_max), color = color_max, shape = 15, size = 3.6) +   # cuadrado
  geom_text(aes(y = mediana_max, label = paste0(distribuidores, " distrib.")),
            hjust = -0.3, size = 4, color = "grey40") +
  coord_flip() +
  expand_limits(y = c(15, 30)) +   # NUEVO: deja espacio para las etiquetas
  labs(title = "Precio del diésel por departamento",
       subtitle = "Setiembre a diciembre de 2026. Mediana del último precio de cada distribuidor.\nCírculo = mínimo, cuadrado = máximo. Solo departamentos con 3 o más distribuidores.",
       x = NULL, y = "Soles por galón (S/)", caption = fuente) +
  tema_proyecto +
  theme(panel.grid.major.y = element_blank())
grafico2
ggsave("outputs/grafico2_departamentos.png", grafico2, width = 7.5, height = 5.4, dpi = 150, bg = "white")

# 5. PREGUNTA 3: ¿CUANTO VARIA ENTRE DISTRIBUIDORES? -------------------
variacion <- ultimo_precio |>
  filter(DEPARTAMENTO_REPARTO %in% deptos_3$DEPARTAMENTO_REPARTO) |>
  mutate(depto_orden = reorder(DEPARTAMENTO_REPARTO, PRECIO_MIN_SOLES, median))
# NUEVO (no visto en clase): %in% conserva las filas cuyo departamento
# esta en la lista de departamentos con 3 o mas distribuidores.

resumen_variacion <- variacion |>
  group_by(DEPARTAMENTO_REPARTO) |>
  summarise(distribuidores = n(),
            minimo = min(PRECIO_MIN_SOLES),
            q1 = quantile(PRECIO_MIN_SOLES, 0.25),
            mediana = median(PRECIO_MIN_SOLES),
            q3 = quantile(PRECIO_MIN_SOLES, 0.75),
            maximo = max(PRECIO_MIN_SOLES),
            rango = max(PRECIO_MIN_SOLES) - min(PRECIO_MIN_SOLES),
            .groups = "drop") |>
  arrange(desc(rango))
print(resumen_variacion)
write.csv(resumen_variacion, "outputs/tabla_pregunta3_variacion.csv", row.names = FALSE)

grafico3 <- ggplot(variacion, aes(x = depto_orden, y = PRECIO_MIN_SOLES)) +
  # NUEVO (no visto en clase): outlier.shape = NA evita dibujar dos veces
  # los puntos atipicos, porque geom_jitter() ya muestra todos los puntos
  # (el boxplot con jitter aparece en la presentacion de la sesion 15).
  geom_boxplot(fill = "#e8f1f4", color = "#9cc3ce", outlier.shape = NA) +
  # Lima resaltada: se vuelve a dibujar solo su caja con color mas fuerte
  geom_boxplot(data = filter(variacion, DEPARTAMENTO_REPARTO == "Lima"),
               fill = "#a9d3dd", color = color_min, linewidth = 0.9, outlier.shape = NA) +
  geom_jitter(width = 0.15, height = 0, color = color_texto, size = 2.2, alpha = 0.6) +
  coord_flip() +
  labs(title = "Variación del precio mínimo entre distribuidores",
       subtitle = "Setiembre a diciembre de 2026. Cada punto es el último precio de un distribuidor.\nLima resaltada. Solo departamentos con 3 o más distribuidores.",
       x = NULL, y = "Precio mínimo (S/ por galón)", caption = fuente) +
  tema_proyecto +
  theme(panel.grid.major.y = element_blank())
grafico3
ggsave("outputs/grafico3_variacion.png", grafico3, width = 7.5, height = 5.4, dpi = 150, bg = "white")
