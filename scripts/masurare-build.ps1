# Cronometreaza un build de mai multe ori si noteaza frecventa procesorului.
# Foloseste o COPIE a proiectului, nu originalul: folderul de build e sters inainte de fiecare rulare.
# Utilizare: powershell -ExecutionPolicy Bypass -File .\scripts\masurare-build.ps1 -Proiect D:\test\copie -Eticheta inainte
param(
    [Parameter(Mandatory)][string]$Proiect,
    [Parameter(Mandatory)][string]$Eticheta,
    [string]$Comanda = 'npm run build',
    [string]$FolderBuild = '.next',
    [int]$Rulari = 3
)

$Proiect = (Resolve-Path -LiteralPath $Proiect -ErrorAction Stop).Path
if (-not (Test-Path -LiteralPath (Join-Path $Proiect 'package.json'))) { throw "Nu gasesc package.json in $Proiect" }
if ($FolderBuild -notmatch '^[\w.-]+$' -or $FolderBuild -match '^\.+$') { throw 'FolderBuild trebuie sa fie un nume simplu, de exemplu .next sau dist' }

$dir = Join-Path $PSScriptRoot 'rezultate'
New-Item -ItemType Directory -Force $dir | Out-Null
$baza = (Get-CimInstance Win32_Processor | Select-Object -First 1).MaxClockSpeed / 1000
$toate = @()

for ($i = 1; $i -le $Rulari; $i++) {
    $iesire = Join-Path $Proiect $FolderBuild
    if (Test-Path -LiteralPath $iesire) { Remove-Item -LiteralPath $iesire -Recurse -Force }
    $jurnal = Join-Path $dir "build-$Eticheta-$i.log"
    $perf = @()

    $p = Start-Process cmd.exe -ArgumentList "/c $Comanda > `"$jurnal`" 2>&1" -WorkingDirectory $Proiect -WindowStyle Hidden -PassThru
    $null = $p.Handle
    while (-not $p.HasExited) {
        $perf += (Get-Counter '\Processor Information(_Total)\% Processor Performance').CounterSamples[0].CookedValue
        $null = $p.WaitForExit(500)
    }

    $r = [pscustomobject][ordered]@{
        rulare   = $i
        cod      = $p.ExitCode
        secunde  = [math]::Round(($p.ExitTime - $p.StartTime).TotalSeconds, 1)
        mediuGHz = [math]::Round($baza * ($perf | Measure-Object -Average).Average / 100, 2)
        maximGHz = [math]::Round($baza * ($perf | Measure-Object -Maximum).Maximum / 100, 2)
    }
    $toate += $r
    "rularea $($r.rulare): $($r.secunde) s | mediu $($r.mediuGHz) GHz | maxim $($r.maximGHz) GHz | cod $($r.cod)"
    if ($p.ExitCode -ne 0) { "BUILD ESUAT, vezi $jurnal"; exit 1 }
}

$sortate = @($toate.secunde | Sort-Object)
$mediana = $sortate[[math]::Floor(($sortate.Count - 1) / 2)]
"mediana: $mediana s"
ConvertTo-Json @($toate) | Out-File (Join-Path $dir "build-$Eticheta.json") -Encoding utf8
