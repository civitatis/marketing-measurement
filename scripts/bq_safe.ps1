param(
  [Parameter(Mandatory=$true)][string]$Sql,
  # Solo con autorización explícita de Paula para esa query concreta: sube el tope de 3 GB a 5 GB
  [switch]$Autorizado
)

$env:CLOUDSDK_ACTIVE_CONFIG_NAME = "marketing-measurement"

$Project   = "data-mart-370422"
$Limit     = 3000000000
$LimitAuth = 5000000000

# Solo lectura: solo SELECT/WITH, sin DDL/DML y sin SELECT *
if ($Sql -notmatch '^\s*(select|with)\b') { Write-Output "BLOQUEADA: solo SELECT"; exit 2 }
if ($Sql -match '\b(insert|update|delete|merge|drop|create|alter|truncate|export|call|grant|load)\b') { Write-Output "BLOQUEADA: palabra DDL/DML"; exit 2 }
if ($Sql -match 'select\s+\*') { Write-Output "BLOQUEADA: SELECT *, indica columnas"; exit 2 }

# Dry run: estima bytes antes de ejecutar
$dry = bq query --project_id=$Project --use_legacy_sql=false --dry_run $Sql 2>&1 | Out-String
if ($dry -notmatch 'process (?:upper bound of )?(\d+) bytes') { Write-Output "ERROR en dry run: $dry"; exit 1 }
$bytes = [int64]$Matches[1]
Write-Output "Bytes estimados: $bytes"
if ($Autorizado) {
  if ($bytes -ge $LimitAuth) { Write-Output "PARADA: >= 5 GB, fuera del tope incluso con autorización"; exit 3 }
  $Cap = $LimitAuth
  Write-Output "Ejecución AUTORIZADA (tope 5 GB)"
} else {
  if ($bytes -ge $Limit) { Write-Output "PARADA: >= 3 GB, requiere autorización explícita"; exit 3 }
  $Cap = $Limit
}

# Ejecución con tope duro (3 GB, o 5 GB si está autorizada)
bq query --project_id=$Project --use_legacy_sql=false --maximum_bytes_billed=$Cap --max_rows=100 --format=pretty $Sql
$tag = if ($Autorizado) { " | AUTORIZADA" } else { "" }
Add-Content "$PSScriptRoot\..\bq_audit.log" "$(Get-Date -Format s) | $bytes bytes$tag | $Sql"
