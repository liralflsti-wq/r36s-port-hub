#!/bin/sh
# R36S PORT HUB - auxiliar de download (curl com fallback para wget)
#
# Uso:
#   fetch.sh get  URL SAIDA ARQ_PID ARQ_RC [MAX_SEGUNDOS] [TENTATIVAS]
#       Baixa URL para SAIDA. Grava o PID do processo de download em ARQ_PID
#       (para permitir cancelar) e o codigo de saida final em ARQ_RC.
#       Tenta retomar (-C -) em quedas de conexao, ate 3 tentativas.
#   fetch.sh head URL
#       Imprime o tamanho (Content-Length) final do arquivo, se o servidor informar.
#   fetch.sh part URL SAIDA BYTES
#       Baixa so o comeco do arquivo (os primeiros BYTES), para ler o manifesto
#       de um pacote .zip sem baixar tudo. Codigo de saida 0 se gravou algo.
#
# Codigos em ARQ_RC: 0 = ok; 143/137 = cancelado; outros = erro do curl/wget.
# FETCH_CONN=N no ambiente (get): acelerador. Arquivos grandes sao baixados em
# N partes ao mesmo tempo (uma conexao por parte) e juntados no fim; se o
# servidor nao aceitar partes, ou algo falhar, cai no download normal.
# FETCH_MODEFILE=arquivo: grava o modo usado, para o hub avisar o usuario:
#   "accel N" (acelerado) ou "normal MOTIVO" (small, noranges, nosize,
#   resume, nocurl, stalled, failed, badsize) e "join N" enquanto junta as
#   partes no fim.
# FETCH_IPV4=1 no ambiente: so IPv4 (redes com IPv6 anunciado mas sem rota
# fazem a conexao travar ate o tempo limite).

# roda com as bibliotecas originais do sistema (o hub roda dentro do LOVE do
# PortMaster, que poe bibliotecas proprias no LD_LIBRARY_PATH)
case "${PORTHUB_LD_SET:-}" in
  1) export LD_LIBRARY_PATH="$PORTHUB_LD_ORIG" ;;
  0) unset LD_LIBRARY_PATH ;;
esac
unset LD_PRELOAD

MODE="$1"
URL="$2"
# rastro para o suporte: com FETCH_TRACE=arquivo, cada etapa vai para ele
ftrace() { [ -n "${FETCH_TRACE:-}" ] && echo "$(date '+%H:%M:%S') [$$] $*" >> "$FETCH_TRACE" 2>/dev/null; return 0; }
ftrace "inicio: $MODE $URL (sh=$(readlink /bin/sh 2>/dev/null))"
UA="Mozilla/5.0 (R36S-PORT-HUB/BETA)"

have() { command -v "$1" >/dev/null 2>&1; }
V4C=""; V4W=""
if [ "${FETCH_IPV4:-0}" = "1" ]; then V4C="-4"; V4W="-4"; fi

# Erros de TLS/certificado: consoles com relogio/certificados antigos falham aqui.
is_tls_error() {
  case "$1" in 35|51|53|54|58|59|60|77|83|90|91) return 0 ;; esac
  return 1
}

if [ "$MODE" = "head" ]; then
  if have curl; then
    OUT=$(curl -sIL --max-time 20 -A "$UA" "$URL" 2>/dev/null)
    RC=$?
    if is_tls_error "$RC"; then OUT=$(curl -sIL -k --max-time 20 -A "$UA" "$URL" 2>/dev/null); fi
    echo "$OUT" | tr -d '\r' | grep -i '^content-length:' | tail -n 1 | awk '{print $2}'
  elif have wget; then
    wget --spider -S --no-check-certificate -T 20 -U "$UA" "$URL" 2>&1 | tr -d '\r' \
      | grep -i 'content-length:' | tail -n 1 | awk '{print $2}'
  fi
  exit 0
fi

if [ "$MODE" = "part" ]; then
  OUTFILE="$3"
  BYTES="${4:-262144}"
  LAST=$((BYTES - 1))
  rm -f "$OUTFILE"
  if have curl; then
    curl -L -s --connect-timeout 20 --max-time 40 -r "0-$LAST" -A "$UA" "$URL" 2>/dev/null | head -c "$BYTES" > "$OUTFILE"
    if [ ! -s "$OUTFILE" ]; then
      curl -L -s -k --connect-timeout 20 --max-time 40 -r "0-$LAST" -A "$UA" "$URL" 2>/dev/null | head -c "$BYTES" > "$OUTFILE"
    fi
  elif have wget; then
    wget -q -O - --no-check-certificate -T 30 -U "$UA" "$URL" 2>/dev/null | head -c "$BYTES" > "$OUTFILE"
  fi
  [ -s "$OUTFILE" ] && exit 0
  exit 1
fi

if [ "$MODE" != "get" ]; then
  echo "modo invalido" >&2
  exit 2
fi

OUTFILE="$3"
PIDFILE="$4"
RCFILE="$5"
MAXT="${6:-0}"
TRIES="${7:-4}"

rm -f "$RCFILE"
mkdir -p "$(dirname "$OUTFILE")" 2>/dev/null

trap 'echo 143 > "$RCFILE"; exit 143' TERM INT

# Roda um comando em primeiro plano gravando o PID dele em ARQ_PID (para o
# app poder cancelar). Antes o download ia para segundo plano (&) e o script
# esperava com "wait": em alguns sistemas (ex.: ArkOS4Clone, ArkOS AeUX), o
# processo aberto de dentro do hub herda um estado em que esse "wait" nunca
# volta, e o download ficava "carregando" para sempre.
run_fg() {
  ftrace "rodando: $1"
  sh -c 'echo $$ > "$1"; shift; exec "$@"' fetchdl "$PIDFILE" "$@"
  R=$?
  ftrace "terminou: $1 codigo $R"
  return $R
}

run_dl() {
  # $1 = extra flags (ex.: -k)
  if have curl; then
    if [ "$MAXT" -gt 0 ] 2>/dev/null; then MT="--max-time $MAXT"; else MT=""; fi
    if [ -s "$OUTFILE" ]; then RESUME="-C -"; else RESUME=""; fi
    # shellcheck disable=SC2086
    run_fg curl $V4C -L -f -s -S --connect-timeout 20 --speed-limit 1 --speed-time 60 $MT $RESUME $1 \
      -A "$UA" -o "$OUTFILE" "$URL"
    return $?
  elif have wget; then
    W=""
    [ -n "$1" ] && W="--no-check-certificate"
    # shellcheck disable=SC2086
    run_fg wget $V4W -q -c -T 30 $W -U "$UA" -O "$OUTFILE" "$URL"
    return $?
  else
    echo 127 > "$RCFILE"
    exit 127
  fi
}

# ---------------------------------------------------------------------------
# Acelerador (FETCH_CONN): N conexoes, cada uma com um pedaco (Range) do
# arquivo em OUTFILE.pN. Nada de "wait" (travava em alguns ArkOS): cada parte
# grava o proprio codigo em OUTFILE.rN e o script so confere esses arquivos.
# Devolve 0 = baixou e juntou; 143 = cancelado; 1 = nao deu (download normal).
ACC_MIN=16777216   # so vale a pena a partir de 16 MB
setmode() { [ -n "$FETCH_MODEFILE" ] && echo "$*" > "$FETCH_MODEFILE"; return 0; }
acc_cleanup() {
  i=1
  while [ $i -le "$NCONN" ]; do
    P=$(cat "$OUTFILE.k$i" 2>/dev/null); [ -n "$P" ] && kill "$P" 2>/dev/null
    rm -f "$OUTFILE.p$i" "$OUTFILE.r$i" "$OUTFILE.k$i"
    i=$((i + 1))
  done
  rm -f "$OUTFILE.hdr"
}
acc_kill() {
  i=1
  while [ $i -le "$NCONN" ]; do
    P=$(cat "$OUTFILE.k$i" 2>/dev/null); [ -n "$P" ] && kill "$P" 2>/dev/null
    i=$((i + 1))
  done
}
acc_part_range() { # $1 = parte -> "inicio fim"
  PS=$(( (TOTAL / NCONN) * ($1 - 1) ))
  if [ "$1" -eq "$NCONN" ]; then PE=$((TOTAL - 1)); else PE=$(( (TOTAL / NCONN) * $1 - 1 )); fi
  echo "$PS $PE"
}
acc_start_part() { # $1 = parte; baixa (ou continua) a parte em segundo plano
  N=$1
  set -- $(acc_part_range "$N")
  HAVE=$(wc -c < "$OUTFILE.p$N" 2>/dev/null || echo 0)
  FROM=$(( $1 + HAVE ))
  rm -f "$OUTFILE.r$N"
  if [ "$FROM" -gt "$2" ]; then echo 0 > "$OUTFILE.r$N"; return; fi
  # o sh de fora grava o codigo de saida em .rN; o de dentro grava o PID do
  # curl em .kN (para cancelar) e vira o curl (exec); a parte cresce em .pN
  # shellcheck disable=SC2086
  sh -c 'K=$1; O=$2; R=$3; shift 3
         sh -c '\''echo $$ > "$0"; exec "$@"'\'' "$K" "$@" >> "$O"
         echo $? > "$R"' accpart "$OUTFILE.k$N" "$OUTFILE.p$N" "$OUTFILE.r$N" \
    curl $V4C $ACC_K -f -s -S --connect-timeout 20 --speed-limit 1 --speed-time 60 \
    -r "$FROM-$2" -A "$UA" "$EFF" </dev/null 2>/dev/null &
}
accelerate() {
  NCONN="${FETCH_CONN:-0}"
  case "$NCONN" in ''|*[!0-9]*) return 1 ;; esac
  [ "$NCONN" -ge 2 ] || return 1
  [ "$NCONN" -le 8 ] || NCONN=8
  have curl || { setmode normal nocurl; return 1; }
  [ -s "$OUTFILE" ] && { setmode normal resume; return 1; }   # retomada de um download normal
  ACC_K=""
  # pede 1 byte: descobre o endereco final (redirecionamentos), o tamanho e
  # se o servidor aceita partes (206 + Content-Range)
  EFF=$(curl $V4C -s -L -r 0-0 --connect-timeout 20 --max-time 30 -A "$UA" -D "$OUTFILE.hdr" -o /dev/null \
        -w '%{http_code} %{url_effective}' "$URL" 2>/dev/null)
  if is_tls_error "$?"; then
    ACC_K="-k"
    EFF=$(curl $V4C -s -k -L -r 0-0 --connect-timeout 20 --max-time 30 -A "$UA" -D "$OUTFILE.hdr" -o /dev/null \
          -w '%{http_code} %{url_effective}' "$URL" 2>/dev/null)
  fi
  CODE=${EFF%% *}; EFF=${EFF#* }
  TOTAL=$(tr -d '\r' < "$OUTFILE.hdr" 2>/dev/null | grep -i '^content-range:' | tail -n 1 | sed 's|.*/||')
  rm -f "$OUTFILE.hdr"
  case "$TOTAL" in ''|*[!0-9]*) TOTAL=0 ;; esac
  if [ "$CODE" != "206" ] || [ "$TOTAL" -lt "$ACC_MIN" ] || [ -z "$EFF" ]; then
    ftrace "acelerador: nao (http $CODE, tamanho $TOTAL)"
    if [ "$CODE" = "206" ] && [ "$TOTAL" -gt 0 ]; then setmode normal small
    elif [ "$CODE" = "200" ]; then setmode normal noranges
    else setmode normal nosize; fi
    return 1
  fi
  ftrace "acelerador: $NCONN partes de $TOTAL bytes"
  setmode accel "$NCONN"
  echo "[fetch] acelerador: $NCONN conexoes, $TOTAL bytes" >&2
  echo $$ > "$PIDFILE"                 # cancelar = matar este script
  trap 'acc_kill; acc_cleanup; echo 143 > "$RCFILE"; exit 143' TERM INT
  i=1; while [ $i -le "$NCONN" ]; do rm -f "$OUTFILE.p$i"; : > "$OUTFILE.p$i"; acc_start_part $i; i=$((i + 1)); done
  RETRY=0; LASTSUM=-1; STALL=0
  while :; do
    sleep 1
    SUM=0; DONE=0; BAD=""
    i=1
    while [ $i -le "$NCONN" ]; do
      SZ=$(wc -c < "$OUTFILE.p$i" 2>/dev/null || echo 0); SUM=$((SUM + SZ))
      if [ -s "$OUTFILE.r$i" ]; then
        R=$(cat "$OUTFILE.r$i")
        set -- $(acc_part_range $i); WANT=$(( $2 - $1 + 1 ))
        if [ "$R" = "0" ] && [ "$SZ" -eq "$WANT" ]; then DONE=$((DONE + 1)); else BAD="$BAD $i"; fi
      fi
      i=$((i + 1))
    done
    [ "$DONE" -eq "$NCONN" ] && break
    # parte que falhou: continua de onde parou (ate 6 vezes no total)
    for b in $BAD; do
      RETRY=$((RETRY + 1))
      if [ $RETRY -gt 6 ]; then ftrace "acelerador: partes falharam"; setmode normal failed; acc_kill; acc_cleanup; trap 'echo 143 > "$RCFILE"; exit 143' TERM INT; return 1; fi
      ftrace "acelerador: retomando parte $b (codigo $(cat "$OUTFILE.r$b"))"
      sleep 1; acc_start_part "$b"
    done
    # nada chegou em 45 s (ex.: sistema que nao roda processos em segundo plano)
    if [ "$SUM" -eq "$LASTSUM" ]; then STALL=$((STALL + 1)); else STALL=0; LASTSUM=$SUM; fi
    if [ $STALL -ge 45 ]; then ftrace "acelerador: parado; voltando ao normal"; setmode normal stalled; acc_kill; acc_cleanup; trap 'echo 143 > "$RCFILE"; exit 143' TERM INT; return 1; fi
  done
  # junta as partes. A 1a parte vira o arquivo final so com uma troca de nome
  # (instantaneo); as outras sao copiadas no fim dele e apagadas uma a uma,
  # para nao ocupar o dobro. Num cartao lento, varios GB levam alguns minutos:
  # o "join" avisa o hub para mostrar "Juntando as partes".
  setmode join "$NCONN"
  ftrace "acelerador: juntando as partes"
  mv -f "$OUTFILE.p1" "$OUTFILE" || { acc_cleanup; rm -f "$OUTFILE"; echo 23 > "$RCFILE"; exit 23; }
  rm -f "$OUTFILE.r1" "$OUTFILE.k1"
  i=2
  while [ $i -le "$NCONN" ]; do
    cat "$OUTFILE.p$i" >> "$OUTFILE" || { acc_cleanup; rm -f "$OUTFILE"; echo 23 > "$RCFILE"; exit 23; }
    rm -f "$OUTFILE.p$i" "$OUTFILE.r$i" "$OUTFILE.k$i"
    i=$((i + 1))
  done
  [ "$(wc -c < "$OUTFILE")" -eq "$TOTAL" ] || { ftrace "acelerador: tamanho final errado"; setmode normal badsize; rm -f "$OUTFILE"; trap 'echo 143 > "$RCFILE"; exit 143' TERM INT; return 1; }
  ftrace "acelerador: concluido"
  return 0
}

if accelerate; then
  ftrace "fim: codigo 0 (acelerado)"
  echo 0 > "$RCFILE"
  exit 0
fi

ATTEMPT=0
FLAGS=""
RC=1
while [ $ATTEMPT -lt "$TRIES" ]; do
  ATTEMPT=$((ATTEMPT + 1))
  run_dl "$FLAGS"
  RC=$?
  [ $RC -eq 0 ] && break
  # cancelado (SIGTERM/SIGKILL)
  if [ $RC -eq 143 ] || [ $RC -eq 137 ] || [ $RC -eq 130 ]; then break; fi
  if is_tls_error "$RC" && [ -z "$FLAGS" ]; then
    echo "[fetch] erro TLS ($RC); tentando novamente sem verificar certificado" >&2
    FLAGS="-k"
    continue
  fi
  # 33 = servidor nao aceita retomar: recomeca do zero
  if [ $RC -eq 33 ]; then rm -f "$OUTFILE"; continue; fi
  # quedas de conexao/tempo esgotado: tenta retomar
  case "$RC" in 7|18|28|52|55|56|92|4) sleep 2; continue ;; esac
  break
done

# curl falhou de um jeito que nao e de rede (versao antiga, opcao nao
# suportada...): uma ultima tentativa com o wget, se existir
if [ $RC -ne 0 ] && [ $RC -ne 143 ] && [ $RC -ne 137 ] && [ $RC -ne 130 ] && have curl && have wget; then
  echo "[fetch] curl falhou ($RC); tentando com o wget" >&2
  rm -f "$OUTFILE"
  run_fg wget $V4W -q -T 30 --no-check-certificate -U "$UA" -O "$OUTFILE" "$URL" && RC=0
fi

ftrace "fim: codigo $RC"
echo "$RC" > "$RCFILE"
exit "$RC"
