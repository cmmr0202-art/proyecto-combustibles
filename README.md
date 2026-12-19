# ¿Dónde conviene comprar diésel para una flota de reparto?

Análisis de los precios del **diésel B5 S-50** declarados por los distribuidores minoristas del Perú en 2026, para ayudar al jefe de flota de una empresa de reparto a decidir dónde y a quién comprarle combustible.

- **Página con los resultados:** https://cmmr0202-art.github.io/proyecto-combustibles/
- **Autora:** Clara Mercedes Medina Rivas · Fundamentos de Ciencia de Datos · ISIL · 2026-20

## Pregunta

¿En qué departamentos es más caro comprar diésel B5 S-50 a distribuidores minoristas con reparto, y cuánto varía el precio entre un distribuidor y otro?

## Datos

| | |
| --- | --- |
| Fuente | OSINERGMIN – *Registro de precios de distribuidores minoristas de combustibles líquidos*, Plataforma Nacional de Datos Abiertos |
| Enlace | https://www.datosabiertos.gob.pe/dataset/registro-de-precios-de-distribuidores-minoristas-de-combustibles-l%C3%ADquidos |
| Licencia | Open Data Commons Attribution (ODC-By): uso permitido citando a OSINERGMIN |
| Periodo | 02/01/2026 al 17/12/2026 (copia descargada el 19/12/2026) |

**Cita (APA):** Organismo Supervisor de la Inversión en Energía y Minería. (2026). *Registro de precios de distribuidores minoristas de combustibles líquidos* [Conjunto de datos]. Plataforma Nacional de Datos Abiertos. https://www.datosabiertos.gob.pe/dataset/registro-de-precios-de-distribuidores-minoristas-de-combustibles-l%C3%ADquidos

> El archivo original **no se incluye** en este repositorio porque contiene nombres, RUC y direcciones de personas naturales. El script `analysis/01_descarga.R` tiene la dirección para descargarlo. En `data/clean/` están los datos ya limpios y anonimizados (cada distribuidor tiene un código D1, D2…).

## Estructura

```
analysis/
  01_descarga.R     Carga el archivo original y comprueba filas y columnas
  02_limpieza.R     Limpieza: espacios, duplicados, filtro, tipos, anonimización
  03_analisis.R     Estadística descriptiva, 3 preguntas y 3 gráficos
data/clean/         Datos limpios y anonimizados (CSV)
outputs/            Tablas (CSV) y gráficos (PNG) generados por el código
index.Rmd           Página de resultados (R Markdown)
index.html          Página publicada en GitHub Pages
especificacion.md   Pregunta, alcance y criterios de aceptación
datos.md            Fuente, variables, problemas de calidad y reglas de limpieza
memory.md           Decisiones, comprobaciones y registro del uso de IA
```

## Cómo reproducir el análisis

1. Abrir `proyecto-combustibles.Rproj` en RStudio.
2. Instalar los paquetes: `install.packages(c("dplyr", "ggplot2", "scales", "rmarkdown"))`.
3. Descargar el CSV original desde https://www.osinergmin.gob.pe/seccion/centro_documental/hidrocarburos/SCOP/SCOP-DOCS/Reporte-Diario/CL-Registro-precios-DMIN.csv y guardarlo como `data/raw/CL-Registro-precios-DMIN_2026-12-19.csv`. Ojo: OSINERGMIN actualiza el archivo a diario, así que una descarga posterior puede dar cifras algo distintas a las de este análisis.
4. Correr `analysis/01_descarga.R` y `analysis/02_limpieza.R`.
5. Abrir `index.Rmd` y hacer clic en **Knit**: corre `03_analisis.R` y genera `index.html`.

## Limpieza (registros)

| Paso | Registros |
| --- | --- |
| Archivo original | 1386 |
| Sin duplicados exactos | 1311 |
| Solo distribuidores minoristas y solo Diesel B5 S-50 | 865 |
| Precios declarados únicos (evolución mensual) | 783 |

## Herramientas

R y RStudio · dplyr · ggplot2 · scales · R Markdown · GitHub Pages. Se usó Claude como asistente de IA, junto con la skill [inicia-tu-proyecto-datos](https://github.com/santiagozevallosq/inicia-tu-proyecto) para la propuesta inicial.
