# Mapa de Atajos y Comandos — DarkArch (`X0c3@darkarch`)

> **Nota:** La tecla modificadora principal (`$mod`) corresponde a **Super (Windows)**.

---

## 1. Gestor de Ventanas (`i3wm`)

### Sistema, Lanzadores y Energía
| Atajo | Acción | Comando subyacente |
| :--- | :--- | :--- |
| `Super + Enter` | Abrir terminal | `kitty` |
| `Super + d` | Lanzador de aplicaciones | `rofi -show drun` (tema `soviet.rasi`) |
| `Super + p` | Gestor de contraseñas (Bitwarden)* | `rofi-rbw` |
| `Super + q` | Menú de apagado y sesión | `~/.config/i3/scripts/powermenu.sh` |
| `Super + Shift + q` | Cerrar ventana activa | `kill` |
| `Super + l` | Bloquear pantalla (efecto *blur*) | `betterlockscreen -l blur` |
| `Print` | Captura de pantalla interactiva | `flameshot gui` |
| `Super + Shift + r` | Recargar archivo de configuración | `i3-msg reload` |
| `Super + Shift + e` | Reiniciar `i3wm` en caliente | `i3-msg restart` |

*\*Requiere haber añadido el binding de `rofi-rbw` en `~/.config/i3/config`.*

### Accesos Directos a Aplicaciones
| Atajo | Aplicación |
| :--- | :--- |
| `Super + f` | Firefox |
| `Super + c` | Google Chrome |
| `Super + b` | Burp Suite |
| `Super + v` | Visual Studio Code |
| `Super + s` | Sublime Text |

### Navegación, Workspaces y Monitores
| Atajo | Acción |
| :--- | :--- |
| `Super + ← / ↓ / ↑ / →` | Mover el foco entre ventanas |
| `Super + 1` .. `0` | Cambiar al workspace `1` al `10` (y mostrar barra inferior) |
| `Super + Shift + 1` .. `0` | Mover la ventana activa al workspace `1` al `10` |
| `Super + F7` | Alternar configuración de pantallas (`display_toggle.sh`) |
| `Super + Shift + ↑ / ↓` | Mover el workspace actual al monitor superior o inferior |

### Multimedia, Brillo e Idioma de Teclado
| Atajo | Acción | Herramienta |
| :--- | :--- | :--- |
| `XF86AudioMute` | Silenciar / activar salida de audio | `wpctl` |
| `XF86AudioLowerVolume` | Bajar volumen `-5%` | `wpctl` |
| `XF86AudioRaiseVolume` | Subir volumen `+5%` (máx. `150%`) | `wpctl` |
| `XF86MonBrightnessDown` | Bajar brillo de pantalla `-5%` | `brightnessctl` |
| `XF86MonBrightnessUp` | Subir brillo de pantalla `+5%` | `brightnessctl` |
| `Alt + Shift` | Rotar distribución de teclado (`latam` → `us` → `br` → `ru`) | `setxkbmap` |

---

## 2. Terminal (`kitty`) y Búsqueda Difusa (`fzf`)

| Atajo | Acción |
| :--- | :--- |
| `Ctrl + c` | Copiar selección al portapapeles (o enviar `SIGINT` si no hay selección) |
| `Ctrl + v` | Pegar desde el portapapeles |
| `Ctrl + Shift + c` | Copiar forzado al portapapeles |
| `Ctrl + Shift + v` | Pegar forzado desde el portapapeles |
| `Ctrl + Shift + F5` | Recargar `kitty.conf` sin cerrar las sesiones abiertas |
| `Ctrl + r` | Búsqueda difusa en el historial de comandos (`fzf`) |
| `Ctrl + t` | Búsqueda difusa de archivos en el directorio actual (`fd` + `fzf`) |
| `Alt + c` | Navegar rápidamente a un subdirectorio (`fd` + `fzf`) |

---

## 3. Gestor de Contraseñas en `rofi` (`rofi-rbw`)

| Atajo (dentro del menú `Super + p`) | Acción |
| :--- | :--- |
| `Enter` | Copiar contraseña al portapapeles (se limpia en 30 s) |
| `Alt + u` | Copiar nombre de usuario |
| `Alt + t` | Copiar código TOTP (2FA) |
| `Alt + o` | Auto-escribir usuario + `Tab` + contraseña en la ventana activa |

---

## 4. Funciones y Alias de Shell (`zsh`)

| Comando | Descripción |
| :--- | :--- |
| `settarget <IP> [nombre]` | Fija la IP objetivo en `~/.config/polybar/target` y la muestra en Polybar |
| `cleartarget` | Limpia el objetivo activo en Polybar |
| `icat <archivo>` | Renderiza imágenes directamente dentro de la terminal `kitty` |
| `john` | Ejecuta `/opt/john/run/john` (John the Ripper) |
| `mic-off` / `mic-on` | Silencia o activa el micrófono predeterminado (`pactl`) |
| `clean` | Limpia caché de `pacman`, paquetes huérfanos, logs (`>3d`) y `~/.cache/*` |
| `vault-open` | Desbloquea `~/.Workspace.img` (LUKS2) y lo monta en `~/Workspace` |
| `vault-close` | Desmonta `~/Workspace` y cierra el contenedor cifrado |
| `vault-status` | Verifica si `~/Workspace` está montado y muestra el espacio usado |

---

## 5. Automatización de Bloqueo y Energía (`xidlehook` / `DPMS`)

| Disparador | Acción | Configuración / Daemon |
| :--- | :--- | :--- |
| `5 min` (300 s) inactivo | Bloqueo automático de pantalla (ignora audio y pantalla completa) | `xidlehook` → `betterlockscreen -l blur` |
| `10 min` (600 s) inactivo | Apagado energético de pantalla (`DPMS Off`) | `xset +dpms dpms 0 0 600` |

## Herramientas Ofensivas, C2 & OSINT (Bajo Demanda)

> **Nota:** Todos los volúmenes de datos se almacenan dentro de `~/Workspace` (contenedor LUKS2) y escuchan únicamente en `127.0.0.1`. Asegúrate de ejecutar `vault-open` antes de iniciar cualquiera de estos servicios.

| Comando / Alias | Herramienta / Servicio | Endpoint Local / Acción |
| :--- | :--- | :--- |
| `mobsf-start` / `mobsf-stop` | **MobSF** (Docker) | Inicia/detiene Mobile Security Framework en `http://127.0.0.1:8000` |
| `bh-up` / `bh-down` | **BloodHound CE** (`bloodhound-cli`) | Inicia/detiene BHCE en `http://127.0.0.1:8080` (`~/Workspace/.bloodhound-ce`) |
| `sf-start` / `sf-stop` | **SpiderFoot OSINT** (`spiderfoot:local`) | Inicia/detiene SpiderFoot en `http://127.0.0.1:5001` |
| `havoc-ts` | **Havoc C2 Teamserver** | Levanta el Teamserver en `~/Workspace/Tools/Havoc` (`./profiles/havoc.yaotl`) |
| `havoc-client` | **Havoc C2 Client** | Abre la interfaz gráfica del cliente de Havoc |
| `gophish-start` / `gophish-stop` | **GoPhish** (Docker) | Inicia/detiene GoPhish Admin en `https://127.0.0.1:3333` (HTTP en `:8085`) |
| `gophish-pass` | **GoPhish** | Muestra la contraseña temporal inicial de `admin` desde los logs |
