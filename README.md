<div align="center">

# 🐉 DarkArch Linux

**Offensive Security • Red Team • Adversary Emulation Workstation**

![Base OS](https://img.shields.io/badge/Base_OS-Arch_Linux_Rolling-1793D1?style=for-the-badge&logo=arch-linux&logoColor=white)
![Kernel](https://img.shields.io/badge/Kernel-7.3.6--arch1--2-0A0F14?style=for-the-badge&logo=linux&logoColor=00EAFF)
![WM](https://img.shields.io/badge/WM-i3wm_%2B_Polybar_%2B_picom-FF003C?style=for-the-badge&logo=i3&logoColor=white)
![OPSEC](https://img.shields.io/badge/Storage-LUKS2_Encrypted_Vault-B026FF?style=for-the-badge&logo=gnu-privacy-guard&logoColor=white)
![Firewall](https://img.shields.io/badge/Firewall-UFW_Strict_Isolation-00EAFF?style=for-the-badge&logo=kalilinux&logoColor=0A0F14)

**Maintainer:** José María Micoli (`Operator Xoce` / `XoceDarkArch`)  
*Assume the Breach • Analyze • Exploit • Emulate • Secure*

</div>

---

## 🛡️ Arquitectura del Sistema & Seguridad Operacional (OPSEC)

**DarkArch Linux** es una estación de trabajo ofensiva construida desde cero sobre **Arch Linux** con repositorios **BlackArch**, diseñada y mantenida por **José María Micoli**. Su arquitectura prioriza el aislamiento criptográfico, la ejecución efímera bajo demanda, la mínima huella en memoria y una interfaz terminal-first optimizada para operaciones de Penetration Testing, Red Teaming, Adversary Emulation, Cloud/API Auditing y Mobile Reverse Engineering.

| Capa | Tecnología / Implementación | Especificación Técnica |
| :--- | :--- | :--- |
| 🖥️ **Sistema Base** | Arch Linux + BlackArch | Kernel `7.3.6-arch1-2`, microcódigo Intel (`20261110`), `pacman` + `yay` |
| 🪟 **Window Manager** | `i3wm` `4.25.1` + `Polybar` `3.7.2` + `autotiling` | Entorno tiling automatizado sobre `Xorg` (`21.1.26`) con `rofi` y `dunst` |
| 🎨 **Compositor & UI** | `picom` `13-2` + `Kitty` `0.51.1` / `Alacritty` `0.17.0` | Aceleración GPU, opacidad dinámica (`0.88`), `starship` prompt, `FiraCode` & `JetBrainsMono` Nerd Fonts |
| 🔐 **Almacenamiento Cifrado** | Volumen LUKS2 (`~/Workspace`) | Contenedor cifrado montado bajo demanda (`vault-open` / `vault-close`) para binarios, C2, proyectos y evidencias |
| 🐳 **Aislamiento de Servicios** | `Docker` `29.10.1` + `Docker Compose` `5.8.1` | Interfaces administrativas enlazadas exclusivamente a `127.0.0.1` con persistencia en `~/Workspace` |
| 🔥 **Firewall Ofensivo** | `ufw` (Default Deny Incoming) | Bloqueo entrante en `wlan0`/`eth0`, tráfico libre en `tun0`, rangos reservados (`4440:4460/tcp`, `9000:9010/tcp`) y helpers `fw-open` / `fw-clean` |
| 🔏 **Integridad & Credenciales** | GPG Commit Signing + `rbw` / `gnome-keyring` | Dotfiles (`DarkArch-DotFiles`) gestionados con `stow` y commits firmados criptográficamente |

---

## ⚔️ Arsenal Ofensivo Completo

### 1. 🌐 Reconocimiento, OSINT & Threat Intelligence
* **`amass`** (`v5.1.3`) — Mapeo de superficie de ataque externa y enumeración de subdominios.
* **`subfinder`** (`v2.14.0`) — Descubrimiento pasivo rápido de subdominios.
* **`dnsx`** (`v1.2.1`) — Resolución, probing y enumeración DNS masiva.
* **`httpx`** (`v1.11.0`) — Probing HTTP/HTTPS multipropósito y fingerprinting tecnológico.
* **`theharvester`** (`4.11.1`) — Recolección de correos, subdominios, hosts y perfiles públicos.
* **`SpiderFoot`** (`spiderfoot:local` — Docker) — Automatización de inteligencia de fuentes abiertas en `http://127.0.0.1:5001`.
* **`sherlock`** (`0.16.2`) — Búsqueda de alias y nombres de usuario en cientos de redes sociales.
* **`maigret`** (`0.6.7`) — Perfilado exhaustivo OSINT asociado a usernames.
* **`holehe`** (`1.61`) — Verificación de registro de correos electrónicos en plataformas web.
* **`whois`** (`5.6.6`) / **`bind` (`dig`)** (`9.20.31`) / **`perl-image-exiftool`** (`13.65`) — Consultas de registro y extracción de metadatos.

### 2. 🔌 API Security & Web Exploitation
* **`burpsuite`** (`2026.11.3`) — Proxy de intercepción y suite principal de auditoría Web/API.
* **`zaproxy` (OWASP ZAP)** (`2.17.0`) — Escáner y proxy de análisis de seguridad web.
* **`mitmproxy`** (`12.3.1`) — Proxy HTTPS interactivo programable en Python para análisis de tráfico móvil y API.
* **`kiterunner`** (`19.7d5824c`) — Fuerza bruta contextual de rutas y endpoints API.
* **`schemathesis`** (`4.35.0`) — Fuzzing basado en especificaciones OpenAPI y GraphQL.
* **`clairvoyance`** (`2.5.5`) — Reconstrucción de esquemas GraphQL sin introspección habilitada.
* **`grpcurl`** (Go binary) — Interacción e introspección de servicios gRPC desde CLI.
* **`arjun`** (`2.2.7`) — Descubrimiento de parámetros HTTP ocultos.
* **`jwt-tool`** (`v2.3.0`) — Auditoría, falsificación y explotación de JSON Web Tokens.
* **`ffuf`** (`v2.3.0`) / **`feroxbuster`** (`v2.14.0`) / **`gobuster`** (`3.8.2`) — Fuzzing y descubrimiento recursivo de directorios y vhosts.
* **`nuclei`** (`v3.11.1`) — Escaneo automatizado de vulnerabilidades basado en plantillas YAML.
* **`sqlmap`** (`1.10.11`) — Detección y explotación automatizada de inyecciones SQL.
* **`nikto`** (`2.6.1`) / **`wpscan`** (`4.2.0`) — Auditoría de servidores web y entornos WordPress.
* **`seclists`** (`2026.2`) — Colección completa de diccionarios y payloads (`/usr/share/seclists`).

### 3. ☁️ Cloud Security, Identity & Secrets (AWS / Azure / Entra ID)
* **`aws-cli-v2`** (`2.37.9`) — Interfaz oficial de administración y consulta para AWS.
* **`pacu`** (`1.7.0`) — Framework modular de explotación y post-explotación en AWS.
* **`cloudfox`** (Go binary) — Enumeración automatizada de vectores de ataque y rutas de escalada en AWS.
* **`principalmapper` (`pmapper`)** (`1.1.5`) — Mapeo gráfico de permisos IAM y escalada de privilegios en AWS.
* **`prowler`** (`3.11.3`) — Auditoría de postura de seguridad y cumplimiento multi-cloud.
* **`azure-cli`** (`2.90.0`) — Interfaz oficial para Microsoft Azure.
* **`roadrecon`** (`2.0.0`) & **`roadtx`** (`1.22.1`) — Enumeración de Entra ID (Azure AD) y manipulación avanzada de tokens OAuth2/PRT.
* **`azurehound`** (Go binary) — Recolección de identidad y relaciones en Azure/Entra ID.
* **`powershell-bin`** (`7.7.0`) + **`AADInternals`** — Ejecución nativa de PowerShell en Linux para auditoría y explotación en Entra ID y M365.
* **`trufflehog`** (`v3.100.1`) & **`gitleaks`** (`8.30.1`) — Detección de credenciales, tokens y secretos expuestos en repositorios y sistemas de archivos.

### 4. 🏰 Active Directory, Pivoting & Network Exploitation
* **`BloodHound CE`** (`bloodhound-ce` `1.9.1` + `specterops/bloodhound:latest` + `neo4j:4.4` + `postgres:18`) — Análisis gráfico de rutas de ataque en Active Directory y Entra ID en `http://127.0.0.1:8080`.
* **`netexec` (nxc)** (`v1.5.1`) — Enumeración, movimiento lateral y post-explotación en SMB, WinRM, LDAP, MSSQL y SSH.
* **`impacket`** (`0.13.1`) — Suite de protocolos de red Windows/AD (Kerberoasting, DCSync, SMBRelay, WMIExec, etc.).
* **`certipy`** (`5.1.0`) — Enumeración y explotación de Active Directory Certificate Services (AD CS).
* **`kerbrute`** (`90.9cfb81e`) — Enumeración de usuarios y password spraying vía Kerberos.
* **`responder`** (`v3.2.2.0`) — Envenenamiento LLMNR, NBT-NS y MDNS en redes locales.
* **`evil-winrm`** (`v4.1`) — Shell interactiva WinRM para post-explotación Windows.
* **`nmap`** (`7.993`) / **`rustscan`** (`2.4.1`) / **`masscan`** (`1.3.2`) — Escaneo de puertos y fingerprinting de servicios.
* **`ligolo-ng`** (`v0.9.2`) / **`chisel`** (`263.5ee6c74`) / **`socat`** (`1.8.1.3`) / **`proxychains-ng`** (`4.18`) — Tunneling, pivoting transparente y encapsulamiento de tráfico.
* **`wireshark-qt`** (`5.0.0`) / **`tcpdump`** (`4.99.7`) / **`mtr`** (`0.96`) — Captura y análisis profundo de paquetes.

### 5. 📱 Mobile Security & Reverse Engineering
* **`MobSF` (Mobile Security Framework)** — Análisis estático y dinámico automatizado de aplicaciones Android/iOS en contenedor aislado (`http://127.0.0.1:8000`).
* **`python-frida-tools`** (`14.11.0`) & **`objection`** (`1.12.5`) — Instrumentación dinámica en tiempo real, bypass de SSL pinning y root/jailbreak detection.
* **`drozer`** (`3.1.0`) — Auditoría de superficie de ataque IPC (Activities, Services, Content Providers, Broadcast Receivers) en Android.
* **`jadx`** (`1.5.6`) / **`android-apktool`** (`2.7.0`) / **`dex2jar`** (`2.1`) / **`jd-gui`** (`1.6.6`) — Decompilación, desensamblado y reconstrucción de APKs y bytecode Java/Dalvik.
* **`android-tools` (`adb`/`fastboot`)** (`37.0.0`) & **`scrcpy`** (`5.0.1`) — Depuración y control remoto de dispositivos Android físicos o emulados.
* **`ghidra`** (`12.2`) — Suite de ingeniería inversa y análisis de binarios.

### 6. 🎯 Command & Control (C2), Adversary Emulation & Phishing
* **`Sliver`** (`v1.7.9`) — Framework C2 multiplataforma con implantes dinámicos, mTLS, WireGuard, HTTP(S) y DNS.
* **`Havoc C2`** (Compilado en `~/Workspace/Tools/Havoc`) — Framework C2 moderno (`Teamserver` + `Client` gráfico con perfiles `.yaotl`).
* **`metasploit`** (`6.5.13`) — Framework de explotación, generación de payloads y post-explotación.
* **`donut`** (`529.47758d7`) — Generación de shellcode independiente de posición a partir de ensamblados .NET, PE y VBScript/JScript.
* **`GoPhish`** (`gophish/gophish:latest` — Docker) — Simulación de campañas de ingeniería social en `https://127.0.0.1:3333` con persistencia SQLite cifrada.
* **`openbsd-netcat`** (`1.239`) & **`rlwrap`** (`0.48`) — Listeners de reverse shells con historial y edición de línea.

### 7. 🔓 Password Cracking & Wireless Auditing
* **`hashcat`** (`8.1.0`) & **`john` (John the Ripper)** (`1.9.0.jumbo1`) — Recuperación y auditoría de credenciales offline acelerada.
* **`hydra`** (`9.7`) — Fuerza bruta online multiprotocolo.
* **`aircrack-ng`** (`1.7`) / **`hcxdumptool`** (`8.0.0`) / **`hcxtools`** (`8.0.0`) — Auditoría de redes Wi-Fi, captura de handshakes/PMKID y análisis inalámbrico.

### 8. 🧅 Anonimato, VPN & Desarrollo Ofensivo
* **`tor`** (`0.4.9.17`) / **`torsocks`** (`2.5.0`) / **`tor-browser-bin`** (`16.0.3`) — Enrutamiento cebolla y navegación anónima.
* **`openvpn`** (`2.7.10`) + **`openvpn-update-systemd-resolved`** (`2.0.0`) — Conectividad VPN para laboratorios y entornos aislados.
* **Compiladores & Runtimes:** `go` (`1.27.4`), `rustup` (`1.29.3`), `python` (`3.14.10`), `dotnet-sdk` (`10.0.14`), `jdk-openjdk` (`27.0.1`), `clang` (`23.1.5`), `cmake` (`4.5.1`), `nasm` (`3.02`).
* **Editores & Productividad:** `neovim` (`0.12.7`), `sublime-text-4` (`4.4215`), `visual-studio-code-bin` (`1.149.0`), `tmux` (`3.8`), `fzf` (`0.75.0`), `bat` (`0.27.0`), `lsd` (`1.2.0`), `fd` (`10.5.2`), `yq` (`4.4.5`).

---

## ⚡ Orquestación & Comandos Rápidos (`~/.zshrc`)

| Categoría | Comando | Función |
| :--- | :--- | :--- |
| 🔐 **Vault LUKS2** | `vault-open` / `vault-close` | Monta o desmonta el volumen cifrado `~/Workspace` |
| 🩸 **BloodHound CE** | `bh-up` / `bh-down` | Levanta o detiene BloodHound CE en `http://127.0.0.1:8080` |
| 📱 **MobSF** | `mobsf-start` / `mobsf-stop` | Inicia o detiene el contenedor de análisis móvil en `http://127.0.0.1:8000` |
| 🕷️ **SpiderFoot** | `sf-start` / `sf-stop` | Inicia o detiene la interfaz OSINT en `http://127.0.0.1:5001` |
| 🎣 **GoPhish** | `gophish-start` / `gophish-stop` | Despliega o detiene GoPhish en `https://127.0.0.1:3333` |
| 🔑 **GoPhish Auth** | `gophish-pass` | Extrae la contraseña inicial generada para `admin` |
| 🐉 **Havoc C2** | `havoc-ts` / `havoc-client` | Ejecuta el Teamserver o el cliente gráfico desde `~/Workspace/Tools/Havoc` |
| 🛡️ **Firewall UFW** | `fw-open <puerto> [proto]` | Habilita un puerto temporal etiquetado como `Pentest listener` |
| 🧹 **Firewall UFW** | `fw-clean` | Purga todas las reglas temporales manteniendo intactas `tun0` y los rangos base |

---

## 🖥️ Hardware, Energía & Entorno Gráfico

* **Gestión Térmica & Batería:** `thermald` (`2.5.13`) + `tlp` (`1.11.0`) + `tlp-rdw` para control térmico y eficiencia energética en movilidad.
* **Conectividad & Audio:** `NetworkManager` (`1.58.1`), `BlueZ` (`5.88`) + `blueman`, `PipeWire` + `WirePlumber` + `pavucontrol`.
* **Bloqueo & Capturas:** `betterlockscreen` (`4.4.0`) + `i3lock-color` + `xidlehook`, `flameshot` (`15.0.0`), `feh` (`3.13.1`) con el wallpaper oficial `DarkArchWallpaper.png`.
