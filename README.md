# PEC 3 · Storytelling: viajar con hijos

Visualización narrativa para la PEC 3 de M2.859 Visualización de datos (UOC).

- **Web publicada:** https://jlpbiuma.github.io/UOC_VD_PEC3/
- **Datos de origen:** Hotel booking demand (Antonio, de Almeida y Nunes, 2019, *Data in Brief*), licencia CC BY 4.0.

## Estructura

| Ruta | Contenido |
|---|---|
| `index.html` | Página del storytelling (5 bloques, D3 v7 + Tailwind por CDN) |
| `GUION.md` | Guion en texto: título-idea, dato clave y transición de cada bloque |
| `data/exportar_datos.R` | Script de R que limpia el conjunto original y genera los CSV agregados |
| `data/*.csv` | Datos agregados por pregunta |

## Datos agregados (`data/`)

Limpieza aplicada (la misma del notebook del curso): menos de 5 adultos, niños y bebés; `adr` > 0 y < 1000; al menos 1 noche y 1 persona. Quedan 117.395 reservas.

Grupos: **Sin hijos** y **Con hijos** (al menos un niño y/o un bebé).

| Archivo | Base | Columnas |
|---|---|---|
| `p1_reservas_grupo_hotel.csv` | Todas las reservas | hotel, grupo, reservas |
| `p2_llegadas_mes.csv` | Estancias no canceladas, 2015–2017 | grupo, mes (1–12), llegadas, pct (% del grupo) |
| `p2_llegadas_mes_2016.csv` | Estancias no canceladas, solo 2016 | grupo, mes, llegadas, pct |
| `p3_hotel_grupo.csv` | Todas las reservas | grupo, hotel, reservas, pct (% del grupo) |
| `p4_precio_noches.csv` | Estancias no canceladas | hotel, grupo, estancias, adr_mediana, adr_p25, adr_p75, adr_persona_mediana (bebés cuentan como persona), adr_persona_adultos_mediana (sin contar bebés), noches_mediana, noches_media, gasto_total_mediano |
| `p4_precio_noches_global.csv` | Estancias no canceladas, ambos hoteles | grupo, estancias, adr_mediana, adr_p25, adr_p75, adr_persona_mediana, noches_mediana, noches_media, gasto_total_mediano |
| `p4_distribucion_noches_global.csv` | Estancias no canceladas, ambos hoteles | grupo, noches (1–7, 8+), estancias, pct |
| `p4_distribucion_noches.csv` | Estancias no canceladas | hotel, grupo, noches (1–7, 8+), estancias, pct |
| `p5_cancelacion_hotel.csv` | Todas las reservas | hotel, grupo, reservas, canceladas, tasa_cancel (%) |
| `p5_cancelacion_deposito.csv` | Todas las reservas | deposit_type, grupo, reservas, canceladas, tasa_cancel (%) |
| `resort_familias_mes.csv` | Resort, estancias no canceladas | mes de llegada (1–12), estancias, estancias_familias, pct_estancias_familias, ingresos, ingresos_familias, pct_ingresos_familias |
| `resort_ingreso_mes_grupo.csv` | Resort, estancias no canceladas | mes, grupo, estancias, personas_media, adr_mediana, adr_persona_mediana, noches_media, ingreso_estancia_mediana, ingreso_estancia_media |
| `resort_verano_mes_reserva.csv` | Resort, llegadas en julio y agosto | grupo, mes_reserva (1–12, ordenado de septiembre a agosto), reservas, pct, pct_acumulado |
| `resort_verano_antelacion.csv` | Resort, llegadas en julio y agosto | grupo, dias_antes, pct_ya_reservado (% que ya había reservado X días antes de llegar) |

Ingreso = `adr` × noches (ingreso por habitación; el conjunto no incluye costes).

Para regenerarlos: desde la carpeta que contiene `hotel_bookings.csv`, ejecutar `Rscript ruta/a/data/exportar_datos.R` (ajusta la variable `out` del script).
