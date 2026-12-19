# Instrucciones para el agente

Proyecto: precios de diésel B5 S-50 declarados por distribuidores minoristas en Perú, 2026 (Osinergmin). Trabajo final de Fundamentos de Ciencia de Datos (ISIL).

La persona que trabaja es principiante: explica cada paso en lenguaje sencillo, avanza una etapa por vez y espera su confirmación antes de pasar a la siguiente.

## Antes de empezar

Lee `especificacion.md`, `datos.md` y `memory.md`. Si algo no coincide con los archivos reales del proyecto, avisa antes de cambiar nada.

## Herramientas confirmadas

- R con RStudio.
- Paquetes: `dplyr`, `ggplot2` y `scales` (los vistos en clase). Para publicar: `rmarkdown` y `knitr`.
- Publicación: R Markdown compilado a `docs/index.html` y servido con GitHub Pages (rama `main`, carpeta `/docs`). Ojo: R Markdown y GitHub Pages **no se vieron en clase**.

## Estilo del curso (usarlo siempre)

Base: los scripts de clase de las sesiones 9, 10, 11 y 13, y el PA4 de Clara.

- Cargar datos: `read.csv()` / `read.csv2()` con `stringsAsFactors = FALSE`.
- Explorar: `head()`, `dim()`, `nrow()`, `names()`, `str()`, `summary()`, `colSums(is.na())`, `sum(duplicated())`, `table()`, `unique()`.
- dplyr: `select()`, `filter()`, `distinct()`, `mutate()`, `case_when()`, `arrange(desc())`, `group_by()` + `summarise(..., .groups = "drop")`, `n()`, `count()`; encadenar con `|>` o `%>%`.
- Estadística: `mean()`, `median()`, `sd()`, `min()`, `max()`, `quantile()`, `cor()`.
- Fechas: `as.Date()` y `format(fecha, "%Y-%m")`.
- ggplot2: `ggplot(aes())`, `geom_col()`, `geom_boxplot()`, `geom_line()`, `geom_point()`, `geom_histogram()`, `reorder()`, `coord_flip()`, `labs()`, `theme_minimal()`; `scales::comma()`.
- Guardar: `write.csv(..., row.names = FALSE)`.
- Comentarios en mayúsculas por secciones (`# 1. TITULO ----`), como en los scripts de clase.
- Ejecutar seleccionando el código y presionando Ctrl + Enter.

Si hace falta algo que no se vio en clase, úsalo solo si no hay alternativa con lo visto, márcalo en el código con el comentario `# NUEVO (no visto en clase): ...` y avísale a Clara antes.

## Estructura

```
data/raw/      CSV original descargado (en .gitignore, no se edita)
data/clean/    CSV limpios generados por el código
analysis/      01_descarga.R, 02_limpieza.R, index.Rmd
outputs/       tablas (CSV) y gráficos (PNG) generados
docs/          index.html generado desde analysis/index.Rmd
README.md      pregunta, fuente, cómo ejecutar y enlace a la página
```

## Reglas

- No inventes datos ni cifras. Toda cifra del informe y de la página sale de la ejecución del código.
- Antes de dar cualquier cifra o ejemplo, verifícalo con el filtro acordado (sin duplicados exactos + solo distribuidores minoristas + solo `Diesel B5 S-50`) y di qué filtro usaste. Si la cifra cambia según el filtro o la clave de conteo, avisa y anótalo en `memory.md`.
- Cuenta distribuidores por `REGISTRO_DE_HIDROCARBUROS` (no por RUC).
- Haz todos los cálculos en R. La página solo muestra resultados generados por el código.
- No modifiques `data/raw/`. No subas a GitHub datos con RUC, razón social o dirección.
- Cada gráfico lleva título, ejes con unidad (S/ por galón) y la fuente "Fuente: Osinergmin – Plataforma Nacional de Datos Abiertos, 2026".
- Registra las filas antes y después de cada paso de limpieza.
- Si quieres cambiar la pregunta, el producto, la ventana de fechas o las reglas de limpieza, propón el cambio y espera aprobación.
- Al terminar cada etapa, ejecuta sus comprobaciones de `especificacion.md` y actualiza `memory.md` (estado, resultados reales y registro de IA).
