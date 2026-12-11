# Modelo in-house del equipo de marketing (referencia)

> **Origen:** carpeta de Drive "MMM" (notebooks `Meridian_Atribucion_Dashboard_ARGENTINA/ESPAÑA/BRASIL.ipynb` y `mapeo_canales_revisar.xlsx`).
> **Estado:** resumen de la lectura del notebook de **Argentina** (versión "v6"), hecha por un agente de apoyo. Los de España y Brasil parecen la misma plantilla pero **no se han leído**. No se ha ejecutado nada.
> **Uso:** solo referencia. Este repo no parte de este modelo ni lo recrea (ver `CLAUDE.md`).

## Estructura
Plantilla de Colab parametrizada por mercado (`MERCADO`, `COUNTRY_DENTSU`, `PAIS_CLIENTE`), pensada para ejecutarse a mano, celda a celda y en orden:
1. Configuración y carga de datos de BigQuery.
2. Meridian: entrenamiento y salidas (ROI, mROI, contribución, curvas de Hill, carryover, sinergias, estacionalidad).
3. Simulador de presupuesto y "Budget Optimizer".
4. Atribución mensual con GA4 (último click, Shapley, Markov).
5. Dashboard HTML que se sube a un bucket de GCS.

## Datos de entrada
- **Inversión y NR:** `data-mart-370422.dbt__data_mart.admin_dentsu` (semanal, semana de lunes, desde 2024-01-01). Se excluye "Brand Incremental" y se exige coste > 0.
- **Canales no pagados:** `data-initiative.data.metricas_reservas_canales` (orgánico, afiliados y retención).
- **Atribución:** export de GA4 en `data-marketing-390307`.
- **Salidas:** dataset `data-initiative.mmm_civitatis`, con sufijo de mercado.
- **KPI del modelo:** `nr_financiero` de los canales pagados en último click, no el total del negocio.
- **Consolidación de canales:** unifica variantes de YouTube y Meta, y agrupa Programática y Demand Gen. Hay un mapeo `canal_excel` → `canal_modelo` (más de 100 subcanales hacia unos 20 canales) en `mapeo_canales_revisar.xlsx`.

## Configuración de Meridian
- Modelo **nacional** (una sola geografía), sin dimensión regional.
- Prior de ROI idéntico para todos los canales (LogNormal centrado en 1); sin calibración con experimentos.
- Carryover máximo de 8 semanas; sin estacionalidad ni festivos explícitos.
- 2 cadenas, 1.000 draws. Sin holdout ni diagnósticos de convergencia; solo R² y MAPE sobre los datos de entrenamiento (Argentina: R² ≈ 0,91, MAPE ≈ 9,7 %).
- No usa XGBoost; `shap` se instala pero no se usa.

## Problemas detectados (según la lectura)
- La contribución del paid (≈5,1 M€) supera al KPI (≈4,0 M€) y el baseline sale negativo; el dashboard lo redistribuye sin avisar.
- El "Budget Optimizer" no optimiza: reparte el % histórico ponderado por mROI, con tope de ±20 %. El presupuesto planificado es el del año anterior × 1,15.
- La fase de atribución falló en la ejecución guardada (un Google Sheet de mapeo de afiliados devuelve 404).
- Shapley simplificado (ignora el orden) y Markov de primer orden; los porcentajes se reescalan al NR de Dentsu.
- Hardcodes, `SELECT *`, dependencias de Colab, sin tests, bandas P10/P90 fijas.
- La salida de la fase del dashboard guardada en el notebook de Argentina dice "ESPAÑA": no hay garantía de qué mercado generó cada resultado.

## Qué aprovechar y qué hacer distinto
- **Aprovechar:** el mapeo de canales, la consolidación de variantes, la semana de lunes y las fuentes de datos.
- **Hacer distinto:** priors por canal fundados en experimentos, optimizador real con restricciones, diagnósticos y holdout, y un KPI coherente entre modelo y comparación.

## Preguntas abiertas
- ¿`admin_dentsu` (data-mart) y `Admin_tableau` (data-initiative, usado por T2O) son la misma fuente?
- La presentación de junio de 2026 describe ElasticNet, Shapley exacto y Markov, pero el notebook de Argentina no usa ElasticNet y su Shapley es Monte Carlo simplificado. ¿Hay otra versión del modelo?
