# Arata ce fisiere lipsesc din evidenta componentelor Windows (cauza erorii 0x800F0831).
# Doar citire, nu schimba nimic.
# Utilizare: deschide Terminal (Admin) in folderul repo-ului, apoi:
#   powershell -ExecutionPolicy Bypass -File .\scripts\diagnostic-actualizari.ps1 [-Lista fisier.txt]
param([string]$Lista)

$cheie = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Component Based Servicing\Packages'
$folder = Join-Path $env:windir 'servicing\Packages'
$stari = @{ 0 = 'absent'; 32 = 'rezolvat, neinstalat'; 64 = 'pregatit'; 80 = 'inlocuit'; 112 = 'instalat' }

$pachete = @(Get-ChildItem $cheie -ErrorAction Stop)
$prezente = New-Object 'System.Collections.Generic.HashSet[string]' ([StringComparer]::OrdinalIgnoreCase)
Get-ChildItem -LiteralPath $folder -File -ErrorAction Stop | ForEach-Object { [void]$prezente.Add($_.Name) }

$lipsa = @($pachete | Where-Object {
        -not $prezente.Contains("$($_.PSChildName).mum") -or -not $prezente.Contains("$($_.PSChildName).cat")
    } | ForEach-Object {
        $stare = [int]$_.GetValue('CurrentState')
        [pscustomobject]@{
            Nume     = $_.PSChildName
            Versiune = ($_.PSChildName -split '~')[-1]
            Stare    = if ($stari.ContainsKey($stare)) { $stari[$stare] } else { "$stare" }
        }
    })

Write-Host "Pachete inregistrate: $($pachete.Count)"
Write-Host "Cu fisiere lipsa:     $($lipsa.Count)"
if (-not $lipsa.Count) { Write-Host 'Evidenta este completa.' -ForegroundColor Green; exit 0 }

# De la 26H2, Windows tine descrierile pachetelor noi intr-o arhiva (servicing\MumX), nu ca fisiere separate.
# Atunci lipsa fisierelor nu inseamna defect: se verifica prin citirea unui esantion chiar de catre Windows.
if (Get-ChildItem -Path (Join-Path $env:windir 'servicing\MumX') -Filter '*.mumx.esd' -File -ErrorAction SilentlyContinue) {
    $esantion = @($lipsa | Get-Random -Count ([math]::Min(12, $lipsa.Count)))
    $necitite = @($esantion | Where-Object {
            try { $null = Get-WindowsPackage -Online -PackageName $_.Nume -ErrorAction Stop; $false } catch { $true }
        })
    Write-Host "Format nou (MumX): Windows a citit $($esantion.Count - $necitite.Count) din $($esantion.Count) pachete verificate prin sondaj."
    if (-not $necitite.Count) {
        Write-Host 'Fara semne de defect. Verificarea completa: DISM /Online /Cleanup-Image /ScanHealth' -ForegroundColor Green
        exit 0
    }
    $necitite | ForEach-Object { Write-Host "  necitit: $($_.Nume)" -ForegroundColor Yellow }
}

$lipsa | Group-Object Versiune, Stare | Sort-Object Count -Descending | Format-Table Count, Name -AutoSize
$lcu = @($lipsa | Where-Object Nume -like 'Package_for_RollupFix*')
if ($lcu.Count) {
    Write-Host 'Actualizari cumulative ramase neterminate (cauta-le numarul KB dupa versiune):' -ForegroundColor Yellow
    $lcu | ForEach-Object { Write-Host "  $($_.Versiune)" }
}
if ($Lista) {
    $lipsa.Nume | Set-Content -LiteralPath $Lista -Encoding utf8
    Write-Host "Lista completa: $Lista"
}
exit 1
