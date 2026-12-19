# Memoria del proyecto

## Estado actual

- Etapa: **Limpieza terminada** (scripts 1 y 2 corridos en la computadora de Clara). Sigue el análisis.
- Datos descargados: `data/raw/CL-Registro-precios-DMIN_2026-12-19.csv`, con diccionario y metadatos.
- Todavía no existen el repositorio ni el código en R.
- Entrega: 19/12/2026, 23:59 (confirmada en ISIL+).

## Decisiones confirmadas

| Fecha | Decisión | Motivo |
| --- | --- | --- |
| 19/12/2026 | Cambiar BigMart Sales (Kaggle) por el dataset de Osinergmin | BigMart es de 2013; Osinergmin es peruano y de 2026. BigMart queda como plan B |
| 19/12/2026 | Solo `Diesel B5 S-50` | Es el combustible de las flotas y el producto con más datos; el gasohol tiene muy pocos registros |
| 19/12/2026 | Solo distribuidores minoristas (no grifos) | 1368 de 1386 filas son distribuidores; los grifos no tienen diésel B5 S-50 |
| 19/12/2026 | Análisis por departamento de reparto, no por distrito | `PROVINCIA_REPARTO` copia al departamento y `DISTRITO` es la oficina |
| 19/12/2026 | Comparar departamentos solo con septiembre a diciembre y el último precio de cada distribuidor | El precio subió fuerte desde marzo; los distribuidores reportan con frecuencias muy distintas |
| 19/12/2026 | No subir el CSV crudo; publicar datos anonimizados (`D1`, `D2`…) | Hay personas naturales con nombre, RUC y dirección |
| 19/12/2026 | R + tidyverse + ggplot2, R Markdown, GitHub Pages | Herramientas que Clara ya tiene instaladas |
| 19/12/2026 | **Filtro acordado** para toda cifra: sin duplicados exactos + solo distribuidores minoristas + solo `Diesel B5 S-50` | Pedido de Clara: verificar cada cifra con este filtro e indicar cuál se usó |
| 19/12/2026 | Contar distribuidores por `REGISTRO_DE_HIDROCARBUROS` | Hay un RUC con dos registros; contar por RUC da un distribuidor menos |
| 19/12/2026 | Escribir el código con las funciones y el estilo de las clases de R (sesiones 9, 10, 11 y 13; PA4) y avisar cuando algo no se vio | Pedido de Clara: es principiante. Se reemplazó readr/stringr/lubridate por `read.csv2()`, dplyr y `as.Date()` |
| 19/12/2026 | Página rediseñada a pedido de Clara: primero la respuesta y los hallazgos, al final la parte técnica (portada, 4 cifras clave, "En corto", 3 hallazgos, 3 recomendaciones, "Cómo se hizo", pie). Debe verse bien en laptop y celular | Que parezca el trabajo de un analista profesional, no una tarea |
| 19/12/2026 | **Paleta Playa** (elegida por Clara entre 3 opciones): azul noche #1A2656 para toda la estructura (portada, recomendaciones, tabla, pie, textos); teal #308196 = precio mínimo (también el boxplot); malva #9E6987 = precio máximo; menta #80D5CA y rosa #DCAAA8 solo como detalles. Cada color significa siempre lo mismo | Clara quiere un solo azul para no recargar. Aviso: teal y malva no pasan la prueba de daltonismo, por eso en el gráfico 2 el mínimo es círculo y el máximo es cuadrado, y el gráfico 1 tiene etiquetas directas |
| 19/12/2026 | `index.Rmd` en la carpeta principal; GitHub Pages desde la raíz (`main` / root); la carpeta `docs/` ya no se usa | Más simple: el `index.html` se crea al lado del `.Rmd` |
| 19/12/2026 | Departamentos escritos con tilde y en minúsculas (Apurímac, Áncash, Callao…) con `case_when()` en `03_analisis.R` | Pedido de Clara: que se vean bien escritos en títulos, textos y gráficos |
| 19/12/2026 | Lima resaltada en el gráfico 3 (su caja se dibuja con un teal más fuerte) | Pedido de Clara |
| 19/12/2026 | Ninguna cifra escrita a mano en la página: `02_limpieza.R` guarda `outputs/registro_limpieza.csv` (1386, 1311, 865, 783), y las fechas y los distribuidores con varios precios a la misma hora también se calculan | Pedido de Clara: la página solo muestra resultados generados por el código |
| 19/12/2026 | Mediana cuando un distribuidor declaró varios precios a la misma hora (Puno: D90, D95) | Para que cada distribuidor cuente una vez en las preguntas 2 y 3 |
| 19/12/2026 | Paquetes: `dplyr`, `ggplot2`, `scales` (+ `rmarkdown` y `knitr` para publicar) | Son los usados en clase; ya no se instala `tidyverse` completo |

## Cifras que cambian según el filtro o la clave

| Cifra | Archivo completo | Filtro acordado | Nota |
| --- | --- | --- | --- |
| Filas | 1386 (1311 sin duplicados exactos) | 865 | Para la evolución mensual: 777 si se deja un registro por distribuidor y fecha-hora (Python, quedándose con el primero); **783** con `select(-DEPARTAMENTO_REPARTO)` + `distinct()` en R. Las 6 filas extra son de 2 distribuidores de Puno (D90, D95) que declararon 2 o 3 precios a la misma hora para el **mismo** departamento. Se usa 783 (aceptado por Clara) |
| Distribuidores | 102 registros / 101 RUC | 97 registros / 96 RUC | — |
| Distribuidores de septiembre a diciembre | — | 56 por registro / 55 por RUC | En el chat se dijo 55 (contado por RUC); el valor oficial es 56 |
| Distribuidores en Lima, de septiembre a diciembre | — | 18 por registro / 17 por RUC | En el chat se dijo 17 (contado por RUC) |
| Distribuidor con más filas | 120 filas = 12% de las filas de todos los diésel | 120 de 865 = 13.9% | Mismo distribuidor; cambia el total sobre el que se calcula |
| Personas naturales (RUC 10…) | 19 RUC, 104 filas | 18 RUC, 75 filas | — |
| Filas con mínimo = máximo | 71 | 26 | — |
| Mediana de Ayacucho | S/ 14.70 si se incluye `Diesel B5 S-50 UV` | S/ 20.70 (2 filas, marzo a mayo) | Ver registro de IA |
| Mediana de Pasco | — | S/ 13.70 mínimo / 14.30 máximo (4 filas, enero a abril) | Ejemplo válido de comparación distorsionada por la fecha |
| Distribuidores de Puno (setiembre a diciembre, último precio) | — | 8 si se cuentan filas; **5** si se cuenta cada distribuidor una vez | En `03_analisis.R` se usa la mediana de los precios declarados a la misma hora: 59 combinaciones distribuidor–departamento. Pendiente de aprobación de Clara |

## Comprobaciones ejecutadas

| Etapa | Comprobación | Resultado | Estado |
| --- | --- | --- | --- |
| Obtención | Archivo descargado | 1386 filas, 16 columnas, 02/01/2026 a 17/12/2026 | Revisado por Clara |
| Obtención | Licencia | Open Data Commons Attribution License | Revisado por Clara (metadatos) |
| Exploración | Chequeo rápido de calidad (hecho en Python por la IA, no en R) | Ver "Problemas de calidad" en `datos.md` y la tabla de cifras de arriba | Referencia |
| Limpieza | Clara corrió `01_descarga.R` y `02_limpieza.R` en su computadora | 1386 × 16; 1311; 865; 783 | ✅ Coincide |
| Exploración | La IA repitió los conteos clave en R, con las funciones de clase | 1386 → 1311 (sin duplicados exactos) → 865 (filtro acordado); 97 distribuidores; 783 combinaciones únicas de reporte y precio (777 reportes; ver tabla de cifras); Ayacucho 20.7 / 20.7 (2 filas); Pasco 13.7 / 14.3 (4 filas) | Coinciden con Python y con la computadora de Clara |
| Obtención | `01_descarga.R` probado por la IA con la copia del 19/12/2026 | 1386 filas y 16 columnas | Falta que Clara lo corra |
| Publicación | Repositorio público https://github.com/cmmr0202-art/proyecto-combustibles (rama `main`) | Sin CSV original, `.RData` ni `.Rhistory`; datos limpios sin RUC ni razón social | ✅ Revisado por la IA (19/12, 18:45) |
| Publicación | Página https://cmmr0202-art.github.io/proyecto-combustibles/ | Carga bien y muestra las 4 cifras clave; el `index.html` es el compilado por Clara | ✅ Revisado por la IA (19/12, 18:45) |

## Funciones no vistas en clase que se usan

| Función o herramienta | Dónde | Por qué |
| --- | --- | --- |
| Proyecto de RStudio (menú, no código) | Configuración | Para que R encuentre `data/...` sin rutas largas |
| `encoding = "UTF-8"` en `read.csv()` | `01_descarga.R`, `02_limpieza.R` | Para leer bien tildes y Ñ |
| `download.file()` (comentada) | `01_descarga.R` | Solo si hay que bajar el archivo de nuevo |
| `strip.white = TRUE` en `read.csv2()` | `02_limpieza.R` | Quita los espacios de relleno al leer |
| `paste0()` (variante de `paste()`) | `02_limpieza.R` | Crear los códigos D1, D2… |
| `ggsave()` | `03_analisis.R` | Guardar los gráficos como PNG en `outputs/` |
| `geom_segment()` | `03_analisis.R`, gráfico 2 | Línea entre precio mínimo y máximo |
| `%in%` | `03_analisis.R`, pregunta 3 | Quedarse con los departamentos de la lista |
| `expand_limits()`, `outlier.shape = NA` | `03_analisis.R` | Detalles de presentación de los gráficos |
| `theme()`, `element_text()`, `element_blank()`, `margin()` | `03_analisis.R` | Estilo común de los 3 gráficos |
| HTML y CSS, `function()`, `substr()` | `index.Rmd` | Diseño de la página, formato en soles y nombre del mes |
| R Markdown y GitHub Pages | Publicación | Lo pide el trabajo final |

## Preguntas abiertas

- Ninguna por ahora.

## Registro de IA

| Qué se pidió | Qué propuso la IA | Qué se aceptó o cambió | Cómo se comprobó |
| --- | --- | --- | --- |
| Aplicar la skill inicia-tu-proyecto-datos a la idea inicial (BigMart) | Pregunta, 3 preguntas de análisis y riesgos del dataset | Clara cambió de dataset porque los datos son de 2013 | Revisión de la fecha de los datos |
| Revisar el CSV de Osinergmin en busca de problemas adicionales | Lista de 13 problemas y replanteamiento (distribuidores, departamento de reparto, ventana de fechas) | Aceptado | Conteos en Python; se reproducirán en R |
| Ejemplo de departamento "barato por estar mal comparado" | La IA dio Ayacucho con mediana S/ 14.70 | **Corregido por Clara:** con solo `Diesel B5 S-50`, Ayacucho da S/ 20.70; el 14.70 venía de mezclar `Diesel B5 S-50 UV`. Pasco (S/ 13.70, reportes de enero a abril) sí sirve como ejemplo | Clara recalculó filtrando el producto; la IA lo verificó de nuevo. **Pendiente:** recalcular en R (línea en `index.Rmd`) |
| Reverificar todas las cifras con el filtro acordado (pedido de Clara) | La IA recalculó todas las cifras de los `.md` | Se corrigieron: 55 → 56 distribuidores de septiembre a diciembre (contando por registro); 12% → 13.9%; y el rango "S/ 11.70 – 30.00" dado en el chat, que **no existe** (la IA juntó dos filas: los rangos reales son 12.90 – 30.00 y 11.70 – 28.00) | Recalculado con el filtro acordado y buscando la fila exacta en el CSV |
| Escribir `02_limpieza.R` | La IA dejó el comentario `# Esperado: 777` en `nrow(precios_reporte)` | Al correrlo, Clara obtuvo 783 (lo correcto con `distinct()`); se corrigió el comentario a 783 | Resultado en la Console de Clara = prueba de la IA en R |
| Explicar las 783 filas | La IA dijo que 6 reportes tenían precios distintos "según el departamento" | **Era incorrecto:** al preparar `03_analisis.R` la IA vio que Puno salía con 8 distribuidores en vez de 5. Las 6 filas extra son de D90 y D95, que declararon varios precios a la misma hora para el **mismo** departamento. Se corrigió la explicación en `02_limpieza.R`, `datos.md` y `memory.md` | Revisando en R qué distribuidor y departamento tenían más de un precio en la misma fecha-hora |

## Plan del 19/12/2026 (entrega 23:59)

| Hora | Bloque |
| --- | --- |
| 08:40 – 09:40 | Correr `01_descarga.R` y `02_limpieza.R` en la computadora de Clara |
| 09:40 – 13:00 | Clara en su trabajo. La IA prepara y prueba `03_analisis.R` y `index.Rmd` (borradores para revisar) |
| 13:00 – 14:30 | Análisis y 3 gráficos: correr y revisar |
| 14:30 – 16:00 | Página con R Markdown y subida a GitHub Pages (lo nuevo: dejar margen) |
| 16:00 – 19:30 | Informe PDF de 5 a 6 páginas |
| 19:30 – 21:00 | Video de 2 a 3 minutos |
| 21:00 – 23:59 | Revisión final y entrega |

## Próximo paso

Scripts 1 y 2 corridos con éxito por Clara (19/12, 08:53). Clara corrió `03_analisis.R` (16:50, OK). Página rediseñada y aprobada (17:06). Repositorio y página publicados (18:43). Falta: corregir el enlace del pie de página (`USUARIO` → `cmmr0202-art`), volver a compilar y subir `index.Rmd` e `index.html`; después, informe y video. GitHub al final, subiendo la carpeta desde la web, sin instalar Git.
