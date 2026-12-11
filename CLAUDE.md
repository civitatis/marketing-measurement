# marketing-measurement (Civitatis)

Repo: https://github.com/civitatis/marketing-measurement

## Propósito
Evolucionar la medición de marketing de Civitatis desde un modelo de atribución **last click** a un enfoque basado en **Marketing Mix Modelling (MMM)**, y usarlo para decidir mejor cómo repartir la inversión.

**Problema de partida:** el last click premia en exceso a Google Ads y infravalora subcanales que impulsan la venta pero no la cierran de forma directa. El objetivo es medir su contribución incremental real.

**Contexto:** el proyecto se ha trabajado hasta ahora con una empresa externa y se está pasando a in-house. Parte del repo consistirá en absorber, entender y reproducir esa documentación y esos modelos.

## Las 3 piezas
1. **Modelo MMM**
   - Conectado a nuestras fuentes de inversión y, si hace falta, a las plataformas publicitarias.
   - Estima la contribución de cada canal/subcanal a las ventas (revenue y/o reservas).
2. **Módulo de experimentación**
   - Permite lanzar experimentos que son cambios en la distribución del presupuesto de marketing.
   - Incluye una variable de experimento que se pueda ir variando (x, y…) para ver cómo reaccionan revenue y ventas.
   - Sirve para validar si un cambio mejora las ventas y si el experimento correlaciona con más o menos ventas; también para calibrar el MMM con evidencia causal.
3. **Budget allocator óptimo**
   - Salida final: recomendación de reparto óptimo del presupuesto de inversión de marketing, a partir del MMM y los resultados de experimentos.

## Reglas generales
- Responder en español.
- Nunca leer, mostrar ni repetir credenciales ni nada de `.secrets/` ni ficheros `.env`.
- Antes de ejecutar nada que escriba fuera del repo o acceda a datos de producción, confirmar con el usuario.
- No hacer commit ni push sin que se pida explícitamente.
- Distinguir siempre correlación de causalidad al interpretar resultados; no presentar una contribución del MMM como causal si no está respaldada por un experimento.
- Si un resultado no cuadra con la referencia (p. ej. el last click actual o las cifras de negocio), decirlo antes de seguir.
- No inventar datos, parámetros ni supuestos del modelo: si falta información, preguntar.

## Estructura
<!-- Completar cuando se defina. Previsto: una carpeta por pieza (mmm/, experimentacion/, allocator/) y docs/ para la documentación heredada de la empresa externa. -->

## Contexto
<!-- Pendiente de recibir la documentación de la empresa externa. Enlazar aquí con @docs/... cuando esté en el repo. -->
