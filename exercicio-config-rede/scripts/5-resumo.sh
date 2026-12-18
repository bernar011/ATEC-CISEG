#!/bin/bash

RESUMO="--- Passo 5: resumo ---
Interface: $INTERFACE
IP/prefixo: $IP/$PREFIXO
Gateway: $GATEWAY
DNS primario: $DNS1
DNS secundario: $DNS2"

echo "$RESUMO"
echo "$RESUMO" >> $LOG
