# Plan de la versión 1

Estado: **borrador para validar** (11 dic 2026). Lo marcado como *decisión* necesita respuesta antes de empezar.

## Objetivo
Una primera versión de las tres piezas (modelo, experimentación, allocator), mejor que lo existente, con **criterios de evaluación definidos de antemano** para poder iterar con datos y no con impresiones.

## Mercado piloto
**España** (confirmado, 11 dic 2026): es donde hay más historia y donde existen ya los tres puntos de comparación (last click, T2O y el modelo del equipo de marketing).

## KPI
**Confirmado (11 dic 2026):** `nr_financiero` **total** del negocio en España como KPI principal, con las **reservas** (número) como lectura de contraste. Es la misma métrica que usan last click, T2O y el modelo de marketing, lo que permite comparar el reparto de crédito.
Por comprobar en datos: qué fecha lleva el NR (reserva o servicio), si el dato se corrige con retraso (cancelaciones) y cómo tratar orgánico, afiliados y retención (controles frente a otras variables de tratamiento).

## Pieza 1 · Modelo MMM
**Base:** Meridian detrás de nuestro adaptador (ver `arquitectura.md`), datos semanales (semana de lunes), desde enero de 2024.

**Mejoras sobre lo existente**
| Problema detectado | Mejora propuesta |
|---|---|
| Prior de ROI igual para todos los canales | Priors por canal, justificados y documentados; sensibilidad a los priors |
| Sin estacionalidad ni festivos explícitos | Controles de estacionalidad, festivos/eventos y búsquedas (demanda) |
| KPI mezclado (paid en last click frente a total) | KPI único y coherente: NR financiero total (ver sección KPI) |
| Contribución mayor que el KPI y baseline negativo | Chequeo automático de coherencia; si falla, el modelo no se acepta |
| 2 cadenas, sin diagnósticos | Más cadenas y reporte de R-hat y ESS |
| Solo ajuste sobre datos de entrenamiento | Validación con **holdout temporal** (últimas semanas) y estabilidad entre reajustes |
| Sin referencia no bayesiana | **Benchmark XGBoost** para comparar capacidad predictiva |

**Entregables:** extractor de datos desde BigQuery (contrato de datos), adaptador de Meridian, informe de diagnóstico y tablas de contribución, ROI y curvas de respuesta.

**Criterios de evaluación (a fijar con el equipo):** error fuera de muestra frente al benchmark, convergencia, coherencia (contribución ≤ KPI, baseline ≥ 0), estabilidad de ROI entre reajustes, plausibilidad de curvas y comparación del reparto de crédito frente al last click, T2O y el modelo de marketing.

## Pieza 2 · Experimentación
**Hipótesis inicial:** mover presupuesto de Google Ads hacia subcanales infravalorados por el last click (p. ej. Meta, Demand Gen, Criteo, App) y medir si cambian las ventas.

**Componentes**
1. **Registro de experimentos** (formato propio): hipótesis, canales, periodo, cambio de presupuesto, zonas, KPI y resultado con intervalo.
2. **Análisis de viabilidad:** potencia estadística y tamaño mínimo detectable con los datos reales.
3. **Lectura de resultados:** series sintéticas o Causal Impact para pre/post; test geográfico si se pueden desglosar las reservas por región (*pendiente de comprobar en datos*).
4. **Calibración:** cada resultado alimenta el modelo como prior o restricción, vía el adaptador.

**Límite:** con datos solo nacionales, los experimentos son temporales (más ruidosos) y hay que evitar solapes con campañas y estacionalidad.

## Pieza 3 · Budget allocator
**Entrada:** curvas de respuesta del modelo (con incertidumbre), presupuesto total, mínimos y máximos por canal.
**Método:** optimización con restricciones (`scipy`, varios puntos de partida), con escenarios de desviación frente al reparto base (±20 %, ±50 %, ±100 %, como en el trabajo previo).
**Salida:** reparto recomendado, resultado esperado con intervalo y comparación con el reparto actual.
**Evaluación:** retrospectiva (con datos pasados, ¿el reparto recomendado habría rendido más según el modelo?) y, sobre todo, contraste con los experimentos.
**Mejora sobre lo existente:** el "optimizador" actual reparte según el histórico ponderado por mROI sin maximizar nada.

## Orden de trabajo
1. **Datos:** contrato de datos, extractor y mapeo de canales. Aclarar `admin_dentsu` frente a `Admin_tableau` y validar cuadre con las referencias.
2. **Modelo:** baseline con Meridian, benchmark XGBoost y diagnósticos. Primera comparación de crédito por canal.
3. **Allocator:** sobre las curvas del paso 2, aunque el modelo aún no esté calibrado.
4. **Experimentación:** registro, viabilidad y diseño del primer experimento; ejecución en cuanto marketing lo apruebe.
5. **Calibración e iteración:** incorporar resultados de experimentos, reajustar y reevaluar.

## Decisiones pendientes
- Periodo de entrenamiento y holdout.
- Dónde se ejecuta (infraestructura en la nube).
- Desglose regional de reservas (para experimentos geográficos).
- Quién en marketing aprueba y ejecuta los experimentos.
