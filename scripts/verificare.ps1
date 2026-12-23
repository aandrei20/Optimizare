# Verificare rapida a laptopului. Doar citire, nu schimba nimic.
# Utilizare: deschide Terminal (Admin) in folderul repo-ului, apoi:
#   powershell -ExecutionPolicy Bypass -File .\scripts\verificare.ps1
# Fara drepturi de administrator, unele randuri apar ca "necunoscut".

$ErrorActionPreference = 'SilentlyContinue'
$script:Probleme = 0

function Write-Check([string]$Stare, [string]$Nume, [string]$Detalii) {
    if ($Stare -eq 'PROBLEMA') { $script:Probleme++ }
    $culoare = switch ($Stare) { 'OK' { 'Green' } 'PROBLEMA' { 'Red' } default { 'Yellow' } }
    Write-Host ('{0,-10} {1,-24} {2}' -f $Stare, $Nume, $Detalii) -ForegroundColor $culoare
}

# --- Actualizari Windows ---
$v = Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion'
$cautare = (New-Object -ComObject Microsoft.Update.Session).CreateUpdateSearcher()
$sistem = @($cautare.QueryHistory(0, $cautare.GetTotalHistoryCount()) | Where-Object {
        $_.Title -match '\(2\d{4}\.\d+\)|Windows 11, version|Cumulative Update for Windows' -and $_.Title -notmatch '\.NET'
    })
# Data reala a ultimei actualizari cumulative instalate, din lista de pachete (stare 112 = instalat)
$cbs = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Component Based Servicing'
$ultima = Get-ChildItem "$cbs\Packages" | Where-Object { $_.PSChildName -like 'Package_for_RollupFix*' -and $_.GetValue('CurrentState') -eq 112 } | ForEach-Object {
    $sus = [int64]$_.GetValue('InstallTimeHigh') -band 4294967295
    $jos = [int64]$_.GetValue('InstallTimeLow') -band 4294967295
    [datetime]::FromFileTime(($sus -shl 32) -bor $jos)
} | Sort-Object | Select-Object -Last 1
$versiune = "$($v.DisplayVersion) $($v.CurrentBuild).$($v.UBR)"
if ($ultima) {
    $zile = [int]((Get-Date) - $ultima).TotalDays
    $stare = if ($zile -gt 60) { 'PROBLEMA' } else { 'OK' }
    Write-Check $stare 'Actualizari Windows' "$versiune, ultima actualizare lunara: $($ultima.ToString('yyyy-MM-dd')) ($zile zile)"
}
else { Write-Check 'ATENTIE' 'Actualizari Windows' "$versiune, data ultimei actualizari: necunoscut" }

$esecuri = @($sistem | Where-Object { $_.ResultCode -in 4, 5 -and $_.Date -gt (Get-Date).AddDays(-60) })
$stare = if ($esecuri.Count) { 'ATENTIE' } else { 'OK' }
Write-Check $stare 'Actualizari esuate' "$($esecuri.Count) in ultimele 60 de zile"

$depozit = "$((Repair-WindowsImage -Online -CheckHealth).ImageHealthState)"
if (-not $depozit) { Write-Check 'ATENTIE' 'Fisiere de actualizare' 'necunoscut (cere administrator)' }
else { Write-Check $(if ($depozit -eq 'Healthy') { 'OK' } else { 'PROBLEMA' }) 'Fisiere de actualizare' $depozit }

$restart = (Test-Path "$cbs\RebootPending") -or (Test-Path 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update\RebootRequired')
Write-Check $(if ($restart) { 'ATENTIE' } else { 'OK' }) 'Repornire in asteptare' $(if ($restart) { 'da' } else { 'nu' })

# --- Performanta: starea efectiva, nu doar planul ales ---
Add-Type -Namespace Verificare -Name Putere -MemberDefinition '[DllImport("powrprof.dll")] public static extern uint PowerGetEffectiveOverlayScheme(out System.Guid g);'
$g = [guid]::Empty
$null = [Verificare.Putere]::PowerGetEffectiveOverlayScheme([ref]$g)
$mod = switch ("$g") {
    'ded574b5-45a0-4f42-8737-46345c09c238' { 'performanta maxima' }
    '961cc777-2547-4f9d-8174-7d86181b8a7a' { 'eficienta maxima (procesor limitat)' }
    '00000000-0000-0000-0000-000000000000' { 'echilibrat' }
    default { "$g" }
}
Write-Check $(if ($mod -like 'performanta*') { 'OK' } else { 'ATENTIE' }) 'Mod de energie efectiv' $mod

$economizor = (Get-ItemProperty 'HKLM:\SYSTEM\CurrentControlSet\Control\Power').EnergySaverState
if ($economizor -eq 1) { Write-Check 'PROBLEMA' 'Economizor Windows' 'pornit, limiteaza procesorul' }
else { Write-Check 'OK' 'Economizor Windows' 'oprit' }

$lenovo = Get-CimInstance -Namespace root\wmi -ClassName LENOVO_GAMEZONE_DATA | Invoke-CimMethod -MethodName GetSmartFanMode
if ($lenovo) {
    $nume = @{ 1 = 'Quiet'; 2 = 'Balance'; 3 = 'Performance' }[[int]$lenovo.Data]
    Write-Check $(if ($lenovo.Data -eq 3) { 'OK' } else { 'ATENTIE' }) 'Mod Lenovo (Fn+Q)' $nume
}

$os = Get-CimInstance Win32_OperatingSystem
$total = $os.TotalVisibleMemorySize / 1MB
$liber = $os.FreePhysicalMemory / 1MB
Write-Check $(if ($liber / $total -lt 0.12) { 'ATENTIE' } else { 'OK' }) 'Memorie RAM' ('{0:N1} GB liberi din {1:N1}' -f $liber, $total)

# --- Aplicatii care pornesc singure ---
$aprobat = 'Software\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved'
$pornite = @()
$surse = @(
    @('HKCU:\Software\Microsoft\Windows\CurrentVersion\Run', "HKCU:\$aprobat\Run"),
    @('HKLM:\Software\Microsoft\Windows\CurrentVersion\Run', "HKLM:\$aprobat\Run"),
    @('HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Run', "HKLM:\$aprobat\Run32")
)
foreach ($s in $surse) {
    $chei = Get-Item $s[0]; $stari = Get-Item $s[1]
    if (-not $chei) { continue }
    foreach ($n in $chei.GetValueNames()) {
        $b = if ($stari) { $stari.GetValue($n) }
        if (-not ($b -and ($b[0] -band 1))) { $pornite += $n }
    }
}
foreach ($s in @(@($env:APPDATA, 'HKCU:'), @($env:ProgramData, 'HKLM:'))) {
    $stari = Get-Item "$($s[1])\$aprobat\StartupFolder"
    Get-ChildItem "$($s[0])\Microsoft\Windows\Start Menu\Programs\Startup" -File | Where-Object Name -ne 'desktop.ini' | ForEach-Object {
        $b = if ($stari) { $stari.GetValue($_.Name) }
        if (-not ($b -and ($b[0] -band 1))) { $pornite += $_.Name }
    }
}
Get-ChildItem 'HKCU:\Software\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppModel\SystemAppData' | ForEach-Object {
    $pachet = $_.PSChildName
    Get-ChildItem $_.PSPath | Where-Object { $_.GetValue('State') -in 2, 4 } | ForEach-Object { $pornite += $pachet }
}
Write-Check $(if ($pornite.Count) { 'ATENTIE' } else { 'OK' }) 'Aplicatii la pornire' "$($pornite.Count) $($pornite -join ', ')"

# --- Securitate ---
$def = Get-MpComputerStatus
Write-Check $(if ($def.RealTimeProtectionEnabled) { 'OK' } else { 'PROBLEMA' }) 'Antivirus' "protectie in timp real: $($def.RealTimeProtectionEnabled), semnaturi vechi de $($def.AntivirusSignatureAge) zile"
# Pe un laptop administrat de o organizatie (Intune), butonul din Windows Security este blocat.
$administrat = (Get-Item 'HKLM:\SOFTWARE\Policies\Microsoft\Windows Defender\Policy Manager').ValueCount -gt 0
if ($def.IsTamperProtected) { Write-Check 'OK' 'Tamper Protection' 'pornit' }
elseif ($administrat) { Write-Check 'ATENTIE' 'Tamper Protection' 'oprit; setare controlata de organizatie, nu se poate schimba local' }
else { Write-Check 'PROBLEMA' 'Tamper Protection' 'oprit; se porneste din Windows Security' }
$fw = @(Get-NetFirewallProfile | Where-Object { "$($_.Enabled)" -ne 'True' })
Write-Check $(if ($fw.Count) { 'PROBLEMA' } else { 'OK' }) 'Firewall' $(if ($fw.Count) { "oprit pe: $($fw.Name -join ', ')" } else { 'pornit pe toate profilurile' })
$bl = Get-BitLockerVolume -MountPoint C:
if ($bl) { Write-Check $(if ("$($bl.ProtectionStatus)" -eq 'On') { 'OK' } else { 'ATENTIE' }) 'BitLocker' "$($bl.ProtectionStatus)" }

# --- Stocare si stabilitate ---
$c = Get-Volume -DriveLetter C
$procent = 100 * $c.SizeRemaining / $c.Size
Write-Check $(if ($procent -lt 10) { 'PROBLEMA' } elseif ($procent -lt 20) { 'ATENTIE' } else { 'OK' }) 'Spatiu pe C:' ('{0:N0} GB liberi din {1:N0} ({2:N0}%)' -f ($c.SizeRemaining / 1GB), ($c.Size / 1GB), $procent)
$rele = @(Get-PhysicalDisk | Where-Object HealthStatus -ne 'Healthy')
Write-Check $(if ($rele.Count) { 'PROBLEMA' } else { 'OK' }) 'Sanatate disc' $(if ($rele.Count) { $rele.FriendlyName -join ', ' } else { 'bun' })
$opriri = @(Get-WinEvent -FilterHashtable @{ LogName = 'System'; ProviderName = 'Microsoft-Windows-Kernel-Power'; Id = 41; StartTime = (Get-Date).AddDays(-30) })
Write-Check $(if ($opriri.Count -gt 2) { 'PROBLEMA' } elseif ($opriri.Count) { 'ATENTIE' } else { 'OK' }) 'Opriri neasteptate' "$($opriri.Count) in ultimele 30 de zile"

Write-Host ''
Write-Host "Probleme gasite: $script:Probleme"
