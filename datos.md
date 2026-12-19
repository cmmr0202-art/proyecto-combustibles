# Datos

## Fuente

| Campo | Valor |
| --- | --- |
| Dataset | Registro de Precios de Distribuidores Minoristas de Combustibles Líquidos |
| Entidad | Organismo Supervisor de la Inversión en Energía y Minería – OSINERGMIN (Gerencia de Supervisión de Energía) |
| Publicado en | Plataforma Nacional de Datos Abiertos – datosabiertos.gob.pe |
| Página del dataset en la PNDA | https://www.datosabiertos.gob.pe/dataset/registro-de-precios-de-distribuidores-minoristas-de-combustibles-l%C3%ADquidos |
| URL directa del CSV (según metadatos) | https://www.osinergmin.gob.pe/seccion/centro_documental/hidrocarburos/SCOP/SCOP-DOCS/Reporte-Diario/CL-Registro-precios-DMIN.csv |
| Fecha de descarga | 19/12/2026 |
| Periodo cubierto | 02/01/2026 – 17/12/2026 |
| Licencia | Open Data Commons Attribution License (ODC-By): se puede usar citando a OSINERGMIN |
| Frecuencia de actualización | Diaria (el archivo cambia: por eso se guarda una copia fechada) |
| Documentación | Diccionario de datos (`.xlsx`) y metadatos (`.docx`) publicados con el dataset |

**Cita sugerida (APA):** Organismo Supervisor de la Inversión en Energía y Minería. (2026). *Registro de precios de distribuidores minoristas de combustibles líquidos* [Conjunto de datos]. Plataforma Nacional de Datos Abiertos. https://www.datosabiertos.gob.pe/dataset/registro-de-precios-de-distribuidores-minoristas-de-combustibles-l%C3%ADquidos

## Método de obtención

Descarga directa del CSV. `analysis/01_descarga.R` lo baja de la URL de los metadatos y lo guarda con la fecha de descarga en el nombre. El análisis usa la copia del 19/12/2026: `data/raw/CL-Registro-precios-DMIN_2026-12-19.csv`. `data/raw/` no se sube a GitHub porque contiene nombres y RUC de personas naturales.

## Formato del archivo crudo

- Separador `;`, codificación UTF-8, saltos de línea CRLF.
- Decimales con coma (`11,8`).
- 1386 filas y 16 columnas; pesa unos 27 MB porque cada línea está rellenada con espacios hasta unos 20 600 caracteres.

## Diccionario de variables

| Variable | Tipo en el crudo | Tipo después de limpiar | Significado | Unidad / nota |
| --- | --- | --- | --- | --- |
| `ID1` | texto | se descarta | Identificador secuencial del registro | Solo control interno |
| `ACTIVIDAD` | texto | se usa para filtrar y se descarta | Actividad autorizada del agente | El diccionario dice valor fijo, pero hay 2 valores |
| `REGISTRO_DE_HIDROCARBUROS` | texto | se reemplaza por `id_distribuidor` | Código del operador ante Osinergmin | Clave del distribuidor (hay 1 RUC con 2 registros) |
| `RUC` | texto | se descarta | RUC del titular | Dato personal si empieza con 10 |
| `RAZÓN_SOCIAL` | texto | se descarta | Nombre del titular | Dato personal en personas naturales |
| `DEPARTAMENTO` | texto | se conserva | Departamento de la oficina del distribuidor | No es donde reparte |
| `PROVINCIA` | texto | se descarta | Provincia de la oficina | — |
| `DISTRITO` | texto | se descarta | Distrito de la oficina | — |
| `DIRECCIÓN` | texto | se descarta | Dirección de la oficina | Dato personal |
| `DEPARTAMENTO_REPARTO` | texto | `departamento_reparto` | Departamento donde entrega | **Variable geográfica del análisis** |
| `PROVINCIA_REPARTO` | texto | se descarta | Debería ser la provincia de reparto | Es copia exacta de `DEPARTAMENTO_REPARTO` en el 100% de filas |
| `FECHA_DE_REGISTRO` | texto `AAAA/MM/DD hh:mm:ss.000` | `fecha_hora` (fecha-hora), `fecha` (fecha), `mes` | Momento en que se reportó el precio | El diccionario dice `AAAA-MM-DD` |
| `PRODUCTO` | texto | se usa para filtrar | Combustible | Se conserva solo `Diesel B5 S-50` |
| `PRECIO_MIN_SOLES` | texto con coma | `precio_min` (numérico) | Precio mínimo declarado | S/ por galón, con impuestos |
| `PRECIO_MAX_SOLES` | texto con coma | `precio_max` (numérico) | Precio máximo declarado | S/ por galón, con impuestos |
| `UNIDAD` | texto | se descarta | Unidad de venta | Siempre "Galones" |

## Problemas de calidad detectados

Conteos de un chequeo exploratorio. **Los valores oficiales del informe deben salir del script en R.** Los puntos 1 a 8 y 13 describen el **archivo completo**; en los puntos 9 a 12 se indica la cifra con el archivo completo y con el **filtro acordado** (sin duplicados exactos + solo distribuidores minoristas + solo `Diesel B5 S-50`).

1. Espacios de relleno al final de casi todos los textos.
2. Precios con coma decimal.
3. Fechas como texto, con hora y `.000`, en un formato distinto al del diccionario.
4. 75 duplicados exactos (iguales en todo salvo `ID1`).
5. Nombres de producto distintos: `Diesel B5 S-50` (938 filas), `DIESEL B5` (148), `Diesel 2 S-50`, `DIESEL 2`, `Diesel B5 S-50 UV`, petróleos industriales Nº 6 y Nº 500, gasohol y CGN solvente. `DIESEL B5` y `Diesel B5 S-50` no son lo mismo (S-50 = bajo azufre); 112 de las 146 filas de `DIESEL B5` sin duplicados exactos repiten un reporte S-50 del mismo distribuidor y fecha.
6. 18 filas son de un grifo (`ESTACIÓN DE SERVICIOS / GRIFOS`) y ninguna es `Diesel B5 S-50`.
7. Un mismo reporte se repite una vez por cada departamento de reparto (misma clave registro + fecha + producto, distinto departamento). No es error.
8. `PROVINCIA_REPARTO` es copia de `DEPARTAMENTO_REPARTO`; `DISTRITO` es la oficina, no el reparto.
9. Personas naturales (RUC que empieza con 10): archivo completo, 19 RUC y 104 filas; filtro acordado, 18 RUC y 75 filas.
10. Pocos distribuidores: archivo completo, 102 registros de hidrocarburos (101 RUC); filtro acordado, 97 distribuidores (96 RUC). De septiembre a diciembre, con el filtro acordado: 56 distribuidores (55 si se cuenta por RUC).
11. Frecuencia de reporte muy desigual (filtro acordado): un distribuidor tiene 120 de las 865 filas (13.9%); la mitad tiene 2 filas o menos.
12. Rangos mínimo–máximo muy amplios. El mayor es S/ 12.90 – 30.00, igual con el archivo completo y con el filtro acordado. Filas con mínimo = máximo: 71 en el archivo completo y 26 con el filtro acordado. No hay precios ≤ 0 ni mínimo > máximo en ningún caso.
13. Los metadatos dicen "última actualización 13/03/2026", pero los datos llegan al 17/12/2026.

## Reglas de limpieza (en este orden)

1. Leer con `read.csv2()` (separador `;` y coma decimal), `stringsAsFactors = FALSE`, `encoding = "UTF-8"` y `strip.white = TRUE`. Esto quita los espacios sobrantes y deja los precios como números. Registrar filas (esperado: 1386). *`encoding` y `strip.white` no se vieron en clase.*
2. Verificar que los precios quedaron como número (`str()`) y sin `NA` (`colSums(is.na())`).
3. Quitar duplicados exactos ignorando `ID1`: `select(-ID1)` y `distinct()`. Registrar filas (referencia, verificada en R: 1311).
4. Filtrar distribuidores minoristas y `PRODUCTO == "Diesel B5 S-50"` con `filter()`. Registrar filas (referencia, verificada en R: 865).
5. Verificar que todos los precios sean > 0 y que mínimo ≤ máximo.
6. Crear `fecha` con `as.Date()` y `mes` con `format(fecha, "%Y-%m")`. Para el "último reporte" se ordena por `FECHA_DE_REGISTRO` como texto (el formato AAAA/MM/DD hh:mm:ss ordena bien).
7. Crear `id_distribuidor` (`D1`, `D2`…, con `paste0()`) a partir de `REGISTRO_DE_HIDROCARBUROS` y quitar las columnas personales y las que no se usan.
8. Guardar `data/clean/precios_reparto.csv` (una fila por reporte y departamento; referencia: 865).
9. Guardar `data/clean/precios_reporte.csv` para la evolución mensual: se quita `DEPARTAMENTO_REPARTO` y se aplica `distinct()` (referencia, verificada en R: 783). Son 777 reportes (distribuidor + fecha-hora). Las 6 filas extra vienen de 2 distribuidores de Puno (D90 y D95), que en 5 reportes declararon 2 o 3 precios distintos a la misma hora y para el mismo departamento. Se conservan porque son precios declarados distintos. En las preguntas 2 y 3, para que cada distribuidor cuente una sola vez, se usa la mediana de esos precios.

## Consideraciones éticas

- El dataset es público, pero incluye nombres, RUC y direcciones de personas naturales. No se republican: el repositorio solo tiene datos anonimizados y el script que descarga el original.
- Los resultados se muestran agregados por departamento. Ningún gráfico identifica a un distribuidor.
- Se cita a OSINERGMIN en la página y en el informe, como pide la licencia ODC-By.
