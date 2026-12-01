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
