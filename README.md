# Optimizare

Un prompt pentru un agent AI în terminal care optimizează un laptop cu Windows 11 pentru dezvoltare fullstack și vibecoding: diagnostic, plan, backup, execuție, verificare și raport.

Promptul complet este în [PROMPT.md](PROMPT.md) (în engleză, cu răspunsuri în română).

## Cerințe

- Laptop cu Windows 11 și drepturi de administrator.
- Un agent AI care poate rula comenzi în terminal, instalat și autentificat.
- Conexiune la internet și laptopul la priză.
- Un loc pentru backup: disc extern sau cloud.

## Înainte de pornire

1. Salvează documentele și proiectele pe un disc extern sau în cloud.
2. Notează cheia de recuperare BitLocker (dacă discul e criptat) și licențele.
3. Fă commit și push la proiectele în lucru.
4. Păstrează local, în loc sigur, fișierele `.env` și cheile SSH. Nu le urca în Git.
5. Exportă marcajele din browser.
6. Închide programele și salvează ce ai deschis, pentru că vor fi restarturi.

## Cum îl rulezi

1. Deschide **Terminal (Admin)**.
2. Pornește agentul. Alege cel mai capabil model disponibil și un nivel de efort ridicat.
3. Lipește tot conținutul din [PROMPT.md](PROMPT.md).
4. Răspunde la întrebările de început: stack, ce te deranjează, ce să nu atingă, ce contează mai mult (performanță, baterie, liniște), proiectul și comanda pentru build-ul de test.

## Permisiuni

| Fără aprobare | Cu aprobare, într-o listă pe etapă |
|---|---|
| Citire și diagnostic | Ștergeri și dezinstalări |
| Măsurători | Instalări și update-uri de aplicații sau drivere |
| Setări ușor reversibile, fără risc, notate în jurnal | Versiuni de runtime (Node, Python, baze de date) |
| | Servicii, task-uri programate, registry |
| | Securitate și rețea |
| | Restarturi și orice greu de anulat |

Ferestrele de permisiune ale agentului sunt separate de prompt. La comenzile care doar citesc poți alege să nu mai fii întrebat. Nu porni agentul cu opțiuni care sar peste toate permisiunile. Citește ce aprobi, mai ales la ștergeri.

## Etape

1. **Diagnostic:** fără modificări.
2. **Măsurare:** timp de pornire, RAM și CPU în repaus, spațiu liber, temperaturi, durata build-ului.
3. **Plan:** probleme, modificări, beneficiu, risc, cum se anulează.
4. **Backup:** confirmi datele și cheia BitLocker; agentul creează și verifică un punct de restaurare.
5. **Execuție:** pe categorii, cu verificare după fiecare.
6. **Măsurare finală:** aceleași măsurători.
7. **Raport final.**

## Ce acoperă

- **Hardware:** model, CPU, GPU, RAM, sănătate SSD și baterie, throttling, blocaje.
- **BIOS/UEFI și firmware:** versiuni, update-uri, Secure Boot, TPM, virtualizare, moduri de performanță.
- **Drivere și update-uri:** Windows, Store, winget, chipset, GPU, rețea, audio, utilitarul producătorului.
- **Windows 11:** paginile din Settings, servicii, task-uri, Event Viewer, SFC, DISM, disc, TRIM, pagefile, indexare, efecte vizuale.
- **Pornire și fundal:** startup, procese, widget-uri, overlay-uri, bloatware.
- **Spațiu:** temp, cache-uri, Windows.old, hibernare, instalatori, fișiere mari, duplicate, programe nefolosite, cache npm/pnpm/pip, node_modules, build-uri, Docker, disc WSL, emulatoare, modele AI locale.
- **Energie și termic:** moduri de alimentare, GPU per aplicație, refresh rate, limită de încărcare, sleep și capac.
- **Dev:** Node, Python și alte limbaje, manageri de pachete, PATH, variabile, conflicte, Git, SSH, credențiale, Docker, baze de date, WSL2, IDE-uri și extensii, terminal, unelte AI de programare, Cursor, MCP, long paths, Dev Drive.
- **Rețea:** Wi-Fi, Ethernet, DNS, stabilitate, porturi expuse, VPN, proxy.
- **Securitate și confidențialitate:** Defender, firewall, scanare completă, conturi, permisiuni, software vulnerabil, extensii de browser, secrete în repo-uri, telemetrie.
- **Confort:** audio, afișaj, Bluetooth, touchpad, cameră, notificări, taskbar, organizare.

## Ce este interzis

- Atingerea fișierelor personale, proiectelor, bazelor de date, volumelor Docker sau cheilor SSH. Excepție: `node_modules` și build-uri, listate și aprobate.
- Afișarea sau trimiterea conținutului `.env`, cheilor sau token-urilor.
- Dezactivarea antivirusului, firewall-ului, update-urilor sau altor protecții.
- Modificarea sau flash-ul BIOS-ului de către agent, firmware neoficial, overclocking, undervolting, registry cleaners, drivere de la terți.
- Probleme sau câștiguri inventate și succes declarat fără verificare.

## Continuitate

Agentul ține `OPTIMIZATION_LOG.md` într-un folder permanent: starea curentă, modificările, cum se anulează și pasul următor. După un restart sau într-o sesiune nouă, spune-i să citească întâi acest fișier. Nu urca jurnalul în repo, poate conține detalii despre laptop.

## Raport final

Specificații, probleme găsite, modificări, măsurători înainte și după, eșecuri, pași manuali (inclusiv curățare fizică), limitări hardware, upgrade-uri care merită și o rutină lunară.

## Ce faci tu

- Introduci parolele și confirmi ferestrele de administrator.
- Faci modificările din BIOS, după pașii primiți.
- Cureți fizic laptopul și, dacă e cazul, schimbi pasta termică sau apelezi la un service.

## Dacă ceva merge prost

1. Spune agentului să anuleze ultima modificare, folosind jurnalul.
2. Dacă nu merge, deschide **Create a restore point** din Start, apoi **System Restore** și alege punctul creat înainte.
3. Dacă Windows nu pornește, intră în Windows Recovery Environment și folosește System Restore. Poate cere cheia BitLocker.
4. Un punct de restaurare nu înlocuiește backup-ul datelor.

## La ce să te aștepți

- Durează orientativ 2-5 ore, în funcție de laptop și de volumul de date.
- Câștigurile depind de starea inițială. Pe un laptop deja curat diferența va fi mică.
- Promptul nu poate repara defecte fizice și nu face hardware-ul mai puternic.
- Niciun prompt nu garantează un rezultat perfect.

## Licență

[MIT](LICENSE)
