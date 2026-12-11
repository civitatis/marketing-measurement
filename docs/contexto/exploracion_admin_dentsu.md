# Exploración de `admin_dentsu` (España)

> **Origen:** consultas de solo lectura a `data-mart-370422.dbt__data_mart.admin_dentsu` el 11 dic 2026, vía `scripts/bq_safe.ps1` (3 consultas, ~9–10 MB cada una; quedan en `bq_audit.log` local).
> Lo que sigue son hechos medidos; las interpretaciones están marcadas como tales.

## Esquema
12 columnas: `date` (DATE), `channel`, `country`, `language`, `objective`, `impressions`, `clicks`, `cost`, `sales`, `profit`, `nr_financiero`, `overcharge`. Granularidad diaria, por canal × país × idioma × objetivo.

## Cobertura
- **España:** 1.076 días continuos, del 2024-01-01 al 2026-12-11 (el último día es parcial). 83 canales distintos.
- Otros países disponibles desde 2024-01-01: México, Italia, Argentina, Brasil, Colombia, Francia, EE. UU., Portugal y otros agregados (RoW, TTD…). España tiene con diferencia el mayor volumen (coste 37 M€, NR 50 M€ desde 2024).

## Estructura de España (desde 2024-01-01)
- **Muy concentrado:** Google Ads es ~72 % del coste (26,8 M€ de 37,1 M€); con Pmax Google, Bing Ads y App Google, los 4 primeros suman ~91 %.
- **Canales pequeños con poco crédito en last click:** TikTok (coste 299 k€, NR 3,9 k€), Demand Gen (301 k€; 35 k€), Programática (372 k€; 46 k€), META (274 k€; 51 k€), YouTube (180 k€; 6 k€). Juntos suponen unos 1,4 M€, ~4 % del coste.
- **Canales de inicio tardío:** Brand Incremental (desde 2026-01-01, coste 552 k€, NR 1,3 M€), Pmax Bing (desde 2025-01-21), App TikTok (desde 2025-07-10), ChatGPT Paid (desde 2026-10-29, solo 44 días).
- **Canales con NR y sin coste:** CRM y retención son los mayores (Trans_Email 3,65 M€, MA_Email 1,22 M€, Transactional 1,0 M€, OS_Email 0,66 M€, notificaciones push, etc.). Orgánico y afiliados apenas aparecen aquí (valores nulos o muy bajos).
- **Nombres sucios:** hay duplicados por tildes y mayúsculas (p. ej. `Programatica` y `Programática`), y canales de prueba (`Test_CRM`, `Prueba`).

## Lo que implica (interpretación)
1. **`admin_dentsu` no contiene el NR total del negocio.** Tiene paid y CRM; el tráfico orgánico y los afiliados parecen venir de `data-initiative.data.metricas_reservas_canales`, como hacía el modelo in-house. Para usar NR total como KPI hará falta esa tabla.
2. **Identificabilidad:** con ~91 % del gasto en 4 canales y los canales pequeños con poca variación, un MMM observacional difícilmente los separará. Es un argumento fuerte para los experimentos.
3. **Brand Incremental:** el modelo in-house lo excluía. Es una decisión a tomar, porque su NR es alto frente a su coste.
4. **Ventanas:** los canales de inicio tardío limitan el histórico útil.

## Bloqueos y preguntas abiertas
- Sin permiso (acceso denegado) sobre `data-initiative.Dentsu_campaign_data` (`Admin_tableau`) ni sobre `data-initiative.data` (`metricas_reservas_canales`). La cuenta del script solo llega a `data-mart-370422`.
- La columna `date` ¿es fecha de reserva o de servicio? Sin determinar.
- ¿Cuánto se corrige el NR con retraso (cancelaciones)? Sin medir.
- La salida de consola muestra mal las tildes (codificación del terminal); los datos en sí no se han alterado.
