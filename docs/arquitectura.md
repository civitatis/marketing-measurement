# Arquitectura

Estado: borrador de decisiones (diciembre 2026). Lo marcado como **abierto** no está decidido.

## Principio
El motor de MMM debe poder cambiarse sin tocar el resto. Ningún módulo salvo el adaptador del motor conoce Meridian (ni ninguna otra librería de MMM).

## Piezas y contratos
```
BigQuery ──> [datos] ──contrato de datos──> [adaptador de motor] ──> [modelo MMM]
                                                   │
                       calibración <───────── [experimentación]
                                                   │
                         curvas de respuesta + contribuciones
                                                   │
                                           [budget allocator] ──> recomendación de reparto
```

1. **Contrato de datos (propio).** Un esquema único: fecha, mercado, (región, si hay), KPI, inversión por canal, variables de control. Se construye desde BigQuery. Incluye siempre la columna de mercado, aunque hoy se modele cada país por separado.
2. **Interfaz de motor (propia).** `fit(datos, calibración)` y dos salidas neutras:
   - contribución por canal,
   - curvas de respuesta (inversión → resultado incremental, con incertidumbre).
3. **Adaptadores.** Uno por motor. El primero será el de Meridian. Cambiar de motor = escribir otro adaptador.
4. **Experimentación.** Los resultados se guardan en un formato propio (canal, periodo, zonas, efecto estimado e intervalo). Cada adaptador los traduce a priors o restricciones.
5. **Allocator.** Lee solo curvas de respuesta, nunca el modelo. Funciona igual con cualquier motor.

## Decisiones tomadas
- **Lenguaje:** Python.
- **Motor inicial:** Meridian, detrás del adaptador.
- **Benchmark:** XGBoost, para validar la capacidad predictiva del MMM. Un híbrido o un motor propio se decidirá cuando se vea qué le falta a Meridian con nuestros datos.
- **Granularidad de modelado:** un modelo por mercado (ES, BR, MX), como en el trabajo previo. Revisable.
- **Mantenimiento:** el equipo es de perfil de datos clásico, no bayesiano. Por eso hay que automatizar los diagnósticos y presentar resultados en términos de negocio.

## Abierto
- Infraestructura de ejecución en la nube (qué servicio de GCP, si hace falta GPU).
- Variable objetivo (revenue, `nr_financiero` o reservas) y granularidad temporal (semanal o diaria).
- Si las reservas pueden desglosarse por región dentro de cada país (útil para Meridian y para experimentos geográficos).
- Requisitos de datos exactos del motor: leer su documentación vigente antes de fijar el contrato de datos.
