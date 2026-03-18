#!/bin/bash

# =============================
# CONFIGURAÇÕES
# =============================
URL="https://script.google.com/macros/s/AKfycbxd1krrcPEbFgFX4exo174l3C62x6jog7flGvG_108iw6BzC6rq3v54wHQODy1FuAj8aQ/exec"
ESCOLA="EEMTI MJM"
ID_ESCOLA="6"

# =============================
# COLETA DE DADOS
# =============================
HOST=$(hostname 2>/dev/null || echo "unknown")

USUARIO_ATIVO=$(loginctl list-sessions 2>/dev/null | awk 'NR>1 && $3!="" {print $3; exit}')
USUARIO=$(getent passwd "$USUARIO_ATIVO" 2>/dev/null | cut -d: -f5 | cut -d, -f1)
[ -z "$USUARIO" ] && USUARIO="unknown"

MAC=$(ip link 2>/dev/null | awk '/ether/ {print $2; exit}')
[ -z "$MAC" ] && MAC="UNKNOWN"

IP_LOCAL=$(hostname -I 2>/dev/null | awk '{print $1}')
[ -z "$IP_LOCAL" ] && IP_LOCAL="0.0.0.0"

IP_EXTERNO=$(curl -s --max-time 3 https://api.ipify.org)
[ -z "$IP_EXTERNO" ] && IP_EXTERNO="0.0.0.0"

SO="Linux"
VERSAO_SO=$(grep PRETTY_NAME /etc/os-release 2>/dev/null | cut -d= -f2 | tr -d '"')
[ -z "$VERSAO_SO" ] && VERSAO_SO="Unknown"

# =============================
# ENVIO
# =============================
curl -L -s -X POST \
  -H "Content-Type: application/json" \
  -d "{
    \"ID_Escola\": \"$ID_ESCOLA\",
    \"Escola\": \"$ESCOLA\",
    \"Usuario\": \"$USUARIO\",
    \"MAC\": \"$MAC\",
    \"IP_Local\": \"$IP_LOCAL\",
    \"IP_Externo\": \"$IP_EXTERNO\",
    \"Sistema_Operacional\": \"$SO\",
    \"Versao_SO\": \"$VERSAO_SO\"
  }" \
  "$URL"
