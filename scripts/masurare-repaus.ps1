# Masoara laptopul in repaus, circa 30 de secunde. Doar citire.
# Ruleaza-l inainte si dupa optimizare, cu aceleasi aplicatii deschise, altfel comparatia nu e corecta.
# Utilizare: powershell -ExecutionPolicy Bypass -File .\scripts\masurare-repaus.ps1 -Eticheta inainte
param([Parameter(Mandatory)][string]$Eticheta)

$dir = Join-Path $PSScriptRoot 'rezultate'
New-Item -ItemType Directory -Force $dir | Out-Null

$contoare = '\Processor Information(_Total)\% Processor Time', '\Memory\Available MBytes', '\PhysicalDisk(_Total)\% Idle Time'
$probe = Get-Counter -Counter $contoare -SampleInterval 2 -MaxSamples 15

function Get-Medie([string]$Tipar) {
    $valori = $probe | ForEach-Object { $_.CounterSamples | Where-Object Path -like $Tipar | Select-Object -ExpandProperty CookedValue }
    [math]::Round(($valori | Measure-Object -Average).Average, 1)
}

$os = Get-CimInstance Win32_OperatingSystem
$baterie = Get-CimInstance -Namespace root\wmi -ClassName BatteryStatus -ErrorAction SilentlyContinue | Select-Object -First 1
$rezultat = [ordered]@{
    eticheta     = $Eticheta
    data         = (Get-Date).ToString('s')
    laPriza      = if ($baterie) { [bool]$baterie.PowerOnline } else { 'necunoscut' }
    procesorPct  = Get-Medie '*processor time'
    ramFolositGB = [math]::Round($os.TotalVisibleMemorySize / 1MB - (Get-Medie '*available mbytes') / 1024, 2)
    ramTotalGB   = [math]::Round($os.TotalVisibleMemorySize / 1MB, 2)
    discLiberPct = Get-Medie '*idle time'
    procese      = @(Get-Process).Count
    spatiuGB     = [math]::Round((Get-Volume -DriveLetter C).SizeRemaining / 1GB, 1)
    orePornit    = [math]::Round(((Get-Date) - $os.LastBootUpTime).TotalHours, 1)
}
$rezultat | ConvertTo-Json | Out-File (Join-Path $dir "repaus-$Eticheta.json") -Encoding utf8
$rezultat.GetEnumerator() | ForEach-Object { "$($_.Key): $($_.Value)" }
