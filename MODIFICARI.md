# Toate modificările, înainte și după

Rulare: 22-24 decembrie 2026. Laptop: Lenovo LOQ 15ARP9. Rezumatul și măsurătorile sunt în [RAPORT.md](RAPORT.md).

Copiile de siguranță ale setărilor au fost șterse la final, la cerere. Coloana „Cum se anulează” folosește doar pași care merg fără ele. „-” înseamnă că nu se poate anula sau nu e nevoie.

## Performanță și energie

| Ce | Înainte | După | Cum se anulează |
|---|---|---|---|
| Economizorul Windows | pornit permanent, și la priză | oprit | Settings > Power & battery > Energy saver |
| Pragul economizorului pe baterie | 30% | 10% | Settings > Power & battery > Energy saver |
| Modul de energie Windows | eficiență maximă | performanță maximă, la priză și pe baterie | Settings > Power & battery > Power mode |
| Modul Lenovo | Quiet | Performance | Fn+Q |
| Frecvența maximă în build, la priză | 2,47 GHz | 4,22 GHz | - |
| Frecvența maximă pe un nucleu | nemăsurată | 4,49 GHz | - |
| Build Next.js la priză (mediana din 3) | 16,4 s | 9,0 s | - |
| Build Next.js pe baterie (mediana din 3) | 15,8 s | 9,6 s | - |
| RAM folosit în repaus, la priză | 7,5 GB | 4,7 GB | - |
| Consumul plăcii video în repaus | 9,8 W | 1,3 W | - |
| Economia de energie Wi-Fi pe baterie | medie | oprită | `powercfg`, setarea „Wireless Adapter Settings” |
| Banda Wi-Fi preferată | fără preferință | 5 GHz | Device Manager > placa Wi-Fi > Advanced > Preferred Band |
| Captura de jocuri în fundal (Game DVR) | pornită | oprită | Settings > Gaming > Captures |
| Întârzierea meniurilor | 400 ms | 100 ms | `HKCU\Control Panel\Desktop`, `MenuShowDelay` = 400 |
| Butonul de pornire, apăsare scurtă | sleep | închidere | Settings > Power & battery > Lid, power & sleep button controls |
| Durata pornirii | 39-58 s | 49 s (fără câștig dovedit) | - |

## Pornire și fundal

| Ce | Înainte | După | Cum se anulează |
|---|---|---|---|
| Aplicații care pornesc singure | 7 | 0 | Task Manager > Startup apps |
| Redeschiderea aplicațiilor după repornire | pornită | oprită | Settings > Accounts > Sign-in options |
| Sarcina „MATLAB Startup Accelerator” | activă | oprită | Task Scheduler > Enable |
| Serviciul Meta Quest (OVRService) | automat | manual | `Set-Service OVRService -StartupType Automatic` |
| Serviciul de hărți (MapsBroker), care dădea eroare la pornire | automat | manual | `sc.exe config MapsBroker start= delayed-auto` |
| Intrări de pornire, servicii și sarcini rămase de la programe șterse | 8 | 0 | - |
| Instalări silențioase și recomandări în Start | pornite | oprite | Settings > Personalization > Start |

## Windows, drivere și firmware

| Ce | Înainte | După | Cum se anulează |
|---|---|---|---|
| Versiunea Windows | 25H2, 26200.7171, blocată din 22 decembrie 2025 | 26H2, 26300.10251 | - |
| Descrieri de pachete lipsă (`0x800F0831`) | 710 | 0 | - |
| Componente originale lipsă (`0x800F081F`) | 488 | 0 | - |
| Scanarea completă DISM | „repairable” | 0 defecte | - |
| Driver NVIDIA | 591.66 | 617.80 | Device Manager > Roll Back Driver |
| Drivere Lenovo, Logitech și monitor BenQ | versiuni vechi | la zi | Device Manager > Roll Back Driver |
| BIOS | PQCN27WW | PQCN32WW, instalat la o repornire, nu de agent | - |
| Firmware baterie | 256.7 | 256.9 | - |

## Programe

| Program | Înainte | După |
|---|---|---|
| Chrome | 141 | 159 |
| Git | 2.53 | 2.56.1 |
| Java | 8u401 | 8u513 |
| Node.js | 25.9.0 | 26.12.1 LTS |
| Python | 3.14.4 | 3.14.11 |
| .NET SDK | 10.0.204 | 10.0.405 |
| IntelliJ IDEA | 2026.2.3 | 2026.3.2, mutat în Program Files |
| Miniconda | 25.11.1 | 26.10.0 |
| Visual Studio 2022 | versiune veche | 17.14.47 |
| Build Tools 2026 | 18.5.2 | 18.13.2 |
| WSL | 2.7.3 | 3.0.5 |
| LTspice | 26.1.1 | 26.2.1 |
| 7-Zip, WinRAR, GitHub CLI, cloudflared, Tailscale, uv, FFmpeg, Telegram, Visual C++, ODBC, Python Launcher | versiuni vechi | la zi |

Alte setări de dezvoltare: `git core.longpaths` pornit, o cale veche FFmpeg scoasă din PATH.

## Spațiu

| Ce | Înainte | După |
|---|---|---|
| Spațiu liber | 98 GB | 152 GB |
| Cache-uri `uv` și `npm` | 14,7 GB + 7,8 GB | golite, se refac la nevoie |
| Resturi de programe și instalatori | 17,6 GB | șterse |
| Modele AI locale, unelte AI pentru muzică, SteamVR, Gemini | circa 50 GB | șterse la cerere |
| Programe nefolosite (7 programe Craft, Logi Download Assistant, Windows 11 Installation Assistant, un SDK .NET vechi) | instalate | dezinstalate |
| OneDrive | două copii identice, a câte 13 GB | scos complet; fișierele unice, 7,2 GB, în `C:\Fisiere salvate` |
| Coșul de gunoi | proiecte cu lucru nepublicat | golit după ce lucrul nepublicat a ajuns pe GitHub, pe ramura `salvare-2026-12-24` |
| Kituri vechi de instalare | 22, 2,3 GB | șterse |
| Duplicate din Downloads, comparate prin conținut | 15 | șterse |
| Spațiul rezervat punctelor de restaurare | 10 GB | 30 GB |

## Securitate

| Ce | Înainte | După | Cum se anulează |
|---|---|---|---|
| Scanare completă Defender | niciodată | făcută, 0 amenințări | - |
| Extensie Chrome care imita „Dark Reader” | instalată | eliminată | - |
| Excluderi Defender | 3 | 1 | `Add-MpPreference -ExclusionPath` |
| Reguli de firewall către programe inexistente | 109 | 0 | - |
| Protecția sistemului (puncte de restaurare) | oprită | pornită | `Disable-ComputerRestore C:\` |

## Ce nu s-a putut schimba

| Ce | Motiv |
|---|---|
| Tamper Protection, oprit | setare controlată de organizația care administrează laptopul |
| Wi-Fi pe 2,4 GHz | routerul emite doar pe 2,4 GHz; laptopul e pregătit pentru 5 GHz |
| Un singur modul de RAM, 12 GB | limită hardware |

## Încercat, fără câștig

- Oprirea economiei de energie din driverul Wi-Fi: aceeași latență, lăsată ca înainte.
- DNS public în locul celui din router: mai lent în această rețea, lăsat ca înainte.
