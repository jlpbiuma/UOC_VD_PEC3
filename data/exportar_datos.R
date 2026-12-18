# Exporta los datos agregados de las 5 preguntas a CSV para la web.
# Ejecutar desde la carpeta PEC3 (donde está hotel_bookings.csv):
#   Rscript ../storytelling/data/exportar_datos.R
library(tidyverse)
library(lubridate)

x <- read.csv("hotel_bookings.csv", stringsAsFactors = TRUE)
x <- x[x$adults < 5, ]
x[is.na(x$children), "children"] <- 0
x <- x[x$children < 5 & x$babies < 5, ]
x <- x[x$adr > 0 & x$adr < 1000, ]
x <- x[(x$stays_in_week_nights + x$stays_in_weekend_nights) > 0 &
       (x$adults + x$children + x$babies) > 0, ]
x <- x %>% mutate(
  noches = stays_in_week_nights + stays_in_weekend_nights,
  mes_num = month(as_date(paste(arrival_date_year, arrival_date_month, arrival_date_day_of_month, sep = "-"))),
  personas = adults + children + babies,
  # Con hijos = al menos un niño y/o un bebé
  grupo = ifelse(children + babies > 0, "Con hijos", "Sin hijos"))
est <- filter(x, is_canceled == 0)
out <- "../storytelling/data"

# P1: reservas por grupo (y por hotel)
x %>% count(hotel, grupo, name = "reservas") %>% write_csv(file.path(out, "p1_reservas_grupo_hotel.csv"))
# P2: llegadas por mes y grupo (estancias no canceladas), todos los años y solo 2016
est %>% count(grupo, mes = mes_num, name = "llegadas") %>% group_by(grupo) %>%
  mutate(pct = round(llegadas / sum(llegadas) * 100, 2)) %>% write_csv(file.path(out, "p2_llegadas_mes.csv"))
est %>% filter(arrival_date_year == 2016) %>% count(grupo, mes = mes_num, name = "llegadas") %>%
  group_by(grupo) %>% mutate(pct = round(llegadas / sum(llegadas) * 100, 2)) %>%
  write_csv(file.path(out, "p2_llegadas_mes_2016.csv"))
# P3: hotel elegido por grupo
x %>% count(grupo, hotel, name = "reservas") %>% group_by(grupo) %>%
  mutate(pct = round(reservas / sum(reservas) * 100, 2)) %>% write_csv(file.path(out, "p3_hotel_grupo.csv"))
# P4: precio y noches (estancias no canceladas)
est %>% group_by(hotel, grupo) %>%
  summarise(estancias = n(),
            adr_mediana = median(adr), adr_p25 = quantile(adr, .25), adr_p75 = quantile(adr, .75),
            adr_persona_mediana = round(median(adr / personas), 2),
            adr_persona_adultos_mediana = round(median(adr / (adults + children)), 2),
            noches_mediana = median(noches), noches_media = round(mean(noches), 2),
            gasto_total_mediano = round(median(adr * noches), 2), .groups = "drop") %>%
  write_csv(file.path(out, "p4_precio_noches.csv"))
# P4 global (ambos hoteles juntos), la versión usada en la presentación
est %>% group_by(grupo) %>%
  summarise(estancias = n(),
            adr_mediana = median(adr), adr_p25 = quantile(adr, .25), adr_p75 = quantile(adr, .75),
            adr_persona_mediana = round(median(adr / personas), 2),
            noches_mediana = median(noches), noches_media = round(mean(noches), 2),
            gasto_total_mediano = round(median(adr * noches), 2), .groups = "drop") %>%
  write_csv(file.path(out, "p4_precio_noches_global.csv"))
est %>% mutate(noches_g = ifelse(noches >= 8, "8+", as.character(noches))) %>%
  count(grupo, noches = noches_g, name = "estancias") %>% group_by(grupo) %>%
  mutate(pct = round(estancias / sum(estancias) * 100, 2)) %>% write_csv(file.path(out, "p4_distribucion_noches_global.csv"))
# P4 por hotel
est %>% mutate(noches_g = ifelse(noches >= 8, "8+", as.character(noches))) %>%
  count(hotel, grupo, noches = noches_g, name = "estancias") %>% group_by(hotel, grupo) %>%
  mutate(pct = round(estancias / sum(estancias) * 100, 2)) %>% write_csv(file.path(out, "p4_distribucion_noches.csv"))
# P5: cancelación por grupo, por hotel y por tipo de depósito
x %>% group_by(hotel, grupo) %>% summarise(reservas = n(), canceladas = sum(is_canceled),
  tasa_cancel = round(mean(is_canceled) * 100, 2), .groups = "drop") %>%
  write_csv(file.path(out, "p5_cancelacion_hotel.csv"))
x %>% group_by(deposit_type, grupo) %>% summarise(reservas = n(), canceladas = sum(is_canceled),
  tasa_cancel = round(mean(is_canceled) * 100, 2), .groups = "drop") %>%
  write_csv(file.path(out, "p5_cancelacion_deposito.csv"))

# ==============================================================================
# Big Idea: marketing para familias en el Resort
# ==============================================================================
est <- est %>% mutate(ingreso = adr * noches,
  f_llegada = as_date(paste(arrival_date_year, arrival_date_month, arrival_date_day_of_month, sep = "-")))
res <- filter(est, hotel == "Resort Hotel")

# Resort: peso de las familias en estancias e ingresos por mes de llegada
res %>% group_by(mes = mes_num) %>%
  summarise(estancias = n(), estancias_familias = sum(grupo == "Con hijos"),
            pct_estancias_familias = round(mean(grupo == "Con hijos") * 100, 2),
            ingresos = round(sum(ingreso)), ingresos_familias = round(sum(ingreso[grupo == "Con hijos"])),
            pct_ingresos_familias = round(sum(ingreso[grupo == "Con hijos"]) / sum(ingreso) * 100, 2),
            .groups = "drop") %>%
  write_csv(file.path(out, "resort_familias_mes.csv"))

# Resort: precio e ingreso por estancia, por mes y grupo
res %>% group_by(mes = mes_num, grupo) %>%
  summarise(estancias = n(), personas_media = round(mean(personas), 2),
            adr_mediana = median(adr), adr_persona_mediana = round(median(adr / personas), 2),
            noches_media = round(mean(noches), 2), ingreso_estancia_mediana = round(median(ingreso), 2),
            ingreso_estancia_media = round(mean(ingreso), 2), .groups = "drop") %>%
  write_csv(file.path(out, "resort_ingreso_mes_grupo.csv"))

# Resort, llegadas en julio-agosto: mes en que se hizo la reserva (orden sep → ago)
res %>% filter(mes_num %in% 7:8) %>%
  mutate(mes_reserva = month(f_llegada - lead_time)) %>%
  count(grupo, mes_reserva, name = "reservas") %>%
  mutate(orden = ifelse(mes_reserva >= 9, mes_reserva - 12, mes_reserva)) %>%
  arrange(grupo, orden) %>% group_by(grupo) %>%
  mutate(pct = round(reservas / sum(reservas) * 100, 2), pct_acumulado = round(cumsum(reservas) / sum(reservas) * 100, 2)) %>%
  ungroup() %>% select(-orden) %>%
  write_csv(file.path(out, "resort_verano_mes_reserva.csv"))

# Resort, llegadas en julio-agosto: % que ya ha reservado X días antes de llegar
res %>% filter(mes_num %in% 7:8) %>%
  expand_grid(dias_antes = c(240, 210, 180, 150, 120, 90, 60, 30, 14, 7, 0)) %>%
  group_by(grupo, dias_antes) %>%
  summarise(pct_ya_reservado = round(mean(lead_time >= dias_antes) * 100, 2), .groups = "drop") %>%
  arrange(grupo, desc(dias_antes)) %>%
  write_csv(file.path(out, "resort_verano_antelacion.csv"))
