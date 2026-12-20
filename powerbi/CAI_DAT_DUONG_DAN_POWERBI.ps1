$ErrorActionPreference = 'Stop'
$csv = Join-Path $PSScriptRoot '03_powerbi_bookings.csv'
if (!(Test-Path $csv)) { throw 'Missing 03_powerbi_bookings.csv. Run notebook 03 first.' }
$modelFile = Join-Path $PSScriptRoot 'Hotel_Phan3.SemanticModel\model.bim'
$model = Get-Content -LiteralPath $modelFile -Raw -Encoding UTF8 | ConvertFrom-Json
$param = $model.model.expressions | Where-Object { $_.name -eq 'BookingCsvPath' }
$param.expression = '"' + (Get-Item -LiteralPath $csv).FullName.Replace('"','""') + '" meta [IsParameterQuery=true, Type="Text", IsParameterQueryRequired=true]'
$json = $model | ConvertTo-Json -Depth 100
[System.IO.File]::WriteAllText($modelFile, $json, (New-Object System.Text.UTF8Encoding($false)))
Write-Host 'CSV path configured. Open Hotel_Phan3.pbip in Power BI Desktop, Refresh, then Save As PBIX.'
