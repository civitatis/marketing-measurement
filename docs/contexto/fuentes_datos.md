# Fuentes de datos del trabajo externo

> **Origen:** `tablas_bq_compartidas_t2o.xlsx` y `Status Civitatis MMM - Septiembre 2025.pdf` (Drive "Seguimiento T2o").
> **Estado:** nota hecha a partir de un primer repaso; verificar contra las tablas reales antes de depender de ella.
> **Objetivo en este repo:** que el nuevo modelo se conecte a las **mismas fuentes** para poder comparar resultados.

## Tablas de BigQuery usadas por el prototipo

| Tabla / dataset | Contenido | Cobertura |
|---|---|---|
| `data-initiative.Dentsu_campaign_data.Admin_tableau` | Fuente principal de inversión (coste), conversiones, profit y `nr_financiero` por canal y objetivo. España, México y Brasil | 2024 en adelante (en 2026 solo datos de 2026) |
| `...Dentsu_campaign_data.admin_tableau2025` | Histórico de campañas de 2025 (separado tras la reestructuración de 2026) | 2025 |
| `...Dentsu_campaign_data.admin_tableau_2024` | Histórico de campañas de 2024 (ídem) | 2024 |
| `data-initiative.data.admin_initiative_bkp` | Histórico de inversión y resultados por canal, sin desglose de objetivo (se imputó como "conversión") | mar 2019 – dic 2023 |
| `data-initiative.data.reservas_top10_afiliados` | Canales B2C no pagados (orgánico, afiliados, retención) para ES, BR y MX. En sept 2026 se estandarizó con `nr_financiero` (antes tenía NR) | Recurrente |
| `data-initiative.data.metricas_reservas_canales` | Tabla materializada de reservas (incluye orgánico sin asignar a AID y país de origen), para Causal Impact (SEO) e incrementalidad de Social en ES, BR y MX | Creada feb/mar 2026 |
| `data-marketing-390307.analytics_ga4` | Dataset de GA4 completo, para consultas de soporte y validación de canales y sesiones | Continuo |
| `data-mart-370422.dbt__data_mart` (afiliados, catálogo) | Tablas subyacentes de las vistas compartidas en `data-initiative` | Continuo |

## Tablas usadas por el modelo in-house de marketing
> Origen: notebook de Argentina (ver `modelo_inhouse_mkt.md`). Mismas fuentes de fondo, con rutas distintas a las de T2O.

| Tabla | Uso |
|---|---|
| `data-mart-370422.dbt__data_mart.admin_dentsu` | Inversión (`cost`) y `nr_financiero` por canal y semana (lunes). **Pregunta abierta:** ¿es equivalente a `Dentsu_campaign_data.Admin_tableau`? |
| `data-initiative.data.metricas_reservas_canales` | NR de canales no pagados (orgánico, afiliados, retención), por país |
| `data-marketing-390307` (export de GA4) | Recorridos de compra para la atribución |
| `data-initiative.mmm_civitatis.*` | Salidas del modelo (se escriben con sufijo de mercado) |

## Otras fuentes del MMM de España (informe de sept 2025)
- **Competencia:** inversión por medio (InfoAdex, repartida por semanas), impresiones y clics (AdJinn) y GRPs (Kantar, sin datos de competencia). Competidores: GetYourGuide, Viator, Buendía Tours, GuruWalk, Tiqets.
- **Demanda / búsquedas:** Google Trends + Keyword Planner combinados mediante una herramienta propia del proveedor (Vimana): más de 100 keywords, España y CCAA, actualización semanal en BigQuery.
- **Medios:** se unifican las tablas 2019–2023 y 2024+ en un proceso semanal, y se generan variables de inversión por **canal × objetivo** (24 variables, p. ej. `pmax_conv_S`, `app_google_pros_S`, con sufijos de tipo de campaña: conversión, prospecting, awareness).

## Decisiones y observaciones del prototipo
- Se usó una granularidad **semanal** y se trabajó con datos desde **agosto de 2023** porque los picos anómalos de 2019 a marzo de 2023 distorsionaban el modelo.
- KPIs usados: net revenue (NR) y reservas; los modelos recientes usan `nr_financiero`.
- Mercados: España primero; México y Brasil después (hasta mayo de 2026).

## Pendiente de verificar
- Si `Admin_tableau` y las demás tablas siguen vigentes con la misma estructura, y quién las mantiene.
- Qué contiene exactamente la tabla semanal que generó el proceso de unificación de históricos.
- Si las fuentes de competencia y búsquedas se mantienen en el proyecto in-house.
