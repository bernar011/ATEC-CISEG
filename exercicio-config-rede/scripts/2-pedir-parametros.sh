#!/bin/bash

echo "--- Passo 2: pedir parametros ---"
echo "--- Passo 2: pedir parametros ---" >> $LOG

CONTROLA=0
while [ $CONTROLA -eq 0 ]; do
echo "Indique o endereco IP (ex: 192.168.10.50)"
read IP
if [[ $IP =~ ^[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}$ ]]; then
CONTROLA=1
else
echo "ERRO: formato invalido, tente outra vez"
fi
done

CONTROLA=0
while [ $CONTROLA -eq 0 ]; do
echo "Indique o prefixo, de 1 a 32 (ex: 24)"
read PREFIXO
if [[ $PREFIXO =~ ^[0-9]{1,2}$ ]] && [ $PREFIXO -ge 1 ] && [ $PREFIXO -le 32 ]; then
CONTROLA=1
else
echo "ERRO: prefixo invalido, tente outra vez"
fi
done

CONTROLA=0
while [ $CONTROLA -eq 0 ]; do
echo "Indique o gateway (ex: 192.168.10.1)"
read GATEWAY
if [[ $GATEWAY =~ ^[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}$ ]]; then
CONTROLA=1
else
echo "ERRO: formato invalido, tente outra vez"
fi
done

CONTROLA=0
while [ $CONTROLA -eq 0 ]; do
echo "Indique o DNS primario (ex: 1.1.1.1)"
read DNS1
if [[ $DNS1 =~ ^[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}$ ]]; then
CONTROLA=1
else
echo "ERRO: formato invalido, tente outra vez"
fi
done

CONTROLA=0
while [ $CONTROLA -eq 0 ]; do
echo "Indique o DNS secundario (ex: 8.8.8.8)"
read DNS2
if [[ $DNS2 =~ ^[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}$ ]]; then
CONTROLA=1
else
echo "ERRO: formato invalido, tente outra vez"
fi
done

echo "Parametros: $IP/$PREFIXO gateway $GATEWAY dns $DNS1 $DNS2" >> $LOG
