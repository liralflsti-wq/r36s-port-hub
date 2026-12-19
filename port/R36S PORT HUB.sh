#!/bin/bash
# =============================================================================
#  R36S PORT HUB (BETA) - launcher
#  Ports para o R36S (dArkOS / ArkOS e derivados).
#  Usa o runtime LOVE 11.5 do PortMaster, do mesmo jeito que o KMP.
# =============================================================================

XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}
XDG_DATA_HOME_ORIG="$XDG_DATA_HOME"
# ambiente original do sistema (usado ao iniciar um port pelo hub)
PH_LD_SET=${LD_LIBRARY_PATH+1}; PH_LD_ORIG="$LD_LIBRARY_PATH"
PH_SDL_SET=${SDL_GAMECONTROLLERCONFIG+1}; PH_SDL_ORIG="$SDL_GAMECONTROLLERCONFIG"

# pasta onde este launcher esta: e a pasta de ports do sistema (vale para
# ArkOS, dArkOS, ArkOS4Clone, ROCKNIX, Knulli, muOS...)
SELF_DIR="$(cd "$(dirname "$0")" 2>/dev/null && pwd)"

if [ -d "/opt/system/Tools/PortMaster/" ]; then
  controlfolder="/opt/system/Tools/PortMaster"
elif [ -d "/opt/tools/PortMaster/" ]; then
  controlfolder="/opt/tools/PortMaster"
elif [ -d "$XDG_DATA_HOME/PortMaster/" ]; then
  controlfolder="$XDG_DATA_HOME/PortMaster"
elif [ -d "/mnt/mmc/MUOS/PortMaster/" ]; then
  controlfolder="/mnt/mmc/MUOS/PortMaster"            # muOS
elif [ -d "/mnt/sdcard/MUOS/PortMaster/" ]; then
  controlfolder="/mnt/sdcard/MUOS/PortMaster"         # muOS (cartao 2)
elif [ -d "/roms/ports/PortMaster/" ]; then
  controlfolder="/roms/ports/PortMaster"
else
  controlfolder="${SELF_DIR:-/roms/ports}/PortMaster"
fi

HAS_PM=0
if [ -f "$controlfolder/control.txt" ]; then
  source "$controlfolder/control.txt"
  [ -f "${controlfolder}/mod_${CFW_NAME}.txt" ] && source "${controlfolder}/mod_${CFW_NAME}.txt"
  get_controls
  HAS_PM=1
fi

# "directory" vem do control.txt (roms ou roms2). Sem PortMaster, assume roms.
directory=${directory:-roms}

# O hub fica junto deste launcher; sem a pasta dele ali, usa /<directory>/ports
PORTS_AUTO="/$directory/ports"
if [ -n "$SELF_DIR" ] && [ -d "$SELF_DIR/r36sporthub" ]; then PORTS_AUTO="$SELF_DIR"; fi
GAMEDIR="$PORTS_AUTO/r36sporthub"
# Pasta dos ports escolhida no hub (Configuracoes > Downloads > Pasta dos ports),
# para sistemas em que a deteccao automatica erra
read_ports_dir() {
  PORTS_DIR="$PORTS_AUTO"
  if [ -f "$GAMEDIR/conf/ports_dir.txt" ]; then
    PD_MAN=$(head -n 1 "$GAMEDIR/conf/ports_dir.txt" | tr -d '\r')
    [ -n "$PD_MAN" ] && [ -d "$PD_MAN" ] && PORTS_DIR="$PD_MAN"
  fi
  export PORTHUB_PORTS_DIR="$PORTS_DIR"
}
read_ports_dir
CONFDIR="$GAMEDIR/conf"

mkdir -p "$CONFDIR" "$GAMEDIR/tmp"
cd "$GAMEDIR" || exit 1

> "$GAMEDIR/log.txt" && exec > >(tee "$GAMEDIR/log.txt") 2>&1
echo "[launcher] R36S PORT HUB BETA - $(date)"
echo "[launcher] GAMEDIR=$GAMEDIR  PORTS=$PORTS_DIR  PortMaster=$HAS_PM ($controlfolder)"

# Dados do app (cache do catalogo, capas, registro de instalados)
export XDG_DATA_HOME="$CONFDIR"

# Informacoes que o app usa para saber onde instalar
export PORTHUB_XDG_ORIG="$XDG_DATA_HOME_ORIG"
[ -d "$controlfolder" ] && export PORTHUB_PM_DIR="$controlfolder"
export PORTHUB_DIR="$GAMEDIR"
# ambiente original do sistema: os downloads (bin/fetch.sh) rodam com ele, sem
# as bibliotecas do LOVE/PortMaster que o hub carrega
export PORTHUB_LD_ORIG="$PH_LD_ORIG"
if [ -n "$PH_LD_SET" ]; then export PORTHUB_LD_SET=1; else export PORTHUB_LD_SET=0; fi
export PORTHUB_PORTS_DIR="$PORTS_DIR"
export PORTHUB_PORTS_AUTO="$PORTS_AUTO"

rm -f "$CONFDIR/.restart_es"
rm -f "$CONFDIR/.run_tool"
rm -f "$CONFDIR/.run_port"
rm -f "$CONFDIR/.run_game"
rm -f "$CONFDIR/.power"
rm -f "$CONFDIR/.es_theme"
rm -f "$CONFDIR/.restart_app"

# -----------------------------------------------------------------------------
# Atualizacoes do hub (Configuracoes > Downloads e atualizacoes > Atualizacoes)
# O app grava um diario em backups/.journal:
#   state=applying -> a instalacao foi interrompida no meio: restaura o backup
#   state=pending  -> instalada; ao abrir, vira "booting"
#   state=booting  -> se o app fechar sem confirmar que abriu, restaura o backup
# So arquivos do hub ("R36S PORT HUB.sh" e r36sporthub/...) sao tocados.
# -----------------------------------------------------------------------------
PORTSD="$PORTS_AUTO"   # onde esta o hub (backups do update)
UPD_J="$GAMEDIR/backups/.journal"
upd_get() { sed -n "s/^$1=//p" "$UPD_J" 2>/dev/null | head -n 1; }
upd_restore() {
  id="$1"
  case "$id" in ""|.|..|*[!A-Za-z0-9._-]*) return 1 ;; esac
  B="$GAMEDIR/backups/$id"
  [ -d "$B/files" ] || [ -f "$B/added.txt" ] || return 1
  # arquivos que a atualizacao criou
  if [ -f "$B/added.txt" ]; then
    while IFS= read -r rel; do
      case "$rel" in ""|/*|*..*) continue ;; esac
      case "$rel" in "R36S PORT HUB.sh"|r36sporthub/*) rm -f -- "$PORTSD/$rel" ;; esac
    done < "$B/added.txt"
  fi
  # arquivos antigos de volta (copia + troca por renomeacao)
  if [ -d "$B/files" ]; then
    ( cd "$B/files" && find . -type f ) | while IFS= read -r f; do
      rel="${f#./}"
      case "$rel" in *..*) continue ;; esac
      case "$rel" in "R36S PORT HUB.sh"|r36sporthub/*) ;; *) continue ;; esac
      case "$rel" in r36sporthub/conf/*|r36sporthub/backups/*|r36sporthub/update/*|r36sporthub/gravacoes/*|r36sporthub/logs/*|r36sporthub/bios/*|r36sporthub/bios_url.txt) continue ;; esac
      dst="$PORTSD/$rel"
      mkdir -p "$(dirname "$dst")"
      cp -p "$B/files/$rel" "$dst.porthub_restore" && mv -f "$dst.porthub_restore" "$dst"
      case "$rel" in *.sh|r36sporthub/bin/*) chmod +x "$dst" 2>/dev/null ;; esac
    done
  fi
  sync
  return 0
}
upd_recover() {
  UPD_ID=$(upd_get backup)
  echo "[launcher] Atualizacao: restaurando a versao anterior (backup $UPD_ID; motivo: $1)"
  if upd_restore "$UPD_ID"; then
    { echo "from=$(upd_get from)"; echo "to=$(upd_get to)"; echo "package=$(upd_get package)"; echo "reason=$1"; } > "$GAMEDIR/backups/.last_recovery"
    rm -f "$UPD_J"
    sync
    return 0
  fi
  echo "[launcher] Atualizacao: backup $UPD_ID nao encontrado; nada foi restaurado"
  mv -f "$UPD_J" "$UPD_J.invalido" 2>/dev/null
  return 1
}
# R36 Hub OS (menu de recuperacao): volta para o ultimo backup feito antes de
# uma atualizacao do hub e sai, sem abrir o app
if [ "$1" = "--restaurar-ultimo-backup" ]; then
  LAST_B=$(ls -1dt "$GAMEDIR"/backups/*/ 2>/dev/null | head -n 1)
  LAST_ID=$(basename "${LAST_B%/}" 2>/dev/null)
  if [ -n "$LAST_ID" ] && upd_restore "$LAST_ID"; then
    rm -f "$UPD_J"
    echo "Versao anterior restaurada (backup $LAST_ID)."
    exit 0
  fi
  echo "Nenhum backup de atualizacao encontrado."
  exit 1
fi

case "$(upd_get state)" in
  applying) upd_recover "instalacao interrompida" ;;
  booting) upd_recover "a versao nova nao abriu" ;;
esac
UPD_RETRY=0

# O app pode pedir para abrir uma ferramenta externa (ex.: R36S Analog Tester).
# Ela roda com o app fechado (tela e controles livres) e, ao sair dela,
# o R36S PORT HUB abre de novo, na tela de onde a ferramenta foi chamada.
# Espera o jogo soltar a tela antes de abrir o hub de novo. Em alguns consoles
# (ex.: R36S Soy Sauce, com menos RAM) o emulador ainda esta fechando quando o
# comando volta; se o hub abrir nessa hora, fica com a tela preta (so a musica).
wait_display_free() {
  i=0
  while [ $i -lt 16 ] && pgrep -x 'retroarch|retroarch32|ppsspp|PPSSPPSDL|drastic|mupen64plus|flycast|duckstation|scummvm|dosbox|dosbox-pure|openbor|amiberry|hypseus|yabasanshiro|gzdoom|lzdoom|solarus-run|fake08|pico8_64|easyrpg-player|mednafen|melonDS|desmume|love' >/dev/null 2>&1; do
    sleep 0.5; i=$((i + 1))
  done
  [ $i -gt 0 ] && echo "[launcher] Esperou o jogo liberar a tela ($((i / 2)) s)"
  sleep 1
}

# --- LOVE 11.5 -----------------------------------------------------------------
LOVE_LOCAL=""
ensure_love() {
  LOVE_LOCAL=""
  [ "$HAS_PM" = "1" ] && [ -f "$controlfolder/runtimes/love_11.5/love.txt" ] && return 0
  BUNDLE="$GAMEDIR/runtime/love_11.5"
  if [ ! -f "$BUNDLE/love.aarch64" ]; then
    echo "[launcher] LOVE 11.5 ausente e a copia do hub tambem nao existe ($BUNDLE)"
    return 1
  fi
  [ -w /dev/tty1 ] && printf "\033c\n\n  R36S PORT HUB\n\n  Instalando o LOVE 11.5...\n" > /dev/tty1
  # 1) instala a copia do hub no PortMaster (fica para os outros ports tambem)
  if [ "$HAS_PM" = "1" ]; then
    DEST="$controlfolder/runtimes/love_11.5"
    for S in "" "$ESUDO"; do
      $S mkdir -p "$controlfolder/runtimes" 2>/dev/null || continue
      $S rm -rf "$DEST.tmp" 2>/dev/null
      if $S cp -r "$BUNDLE" "$DEST.tmp" 2>/dev/null && $S chmod +x "$DEST.tmp/love.aarch64" 2>/dev/null \
         && $S rm -rf "$DEST" 2>/dev/null && $S mv "$DEST.tmp" "$DEST" 2>/dev/null && [ -f "$DEST/love.txt" ]; then
        echo "[launcher] LOVE 11.5 ausente no PortMaster: instalada a copia do hub em $DEST"
        return 0
      fi
      $S rm -rf "$DEST.tmp" 2>/dev/null
    done
    echo "[launcher] nao consegui gravar o LOVE 11.5 em $controlfolder/runtimes; usando a copia do hub"
  fi
  # 2) roda da copia do hub (em /tmp, onde da para executar)
  for T in /tmp /dev/shm "$HOME/.cache"; do
    L="$T/r36sporthub-love_11.5"
    rm -rf "$L" 2>/dev/null
    if mkdir -p "$T" 2>/dev/null && cp -r "$BUNDLE" "$L" 2>/dev/null && chmod +x "$L/love.aarch64" 2>/dev/null \
       && [ -x "$L/love.aarch64" ]; then
      LOVE_LOCAL="$L"
      echo "[launcher] rodando com a copia do LOVE 11.5 do hub ($L)"
      return 0
    fi
  done
  return 1
}

while true; do
  read_ports_dir   # a pasta pode ter sido trocada no hub (reinicio do app)

  # versao recem-instalada: esta abertura precisa ser confirmada pelo app
  if [ "$(upd_get state)" = "pending" ]; then
    sed -i 's/^state=pending$/state=booting/' "$UPD_J" 2>/dev/null
    sync
  fi

  # LOVE 11.5: vem dentro do PortMaster (runtimes/love_11.5). Se faltar (PortMaster
  # incompleto ou apagado), o hub instala a propria copia (r36sporthub/runtime) no
  # PortMaster; se nao der para gravar la, roda direto dessa copia.
  ensure_love
  if [ -n "$LOVE_LOCAL" ]; then
    export SDL_GAMECONTROLLERCONFIG="$sdl_controllerconfig"
    [ "$HAS_PM" = "1" ] && [ -n "$GPTOKEYB" ] && $GPTOKEYB "love.aarch64" &
    env LD_LIBRARY_PATH="$LOVE_LOCAL/libs.aarch64:$LD_LIBRARY_PATH" "$LOVE_LOCAL/love.aarch64" "$GAMEDIR/game.love"
    LOVE_RC=$?
    [ "$HAS_PM" = "1" ] && pm_finish
  elif [ "$HAS_PM" = "1" ] && [ -f "$controlfolder/runtimes/love_11.5/love.txt" ]; then
    export LD_LIBRARY_PATH="$GAMEDIR/libs.${DEVICE_ARCH}:$LD_LIBRARY_PATH"
    export SDL_GAMECONTROLLERCONFIG="$sdl_controllerconfig"
    source "$controlfolder/runtimes/love_11.5/love.txt"

    $GPTOKEYB "$LOVE_GPTK" &
    pm_platform_helper "$LOVE_BINARY"
    $LOVE_RUN "$GAMEDIR/game.love"
    LOVE_RC=$?
    [ "$HAS_PM" = "1" ] && pm_finish
  elif command -v love >/dev/null 2>&1; then
    echo "[launcher] Runtime love_11.5 do PortMaster nao encontrado; usando 'love' do sistema."
    love "$GAMEDIR/game.love"
    LOVE_RC=$?
  else
    echo "[launcher] ERRO: runtime LOVE 11.5 nao encontrado (nem no PortMaster, nem a copia do hub)."
    echo "[launcher] Atualize ou reinstale o PortMaster (ele traz o LOVE 11.5) e abra o hub de novo."
    if [ -w /dev/tty1 ]; then
      printf "\033c\n\n  R36S PORT HUB\n\n  Runtime LOVE 11.5 nao encontrado.\n  Atualize ou reinstale o PortMaster\n  e abra o hub de novo.\n" > /dev/tty1
      sleep 6
    fi
    exit 1
  fi


  # O app fechou com erro (ex.: travou sem conseguir gravar o proprio registro):
  # guarda uma copia do log desta execucao em r36sporthub/logs/
  if [ -n "$LOVE_RC" ] && [ "$LOVE_RC" != "0" ]; then
    mkdir -p "$GAMEDIR/logs"
    LOGF="$GAMEDIR/logs/erro_$(date +%Y%m%d_%H%M%S)_saida.txt"
    { echo "R36S PORT HUB - o aplicativo fechou com o codigo $LOVE_RC"; echo "Data: $(date)"; echo "Sistema: $CFW_NAME  Arquitetura: $DEVICE_ARCH";
      echo "============================================================"; tail -n 200 "$GAMEDIR/log.txt"; } > "$LOGF" 2>/dev/null
    sed -i -E 's/(PASS |[Ss]enha[ =:]+|[Pp]assword[ =:]+|psk[ =:]+)[^ ]+/\1******/g' "$LOGF" 2>/dev/null
    echo "[launcher] Registro do erro salvo em $LOGF"
  fi
  LAST_LOVE_RC="${LOVE_RC:-0}"
  LOVE_RC=""

  # o app nao confirmou que a versao nova abriu: volta para a anterior e abre de novo
  if [ "$(upd_get state)" = "booting" ]; then
    if upd_recover "a versao nova fechou antes de abrir" && [ "$UPD_RETRY" = "0" ]; then
      UPD_RETRY=1
      continue
    fi
  fi

  # o app pediu para reiniciar (ex.: depois de instalar uma atualizacao)
  if [ -f "$CONFDIR/.restart_app" ]; then
    rm -f "$CONFDIR/.restart_app"
    echo "[launcher] Reiniciando o R36S PORT HUB"
    continue
  fi

  # o app pediu para abrir um jogo da Biblioteca (emuladores). Linha 1: sistema
  # (para voltar ao mesmo lugar); linha 2: o comando do es_systems.cfg ja com
  # %ROM%/%EMULATOR%/%CORE% preenchidos pelo app (igual ao EmulationStation).
  if [ -f "$CONFDIR/.run_game" ]; then
    GAME_SYS=$(sed -n 1p "$CONFDIR/.run_game" 2>/dev/null | tr -cd 'A-Za-z0-9_-')
    GAME_CMD=$(sed -n 2p "$CONFDIR/.run_game" 2>/dev/null)
    rm -f "$CONFDIR/.run_game"
    if [ -n "$GAME_CMD" ]; then
      echo "[launcher] Abrindo jogo ($GAME_SYS): $GAME_CMD"
      sync
      PLAY_T0=$(date +%s)   # tempo de jogo: o app soma na volta
      (
        cd "${HOME:-/home/ark}" 2>/dev/null || cd /
        unset PORTHUB_DIR PORTHUB_PORTS_DIR PORTHUB_PORTS_AUTO PORTHUB_PM_DIR PORTHUB_XDG_ORIG PORTHUB_RETURN
        export XDG_DATA_HOME="$XDG_DATA_HOME_ORIG"
        if [ -n "$PH_LD_SET" ]; then export LD_LIBRARY_PATH="$PH_LD_ORIG"; else unset LD_LIBRARY_PATH; fi
        if [ -n "$PH_SDL_SET" ]; then export SDL_GAMECONTROLLERCONFIG="$PH_SDL_ORIG"; else unset SDL_GAMECONTROLLERCONFIG; fi
        bash -c "$GAME_CMD"
      )
      GAME_RC=$?
      echo "$PLAY_T0 $(date +%s)" > "$CONFDIR/.play_time" 2>/dev/null
      sync
      echo "[launcher] Jogo encerrado (codigo $GAME_RC); voltando ao R36S PORT HUB"
      wait_display_free
      export PORTHUB_RETURN="game|$GAME_SYS"
    fi
    continue
  fi

  # o app pediu para iniciar um port (Detalhes do port > INICIAR). So um script
  # .sh que existe na raiz da pasta de ports; roda com o ambiente original do
  # sistema e, ao sair do jogo, o R36S PORT HUB abre de novo na pagina do port.
  if [ -f "$CONFDIR/.run_port" ]; then
    PORT_REQ=$(head -n 1 "$CONFDIR/.run_port" 2>/dev/null)
    rm -f "$CONFDIR/.run_port"
    PORT_SH=${PORT_REQ%%|*}
    PORT_ID=$(printf '%s' "${PORT_REQ#*|}" | tr -cd 'A-Za-z0-9_-')
    PORTS_ROOT="$PORTS_DIR"
    case "$PORT_SH" in
      ""|*/*|*..*) PORT_SH="" ;;
      *.sh|*.SH) ;;
      *) PORT_SH="" ;;
    esac
    if [ -n "$PORT_SH" ] && [ -f "$PORTS_ROOT/$PORT_SH" ]; then
      echo "[launcher] Iniciando port: $PORT_SH"
      sync
      PLAY_T0=$(date +%s)   # tempo de jogo: o app soma na volta
      (
        cd "$PORTS_ROOT" || exit 1
        unset PORTHUB_DIR PORTHUB_PORTS_DIR PORTHUB_PORTS_AUTO PORTHUB_PM_DIR PORTHUB_XDG_ORIG PORTHUB_RETURN
        export XDG_DATA_HOME="$XDG_DATA_HOME_ORIG"
        if [ -n "$PH_LD_SET" ]; then export LD_LIBRARY_PATH="$PH_LD_ORIG"; else unset LD_LIBRARY_PATH; fi
        if [ -n "$PH_SDL_SET" ]; then export SDL_GAMECONTROLLERCONFIG="$PH_SDL_ORIG"; else unset SDL_GAMECONTROLLERCONFIG; fi
        bash "./$PORT_SH"
      )
      PORT_RC=$?
      echo "$PLAY_T0 $(date +%s)" > "$CONFDIR/.play_time" 2>/dev/null
      sync
      echo "[launcher] Port encerrado (codigo $PORT_RC); voltando ao R36S PORT HUB"
      wait_display_free
      export PORTHUB_RETURN="port|$PORT_ID"
    else
      echo "[launcher] Pedido de port ignorado (script invalido): $PORT_REQ"
    fi
    continue
  fi

  [ -f "$CONFDIR/.run_tool" ] || break
  TOOL_REQ=$(head -n 1 "$CONFDIR/.run_tool" 2>/dev/null)
  rm -f "$CONFDIR/.run_tool"
  TOOL_ID=${TOOL_REQ%%|*}
  case "$TOOL_ID" in
    analog_tester) TOOL_SH="$GAMEDIR/tools/R36S_Analog_Tester.sh" ;;
    *) TOOL_SH="" ;;
  esac
  [ -n "$TOOL_SH" ] && [ -f "$TOOL_SH" ] || break
  echo "[launcher] Abrindo ferramenta: $TOOL_ID"
  bash "$TOOL_SH"
  echo "[launcher] Ferramenta encerrada; voltando ao R36S PORT HUB"
  export PORTHUB_RETURN="$TOOL_REQ"
done

# R36 Hub OS: nao ha EmulationStation para reiniciar (a interface e o proprio hub)
if [ "$R36HUBOS" = "1" ]; then rm -f "$CONFDIR/.restart_es" "$CONFDIR/.es_theme"; fi

# O app pede para reiniciar o EmulationStation (para a lista de Ports atualizar)
if [ -f "$CONFDIR/.restart_es" ] && [ ! -f "$CONFDIR/.power" ]; then
  rm -f "$CONFDIR/.restart_es"
  # Loja de Temas pediu para ativar um tema: o ThemeSet do es_settings.cfg (o mesmo
  # que o menu do EmulationStation grava) so e trocado com o EmulationStation parado,
  # porque ele guarda as configuracoes na memoria. Backup antes; se a troca nao
  # conferir, o arquivo original volta.
  THEME_REQ=""
  if [ -f "$CONFDIR/.es_theme" ]; then
    THEME_REQ=$(head -n 1 "$CONFDIR/.es_theme" | tr -cd 'A-Za-z0-9._-')
    rm -f "$CONFDIR/.es_theme"
    # so um tema que existe numa pasta de temas do EmulationStation
    THEME_OK=""
    for TD in /etc/emulationstation/themes "${HOME:-/home/ark}/.emulationstation/themes" "/$directory/themes"; do
      [ -n "$THEME_REQ" ] && [ -d "$TD/$THEME_REQ" ] && THEME_OK=1
    done
    [ -n "$THEME_OK" ] || THEME_REQ=""
  fi
  echo "[launcher] Reiniciando EmulationStation... ${THEME_REQ:+(tema: $THEME_REQ)}"
  sync
  if [ -n "$THEME_REQ" ]; then
    # A troca precisa do EmulationStation parado, mas este launcher e filho dele:
    # um "systemctl stop" aqui mataria o proprio launcher (e o EmulationStation
    # nao voltaria). Por isso a troca roda numa unidade separada do systemd.
    ESCFG="${HOME:-/home/ark}/.emulationstation/es_settings.cfg"
    [ -f "$ESCFG" ] || ESCFG="/home/ark/.emulationstation/es_settings.cfg"
    APPLY="$GAMEDIR/bin/es_theme_apply.sh"
    if command -v systemd-run >/dev/null 2>&1 && [ -f "$APPLY" ] \
        && sudo -n systemd-run --no-block --collect --unit="porthub-es-theme-$$" \
             /bin/bash "$APPLY" "$THEME_REQ" "$ESCFG" "$CONFDIR" >/dev/null 2>&1; then
      echo "[launcher] Tema sendo aplicado fora do EmulationStation (systemd-run)"
    else
      # sem systemd-run/sudo: so reinicia, sem trocar o tema (nada fica parado)
      echo "[launcher] systemd-run indisponivel: tema NAO aplicado; reiniciando o EmulationStation"
      ( sleep 1; sudo systemctl restart emulationstation 2>/dev/null || systemctl restart emulationstation ) &
    fi
  else
    ( sleep 1; sudo systemctl restart emulationstation 2>/dev/null || systemctl restart emulationstation ) &
  fi
fi

# O app pede para desligar ou reiniciar o console (Sair -> Desligar/Reiniciar console).
# So acontece depois que o app fechou; grava o cartao antes.
if [ -f "$CONFDIR/.power" ]; then
  POWER_REQ=$(head -n 1 "$CONFDIR/.power" 2>/dev/null)
  rm -f "$CONFDIR/.power" "$CONFDIR/.restart_es"
  case "$POWER_REQ" in
    poweroff|reboot)
      echo "[launcher] Pedido do app: $POWER_REQ"
      sync
      sleep 1
      sudo -n systemctl "$POWER_REQ" 2>/dev/null \
        || sudo -n "$POWER_REQ" 2>/dev/null \
        || systemctl "$POWER_REQ" 2>/dev/null \
        || "$POWER_REQ"
      ;;
  esac
fi

# codigo de saida do app (o supervisor do R36 Hub OS usa para detectar falhas)
exit "${LAST_LOVE_RC:-0}"
