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

## Reglas BigQuery (proyecto `data-mart-370422`)
- Solo ejecutar BigQuery con: `powershell -ExecutionPolicy Bypass -File ./scripts/bq_safe.ps1 -Sql "QUERY"`. Nunca usar `bq` ni `gcloud` directamente. El script usa las credenciales ya configuradas en la máquina; nunca leer ni tocar credenciales.
- Solo lectura: únicamente `SELECT` o `WITH`. Nunca DDL/DML, ni crear tablas, vistas o exports.
- Prohibido `SELECT *`: indicar columnas y filtrar siempre por fecha o partición.
- Menos de 3 GB: se lanza sola. Con 3 GB o más: parar y pedir autorización explícita a Paula (`-Autorizado` sube el tope a 5 GB solo para esa query; con 5 GB o más se para siempre).
- Máximo 10 queries por tarea; si hace falta más, preguntar. Máximo 100 filas de salida.
- Solo datos agregados: nada de emails, nombres ni IDs de cliente a nivel fila.
- Tras cada query, informar de qué se lanzó, bytes procesados y resultado clave. Cada query queda en `bq_audit.log` (no versionado).
- Si hay error de permisos, no buscar rodeos ni pedir más permisos: avisar a Paula.
- Si un resultado no cuadra con la referencia, decirlo antes de seguir.

## Arquitectura y stack
- Python. Motor inicial de MMM: **Meridian**, siempre detrás de un adaptador propio; el resto del código no debe depender de él. XGBoost como benchmark.
- El allocator solo lee curvas de respuesta; los experimentos se guardan en formato propio. Detalle y decisiones abiertas en @docs/arquitectura.md.
- Antes de escribir código que use Meridian, leer su documentación vigente: no asumir su API de memoria.
- El equipo mantenedor es de perfil de datos clásico: priorizar claridad, diagnósticos automáticos y resultados en términos de negocio.

## Estructura
<!-- Completar cuando se defina. Previsto: una carpeta por pieza (mmm/, experimentacion/, allocator/) y docs/ para la documentación heredada de la empresa externa. -->

## Trabajo previo de la empresa externa
- Es un **prototipo de referencia**, no la base del código: el modelo, el experimentador y el allocator serán nuevos e innovaremos sobre ello.
- El equipo de marketing tiene un modelo in-house propio (basado en Meridian). Tampoco es la base de este repo: es una idea más de referencia, y solo se usará si lo comparten.
- Lo que sí debe **coincidir** son las fuentes de datos a las que se conectaba, para poder comparar resultados.
- Los documentos originales viven en el Drive compartido del equipo, **no en este repo**. En el repo solo se versionan resúmenes propios en `docs/contexto/` (ver `docs/contexto/README.md`).
- Nunca enlazar desde este fichero a rutas que solo existan en el equipo de una persona. Las copias locales de originales van en `docs/externo/`, que está en `.gitignore`.
- No copiar documentos de la empresa externa al repo ni citarlos extensamente: resumir con palabras propias e indicar el documento de origen.

## Contexto
@docs/contexto/README.md
