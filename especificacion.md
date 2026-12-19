# Especificación del proyecto

## Pregunta principal

¿En qué departamentos es más caro comprar **diésel B5 S-50** a distribuidores minoristas con reparto, y cuánto varía el precio entre distribuidores?

- **Usuario:** jefe de flota de una empresa de reparto.
- **Decisión que apoya:** en qué departamento (y con qué tipo de distribuidor) conviene contratar el abastecimiento de diésel para la flota.
- **Curso:** Fundamentos de Ciencia de Datos – ISIL, trabajo final 2026-20 (individual).

## Alcance de la primera versión

**Incluye**
- Un solo combustible: `Diesel B5 S-50`.
- Solo distribuidores minoristas (`ACTIVIDAD = DISTRIBUIDORES MINORISTAS DE COMBUSTIBLE LIQUIDOS`).
- Análisis por **departamento de reparto** (`DEPARTAMENTO_REPARTO`).
- Año 2026 (02/01/2026 – 17/12/2026, según la descarga).
- Tres preguntas de análisis, tres gráficos y una página en GitHub Pages.

**Queda para después**
- Otros combustibles (gasohol, Diesel 2, petróleos industriales).
- Análisis por provincia o distrito de reparto (el dataset no lo permite: ver `datos.md`).
- Grifos / estaciones de servicio.
- Modelos predictivos y actualización automática diaria.

## Flujo

| Etapa | Entrada | Proceso | Salida |
| --- | --- | --- | --- |
| Obtener | URL del CSV de Osinergmin | `analysis/01_descarga.R` descarga y guarda una copia fechada | `data/raw/CL-Registro-precios-DMIN_2026-12-19.csv` (no se sube a GitHub) |
| Limpiar | CSV crudo | `analysis/02_limpieza.R` (dplyr): espacios, duplicados, filtros, tipos, anonimización | `data/clean/precios_reparto.csv`, `data/clean/precios_reporte.csv` |
| Analizar | CSV limpios | Estadísticas descriptivas y cálculos de cada pregunta | Tablas en `outputs/` |
| Visualizar | Tablas | ggplot2 | 3 PNG en `outputs/` |
| Publicar | Todo lo anterior | `analysis/index.Rmd` se compila con R Markdown (no visto en clase) | `docs/index.html` en GitHub Pages |

El código sigue el estilo y las funciones vistas en clase (ver "Estilo del curso" en `AGENTS.md`).

## Preguntas de análisis

| # | Pregunta | Datos | Cálculo | Gráfico |
| --- | --- | --- | --- | --- |
| 1 | ¿Cómo cambió el precio del diésel en 2026? | `precios_reporte` (un registro por reporte) | Mediana mensual del precio mínimo y del precio máximo | Líneas (eje x = mes, eje y = S/ por galón) |
| 2 | ¿Qué departamentos son más caros hoy? | `precios_reparto`, solo 01/09/2026 – 17/12/2026 | Último reporte de cada distribuidor en cada departamento; mediana del mínimo y del máximo por departamento | Gráfico de rango (punto del mínimo y punto del máximo unidos por una línea), ordenado de más barato a más caro |
| 3 | ¿Cuánto varía el precio entre distribuidores de un mismo departamento? | Igual que la pregunta 2 | Mediana, cuartiles, mínimo, máximo y rango del precio mínimo por departamento | Boxplot con los puntos de cada distribuidor |

Además: tabla de estadísticas descriptivas (n, media, mediana, desviación estándar, mínimo, máximo) del precio mínimo y máximo.

## Supuestos

- Los precios son **declarados** por los distribuidores a Osinergmin, no precios de transacción.
- Los precios incluyen impuestos y están en soles por galón (según el diccionario).
- Para comparar departamentos se usa solo septiembre–diciembre, porque el precio subió fuerte desde marzo y mezclar meses distorsiona la comparación (ejemplo: Pasco tiene mediana de S/ 13.70 solo porque sus reportes son de enero a abril).
- Para que los distribuidores que reportan muchas veces no pesen más, en las preguntas 2 y 3 se usa el **último** precio de cada distribuidor por departamento.
- En las preguntas 2 y 3 solo se muestran departamentos con **al menos 3 distribuidores** en la ventana.
- Un reporte que cubre varios departamentos aparece una vez por departamento: se conserva en `precios_reparto` y se cuenta una sola vez en `precios_reporte`.

## Criterios de aceptación

| Etapa | Comprobación | Resultado esperado | Estado |
| --- | --- | --- | --- |
| Obtención | Copia fechada en `data/raw/` | 1386 filas y 16 columnas | Pendiente (R) |
| Obtención | `data/raw/` en `.gitignore` | El CSV crudo no aparece en GitHub | Pendiente |
| Limpieza | Filas antes y después de cada paso | Registradas en `memory.md` y en la página | Pendiente (R) |
| Limpieza | Duplicados exactos (sin `ID1`) | 0 en `data/clean/` | Pendiente (R) |
| Limpieza | Precios numéricos | Sin comas; todos > 0; mínimo ≤ máximo | Pendiente (R) |
| Limpieza | Fechas | Tipo fecha; rango 02/01/2026 – 17/12/2026 | Pendiente (R) |
| Limpieza | Producto y actividad | Solo `Diesel B5 S-50` y solo distribuidores minoristas | Pendiente (R) |
| Limpieza | Anonimización | Sin `RUC`, `RAZÓN_SOCIAL`, `DIRECCIÓN` ni `REGISTRO_DE_HIDROCARBUROS`; solo código `D1`, `D2`… | Pendiente (R) |
| Análisis | Tabla descriptiva | Guardada en `outputs/` | Pendiente |
| Análisis | Mediana de Ayacucho y Pasco (filtro acordado, todo el año) | Ayacucho 20.70 / 20.70; Pasco 13.70 / 14.30 | Pendiente (R) |
| Visualización | 3 gráficos en `outputs/` | Cada uno con título, ejes con unidad (S/ por galón) y fuente "Osinergmin – PNDA, 2026" | Pendiente |
| Publicación | URL pública de GitHub Pages | `docs/index.html` carga y muestra los 3 gráficos e interpretaciones | Pendiente |
| Publicación | Acceso del docente | Repositorio público y página accesible sin iniciar sesión | Pendiente |

## Entregables del curso (recordatorio)

- Informe PDF de 5 a 6 páginas (sin carátula ni anexos), con los 5 apartados en orden.
- Video de 2 a 3 minutos mostrando el rostro, explicado como para un cliente.
- Fecha de entrega: 19/12/2026, 23:59 (confirmada en ISIL+).

## Filtro acordado para cualquier cifra

Toda cifra o ejemplo del proyecto se calcula con este filtro, salvo que se diga lo contrario:

1. Sin duplicados exactos (iguales en todas las columnas salvo `ID1`).
2. Solo `ACTIVIDAD = DISTRIBUIDORES MINORISTAS DE COMBUSTIBLE LIQUIDOS`.
3. Solo `PRODUCTO = Diesel B5 S-50`.

Resultado de referencia: 865 filas, 97 distribuidores (contados por `REGISTRO_DE_HIDROCARBUROS`). Si una cifra cambia según el filtro o según la clave usada para contar, se anota en `memory.md`.

## Comprobación del registro de IA (en R)

En `analysis/index.Rmd` se incluye una línea que recalcula la mediana del precio mínimo y máximo de Ayacucho y Pasco con el filtro acordado (todo el año). Resultado esperado: Ayacucho S/ 20.70 – 20.70 (2 filas, marzo a mayo); Pasco S/ 13.70 – 14.30 (4 filas, enero a abril).
