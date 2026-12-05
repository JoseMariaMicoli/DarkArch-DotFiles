# --- INSTANT PROMPT (P10k) ---
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# --- CONFIGURACIÓN OH-MY-ZSH ---
export ZSH="$HOME/.oh-my-zsh"

# Plugins de OMZ (sudo incluido aquí)
plugins=(git extract sudo web-search)

# CARGAR OH-MY-ZSH (Obligatorio para que funcionen los plugins de arriba)
source $ZSH/oh-my-zsh.sh

# --- TEMA Y APARIENCIA ---
# Priorizar la instalación local de Powerlevel10k del repositorio
if [ -f "$HOME/.oh-my-zsh/custom/themes/powerlevel10k/powerlevel10k.zsh-theme" ]; then
    source "$HOME/.oh-my-zsh/custom/themes/powerlevel10k/powerlevel10k.zsh-theme"
else
    source /usr/share/zsh-theme-powerlevel10k/powerlevel10k.zsh-theme
fi

[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# --- PLUGINS EXTERNOS (Rutas de Pacman / BlackArch) ---
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh 2>/dev/null
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh 2>/dev/null
source /usr/share/zsh/plugins/zsh-history-substring-search/zsh-history-substring-search.zsh 2>/dev/null

# Búsqueda en historial con flechas
bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down

# --- CONFIGURACIÓN DE FZF ---
[ -f /usr/share/fzf/key-bindings.zsh ] && source /usr/share/fzf/key-bindings.zsh
[ -f /usr/share/fzf/completion.zsh ] && source /usr/share/fzf/completion.zsh

export FZF_DEFAULT_OPTS="--height 40% --layout=reverse --border --color=16"
export FZF_DEFAULT_COMMAND='fd --type f --strip-cwd-prefix --hidden --follow --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"

# --- AUTOCOMPLETADO (TAB) ---
autoload -Uz compinit
compinit

# Cargar fzf-tab (Plugin manual - asegurar que el path sea correcto tras el stow)
if [ -f ~/.zsh-plugins/fzf-tab/fzf-tab.plugin.zsh ]; then
    source ~/.zsh-plugins/fzf-tab/fzf-tab.plugin.zsh
fi

zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=*' 'l:|=* r:|=*'
zstyle ':completion:*' menu select
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' group-name ''
zstyle ':completion:*:descriptions' format '%F{yellow}-- %d --%f'
zstyle ':completion:*' completer _expand _complete _correct _approximate

# --- AJUSTES DE KITTY ---
if [ "$TERM" = "xterm-kitty" ]; then
    autoload -Uz add-zsh-hook
    function _tell_kitty_cwd() {
        printf "\e]7;file://%s%s\a" "$HOST" "$PWD"
    }
    add-zsh-hook chpwd _tell_kitty_cwd
    _tell_kitty_cwd
fi

# --- ALIAS Y VARIABLES ---
# PATH unificado y limpio
export PATH="$HOME/DarkArch-DotFiles/bin:$HOME/.local/bin:$(go env GOPATH)/bin:$PATH"

alias ls='ls --color=auto'
alias clean="sudo pacman -Sc && sudo pacman -Rs \$(pacman -Qtdq) && sudo journalctl --vacuum-time=3d && rm -rf ~/.cache/*"
alias mic-off="pactl set-source-mute @DEFAULT_SOURCE@ 1"
alias mic-on="pactl set-source-mute @DEFAULT_SOURCE@ 0"
alias john='/opt/john/run/john'

# --- TRUCO DOBLE ESC PARA SUDO ---
bindkey -M emacs '\e\e' sudo-command-line
bindkey -M viins '\e\e' sudo-command-line
bindkey -M vicmd '\e\e' sudo-command-line

# --- R&D VAULT CONTROL ---

vault-on() {
    local VAULT_PATH="$HOME/.research_vault.img"
    local MAPPER_NAME="rd_workspace"
    local MOUNT_POINT="$HOME/Workspace"

    # 1. Check if device is already mapped
    if [ -e "/dev/mapper/$MAPPER_NAME" ]; then
        echo "[-] Mapping '$MAPPER_NAME' already exists. Cleaning up stale session..."
        
        # Kill processes holding the mount point
        sudo fuser -mk "$MOUNT_POINT" 2>/dev/null
        sleep 1
        
        # Unmount and close mapper
        sudo umount -l "$MOUNT_POINT" 2>/dev/null
        sudo cryptsetup close "$MAPPER_NAME" 2>/dev/null
        
        # Final check
        if [ -e "/dev/mapper/$MAPPER_NAME" ]; then
            echo "[!] Critical Error: Mapper is still locked by the kernel."
            return 1
        fi
    fi

    # 2. Open and Mount
    echo "[+] Opening encrypted vault..."
    if sudo cryptsetup open "$VAULT_PATH" "$MAPPER_NAME"; then
        mkdir -p "$MOUNT_POINT"
        sudo mount "/dev/mapper/$MAPPER_NAME" "$MOUNT_POINT"
        echo "[*] Workspace successfully mounted at $MOUNT_POINT"
        cd "$MOUNT_POINT"
    else
        echo "[!] Failed to unlock vault."
        return 1
    fi
}

vault-off() {
    local MAPPER_NAME="rd_workspace"
    local MOUNT_POINT="$HOME/Workspace"

    echo "[*] Locking Workspace..."

    # 1. Kill potential blockers
    killall gitstatusd 2>/dev/null
    
    # 2. Kill any process inside the mount point
    sudo fuser -mk "$MOUNT_POINT" 2>/dev/null

    # 3. Unmount and Close
    if sudo umount "$MOUNT_POINT"; then
        sudo cryptsetup close "$MAPPER_NAME"
        echo "🔴 [LOCKED] Vault closed and secured."
    else
        echo "⚠️  Mount busy. Escalating to Lazy Unmount..."
        sudo umount -l "$MOUNT_POINT"
        sudo cryptsetup close "$MAPPER_NAME"
        echo "🔒 [LOCKED] Force-closed via Lazy Unmount."
    fi
    
    # Return to home
    cd "$HOME"
}
# --- Polybar Target Management ---
settarget() {
    if [ -z "$1" ]; then
        echo "Uso: settarget <IP_o_HOST> [NOMBRE_MAQUINA]"
        return 1
    fi
    if [ -n "$2" ]; then
        echo "$1 - $2" > ~/.config/polybar/target
    else
        echo "$1" > ~/.config/polybar/target
    fi
    export TARGET="$1"
    echo "[+] Target fijado: $(cat ~/.config/polybar/target)"
}

cleartarget() {
    : > ~/.config/polybar/target
    unset TARGET
    echo "[-] Target limpiado"
}

[ -s ~/.config/polybar/target ] && export TARGET=$(awk '{print $1}' ~/.config/polybar/target)

# --- Búsqueda Interactiva (fzf + fd + rg) ---
source <(fzf --zsh)
export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND='fd --type d --hidden --follow --exclude .git'
export FZF_DEFAULT_OPTS='--color=bg+:#101820,bg:#0a0f14,spinner:#00eaff,hl:#ff003c,fg:#c5d1d9,header:#ff003c,info:#ffb000,pointer:#39ff14,marker:#39ff14,fg+:#ffffff,prompt:#00eaff,hl+:#ff003c'
alias icat="kitty +kitten icat"
export GPG_TTY=$(tty)

# --- DARKARCH ENCRYPTED WORKSPACE VAULT ---
vault-open() {
  if mountpoint -q "$HOME/Workspace"; then
    echo "[+] Workspace ya está montado."
    return 0
  fi
  mkdir -p "$HOME/Workspace"
  sudo cryptsetup open "$HOME/.Workspace.img" Workspace && \
  sudo mount /dev/mapper/Workspace "$HOME/Workspace" && \
  echo "[+] Workspace desbloqueado y montado en ~/Workspace"
}

vault-close() {
  if mountpoint -q "$HOME/Workspace"; then
    sudo umount "$HOME/Workspace" || return 1
  fi
  if [ -e /dev/mapper/Workspace ]; then
    sudo cryptsetup close Workspace && \
    echo "[+] Workspace desmontado y cifrado."
  else
    echo "[*] Workspace ya estaba cerrado."
  fi
}

vault-status() {
  if mountpoint -q "$HOME/Workspace"; then
    echo "[UNLOCKED] ~/Workspace activo ($(df -h "$HOME/Workspace" | awk 'NR==2 {print $3 "/" $2 " usado"}'))"
  else
    echo "[LOCKED] ~/.Workspace.img cerrado"
  fi
}

# MobSF (Mobile Security Framework) bajo demanda en Docker
mobsf-start() {
  mkdir -p ~/Workspace/.mobsf-data
  docker run -d --rm --name mobsf \
    -p 127.0.0.1:8000:8000 \
    -v ~/Workspace/.mobsf-data:/home/mobsf/.MobSF \
    opensecurity/mobile-security-framework-mobsf:latest && \
  echo "[+] MobSF activo en http://127.0.0.1:8000 (Credenciales por defecto: mobsf / mobsf)"
}

mobsf-stop() {
  docker stop mobsf && echo "[*] MobSF detenido."
}

# Atajos BloodHound CE con bloodhound-cli en Workspace
alias bh-up='cd ~/Workspace/.bloodhound-ce && bloodhound-cli up'
alias bh-down='cd ~/Workspace/.bloodhound-ce && bloodhound-cli down'

# SpiderFoot OSINT bajo demanda en Docker
sf-start() {
  mkdir -p ~/Workspace/.spiderfoot
  docker run -d --rm --name spiderfoot \
    -p 127.0.0.1:5001:5001 \
    -v ~/Workspace/.spiderfoot:/var/lib/spiderfoot \
    spiderfoot:local && \
  echo "[+] SpiderFoot activo en http://127.0.0.1:5001"
}

sf-stop() {
  docker stop spiderfoot && echo "[*] SpiderFoot detenido."
}

# Havoc C2 (Teamserver + Client en Workspace)
havoc-ts() {
  cd ~/Workspace/Tools/Havoc && \
  ./havoc server --profile ./profiles/havoc.yaotl -v
}

havoc-client() {
  cd ~/Workspace/Tools/Havoc/client && \
  ./Havoc
}

# GoPhish bajo demanda en Docker (datos en Workspace cifrado)
gophish-start() {
  mkdir -p ~/Workspace/.gophish
  docker run -d --rm --name gophish \
    -p 127.0.0.1:3333:3333 \
    -p 127.0.0.1:8085:80 \
    -v ~/Workspace/.gophish:/opt/gophish/data \
    gophish/gophish:latest && \
  echo "[+] GoPhish activo en https://127.0.0.1:3333 (usuario: admin)" && \
  echo "[*] Ejecuta 'gophish-pass' para obtener la contraseña temporal inicial."
}

gophish-pass() {
  docker logs gophish 2>&1 | grep -i "Please login with" | tail -n 1
}

gophish-stop() {
  docker stop gophish && echo "[*] GoPhish detenido."
}
