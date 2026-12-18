# Guion · Viajar con hijos

Público: el director comercial del Resort Hotel (Algarve, Portugal).
Big idea: **las familias son un nicho (pocas), pero en verano valen más por habitación y reservan en dos olas predecibles; hay que llegar a ellas en enero–febrero y otra vez en junio. No hace falta conquistar a todas: basta con ser el mejor hotel para ellas en el momento adecuado.**

Paleta: naranja `#E8590C` = con hijos (lo único que tiene color), gris `#9AA1AB` = sin hijos (contexto), `#1F2430` = texto.

---

## Portada
- **Título:** Pocas, pero decisivas
- **Subtítulo:** Las familias con hijos son un nicho. Pero un nicho que se puede liderar: qué valen para un hotel de playa y cuándo hay que ir a buscarlas.

## Bloque 1 · Gancho — ¿Cuánto pesan realmente las familias en mi negocio?
- **Título-idea:** Las familias son un nicho: 1 de cada 13 reservas, pero en el Resort traen 1 de cada 7 euros.
- **Apertura:** dato directo con número grande (7,9 %), sin tarta: una tarta con un 8 % no dice nada; dos barras 100 % sí enseñan el salto.
- **Dato clave:** 7,9 % de las reservas de los dos hoteles (`p1_reservas_grupo_hotel.csv`, n = 117.395). En el Resort: 8,8 % de las estancias y 15,2 % de los ingresos del año (`resort_familias_mes.csv`, n = 28.269 estancias).
- **Gráfico:** tres barras 100 % (reservas · estancias Resort · ingresos Resort); solo la parte «con hijos» en naranja.
- **Evitar:** quedarse en «son pocas». El giro: pesan casi el doble en ingresos que en número.
- **Transición:** «Pero ese peso no se reparte igual: se concentra en unas pocas semanas.»

## Bloque 2 · Cuándo — ¿En qué momento del año son decisivas?
- **Título-idea:** En agosto llega 1 de cada 5 familias del año; los demás clientes se reparten por igual.
- **Decisión:** % de llegadas por mes (curva con pico), comparado con «sin hijos». Por defecto 2016, el único año completo (2015 y 2017 están incompletos y sobrerrepresentan el verano); botón para ver 2015–2017.
- **Dato clave:** 2016: julio + agosto = 36,8 % de las llegadas con hijos frente a 15,8 % sin hijos. En el Resort, en agosto las familias son el 19,7 % de las estancias y dejan el 23,6 % de los ingresos del mes.
- **Evitar:** «prefieren el verano». Es el calendario escolar → por eso es predecible.
- **Transición:** «Si sabemos cuándo vienen, la pregunta es cuánto vale cada una.»

## Bloque 3 · Cuánto — ¿Cuánto vale una familia frente a otro cliente?
- **Título-idea:** En julio y agosto una única estancia familiar deja 979 € frente a 724 €: un 35 % más por habitación.
- **Decisión:** ingreso por estancia (mediana) por mes, porque es lo que el director cobra por habitación. Se cuenta también que por persona pagan menos.
- **Dato clave:** `resort_ingreso_mes_grupo.csv`: 979 € vs 724 € (mediana jul–ago ponderada). Personas por habitación 3,4 vs 2,0. Global (`p4_precio_noches_global.csv`): 145 €/noche vs 91 €/noche, pero 44 € vs 50 € por persona.
- **Evitar:** «ganancia» o «margen»: no hay costes. Es ingreso por habitación, y la explicación es «más personas por habitación».
- **Transición:** «Valen más justo cuando el hotel está lleno. Así que la clave es asegurarlas antes.»

## Bloque 4 · Cuándo actuar — ¿Cuándo tengo que lanzar la campaña para llegar a tiempo?
- **Título-idea:** Las familias de verano reservan en dos olas: enero–febrero y junio–julio.
- **Decisión:** mes en que se hace la reserva (septiembre → agosto), destacando las dos olas.
- **Dato clave:** `resort_verano_mes_reserva.csv` (n = 1.146 reservas con hijos de jul–ago): ene–feb 21,6 %, jun–jul 33,2 %; a 31 de mayo solo el 54,6 % ha reservado → 45 % reserva en el último tramo. `resort_verano_antelacion.csv`: a 90 días de llegar solo el 47 % tiene reserva.
- **Evitar:** olvidar el 45 % de última hora: también es una decisión de marketing.
- **Transición:** «Con esto, el plan casi se escribe solo.»

## Bloque 5 · Decisión — Entonces, ¿qué hago?
- **Título-idea:** Dos campañas y una única estancia. No se trata de llenar el hotel de familias, sino de ser el mejor hotel para ellas.
1. **Enero–febrero:** lanzar la campaña de verano para familias (primera ola: 1 de cada 5 reservas familiares de verano).
2. **Junio–julio:** segunda campaña de última hora para familias (1 de cada 3 reservas; el 45 % aún no ha reservado a final de mayo).
3. **Julio–agosto · una única estancia pensada para familias:** guardar habitaciones familiares y venderlas por habitación, no por persona (979 € vs 724 €, 3,4 personas por habitación).
- **Cierre:** un nicho pequeño, pero predecible y valioso; quien llegue a tiempo puede ser el hotel de referencia para las familias.
- **Limitaciones:** dos hoteles de Portugal, julio 2015–agosto 2017, sin costes (ingreso, no beneficio); «con hijos» = al menos un niño o bebé en la reserva.

## Animaciones
Textos y cifras aparecen al entrar en pantalla y los números cuentan desde 0. Cada gráfico se dibuja la primera vez que se ve: barras que crecen (B1, B4, B5), líneas que se trazan con el gris primero y el naranja después (B2, B3), y al final las anotaciones (pico de agosto, olas, corte del 31 de mayo). Se desactivan con «reducir movimiento» del sistema.
