#!/bin/bash

echo "--- Passo 1: identificar interface ---"
echo "--- Passo 1: identificar interface ---" >> $LOG

ip -br link
ip -br link >> $LOG

CONTROLA=0
while [ $CONTROLA -eq 0 ]; do
echo "Indique a interface a configurar (ex: ens33)"
read INTERFACE
ip link show dev "$INTERFACE" > /dev/null 2>&1
if [ $? -eq 0 ]; then
CONTROLA=1
else
echo "ERRO: a interface nao existe, tente outra vez"
fi
done

echo "Interface escolhida: $INTERFACE" >> $LOG
