# Raport: prima rulare, 22-24 decembrie 2026

Ce s-a schimbat pe laptop, cu măsurători, eșecuri și ce a rămas de făcut. Lista completă, înainte și după, e în [MODIFICARI.md](MODIFICARI.md).

**Laptop:** Lenovo LOQ 15ARP9, Ryzen 7 7435HS (8 nuclee), RTX 4050 6 GB, un singur modul RAM de 12 GB, SSD de 512 GB, Windows 11 Pro (25H2 la început, 26H2 la final).

## Rezultate

| Măsurătoare | Înainte | După |
|---|---|---|
| Build Next.js la priză (mediana din 3) | 16,4 s | 9,0 s |
| Build Next.js pe baterie (mediana din 3) | 15,8 s | 9,6 s |
| Frecvența maximă în build, la priză | 2,47 GHz | 4,22 GHz |
| Frecvența maximă pe un nucleu | nemăsurată | 4,49 GHz |
| RAM folosit în repaus, la priză | 7,5 GB | 4,7 GB |
| Aplicații care pornesc singure | 7 | 0 |
| Spațiu liber pe disc | 98 GB | 152 GB |
| Versiunea Windows | 26200.7171 (blocată) | 26300.10251 |

Comparația nu e perfectă: la măsurătorile inițiale erau deschise mai multe aplicații, iar între timp s-au schimbat Node și driverele. Efectul setărilor de energie, izolat, cu aceleași aplicații: 16,4 s → 12,7 s la priză.

**Cauza principală a lentorii:** economizorul Windows era pornit permanent, inclusiv la priză, și ținea procesorul la circa 2,5 GHz.

**Verificat din nou pe 26H2 (24 decembrie):** 4,44 GHz pe un nucleu, circa 4,15 GHz cu toate nucleele încărcate. După ultima repornire: 4,7 GB RAM folosiți, 49 s până la pornirea completă, 0 aplicații pornite singure, 0 opriri neașteptate. Build-ul nu a fost repetat pe 26H2.

## Ce s-a făcut

**Performanță**
- Economizorul Windows oprit; modul „Best performance” la priză și pe baterie; modul Lenovo Performance.
- Wi-Fi fără economie de energie pe baterie.
- Captura de jocuri din Windows (Game DVR) oprită.

**Pornire**
- Nicio aplicație nu mai pornește singură. Au rămas driverele, serviciile de securitate și cele de actualizare.
- Scoase intrările rămase de la programe dezinstalate.

**Spațiu**
- Circa 18 GB de resturi șterse pe 23 decembrie: instalatori vechi, cache-uri și foldere ale programelor dezinstalate.
- Pe 23 decembrie după-amiaza: modele AI locale, unelte AI pentru muzică, SteamVR, Gemini și 7 programe nefolosite, la cerere. Apoi resturi de la programe dezinstalate și 109 reguli de firewall către programe care nu mai există.
- Pe 24 decembrie: OneDrive scos complet, cu fișierele unice păstrate separat, și Coșul de gunoi golit după salvarea proiectelor nepublicate.
- Cache-urile `uv` și `npm` și fișierele temporare vechi, golite pe 22 decembrie.
- 15 duplicate din Downloads mutate în Coșul de gunoi, după compararea conținutului.

**Actualizări**
- Driver NVIDIA, drivere Lenovo și Logitech, prin Windows Update.
- Chrome, Git, Java, Node 26 LTS, Python 3.14, .NET SDK 10, 7-Zip, WinRAR, GitHub CLI, cloudflared, Tailscale, uv, FFmpeg, Telegram și bibliotecile Visual C++.
- **Windows 11 26H2**, fără reinstalare (vezi mai jos).
- Visual Studio 2022, Build Tools 2026, WSL, LTspice, Python Launcher, IntelliJ IDEA, Miniconda și firmware-ul bateriei. BIOS-ul e la ultima versiune Lenovo (PQCN32WW).

**Securitate**
- Scanare Defender completă: 0 amenințări.
- Eliminată o extensie Chrome care imita „Dark Reader” (litera „С” din nume era chirilică).
- Scoase două excluderi Defender către foldere care nu mai existau.

**Firmware**
- Firmware-ul bateriei, 256.7 → 256.9, confirmat după repornire. Modul Lenovo a trecut atunci pe Balance și a fost repus pe Performance.

**Protecție:** puncte de restaurare create pe parcurs, ultimul după instalarea 26H2. Windows le șterge pe cele vechi când se umple spațiul rezervat, deci verifică dacă mai există înainte să te bazezi pe ele. Copiile setărilor și jurnalul de lucru au fost șterse la final, la cerere.

## Actualizările Windows, reparate

Actualizările lunare erau blocate din 22 decembrie 2025. Au fost două cauze:

1. **`0x800F0831`:** lipseau fișierele de descriere a 710 pachete, rămase de la o actualizare instalată pe jumătate. Au fost luate din pachetul oficial Microsoft.
2. **`0x800F081F`:** lipseau 488 de componente originale, de limbă și opționale. Au fost luate din kitul oficial Microsoft „Languages and Optional Features” și puse în folderul actualizării, între descărcare și instalare.

26H2 s-a instalat la a cincea încercare. După repornire, scanarea completă DISM a găsit 0 defecte.

## Opririle neașteptate

11 în 30 de zile. Laptopul era oprit din buton, ținut apăsat. Acum o apăsare scurtă îl închide corect.

## Ce a rămas

1. Tamper Protection: oprit, iar setarea e controlată de universitate prin contul de student conectat la Windows. Nu se poate schimba de pe laptop. Protecția în timp real este impusă de aceeași politică și e pornită.
2. Opțional: o copie externă pentru `C:\Fisiere salvate`, care există doar pe laptop.
3. Un router cu 5 GHz sau cablu de rețea: cel actual emite doar pe 2,4 GHz.
4. Al doilea modul de RAM: cea mai utilă îmbunătățire hardware pentru acest laptop.

## Rutina lunară

1. Rulează `scripts\verificare.ps1` și rezolvă ce apare cu „PROBLEMA”.
2. Actualizează Windows și aplicațiile (`winget upgrade`).
3. Verifică backup-ul: deschide câteva fișiere din copie.
4. Curăță praful din ventilatoare la 3-6 luni, cu laptopul oprit.
