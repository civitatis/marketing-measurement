# Resumen del trabajo de la empresa externa (T2O)

> **Origen:** documentos de la carpeta de Drive "Seguimiento T2o" (ver `README.md` de esta carpeta).
> **Estado:** resumen de un primer repaso del contenido; faltan por revisar a fondo las grabaciones, la comparativa con el modelo in-house y las carpetas de incrementalidad.

## Qué se hizo
Un proyecto de "medición avanzada" con tres líneas: **atribución**, **MMM** e **incrementalidad**, más un **budget allocator**. Empezó en España (2025) y se extendió a México y Brasil (2026).

## Metodología del MMM
- **Modelo:** regresión con XGBoost y escalado MinMax. Ajuste declarado: ~90 % de varianza (España, sept 2025–dic 2025), ~81 % (NR, feb 2026), ~92 % y ~81 % (México y Brasil, mayo 2026).
- **Carryover:** adstock con distribución Weibull (parámetros de retardo y decaimiento).
- **Saturación:** curva de Hill (pendiente y punto medio), con rangos de inversión semanal para zona de crecimiento y de saturación por canal.
- **Contexto:** estacionalidad y tendencia con Prophet, búsquedas (demanda) y actividad de la competencia.
- **Descomposición:** base (tendencia + estacionalidad), contexto y medios. En España los medios pesan mucho más que el contexto.

## Atribución
Método **cookieless** basado en inversión y datos de CRM, con **valores de Shapley exactos** sobre coaliciones de canal × estrategia. Distribuye el revenue en proporción al Shapley por el efecto de cada canal. El documento explica por qué evitaron aproximaciones de Shapley que incumplen la propiedad del jugador nulo.

## Budget allocator
- Optimiza reservas con tres algoritmos: **PSO**, **SLSQP** y **QMC** (Halton).
- Tres escenarios según cuánto puede desviarse del reparto base: rígido (±20 %), medio (±50 %) y flexible (±100 %).
- Cada mes se rellena una plantilla con el escenario base de inversión.
- Hay un seguimiento mensual de lo recomendado frente a lo invertido y al NR real (feb–jun 2026, España).

## Incrementalidad
Causal Impact (marca, SEO) y análisis de incrementalidad de Social; GeoLift planteado. El material está en las carpetas "Incrementalidad Marca" y "Incrementalidad Social", que todavía no he revisado.

## Hallazgos relevantes para nuestro objetivo
- La atribución estadística da pesos distintos al last click: según su comparativa, Google Ads baja de ~32 % (last click) a ~17–23 % según el método, y canales como Meta, Criteo, App o Demand Gen suben. Ese es el problema que queremos resolver, y hay un precedente numérico.
- Los modelos coinciden en la historia general pero no en el detalle por canal (consenso "bajo" en Google Ads, Orgánico, App y Criteo).

## Modelo in-house del equipo de marketing (solo como referencia)
La presentación `Comparativa_T2O_vs_Meridian_FINAL_v3.pptx` (junio 2026, "Equipo MKAN") compara el modelo de T2O con un modelo in-house que usa **Meridian**, ElasticNet, Shapley exacto y Markov. Este repo **no parte de ese modelo** ni pretende recrearlo: sirve como idea. Si el equipo de marketing comparte su código o documentación, se incorporará como referencia adicional.

## Notas de uso
- Las cifras de R² difieren entre documentos: anotar a qué modelo, periodo y KPI corresponde cada una antes de usarlas como referencia.
