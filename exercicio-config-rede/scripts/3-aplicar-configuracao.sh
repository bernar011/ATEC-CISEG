#!/bin/bash

echo "--- Passo 3: aplicar configuracao ---"
echo "--- Passo 3: aplicar configuracao ---" >> $LOG

ip link set $INTERFACE up >> $LOG 2>&1
if [ $? -eq 0 ]; then
MENSAGEM="SUCESSO: interface $INTERFACE ativada"
else
MENSAGEM="ERRO: nao foi possivel ativar a interface $INTERFACE"
fi
echo "$MENSAGEM"
echo "$MENSAGEM" >> $LOG

ip addr flush dev $INTERFACE >> $LOG 2>&1
if [ $? -eq 0 ]; then
MENSAGEM="SUCESSO: enderecos antigos removidos"
else
MENSAGEM="ERRO: nao foi possivel remover os enderecos antigos"
fi
echo "$MENSAGEM"
echo "$MENSAGEM" >> $LOG

ip addr add $IP/$PREFIXO dev $INTERFACE >> $LOG 2>&1
if [ $? -eq 0 ]; then
MENSAGEM="SUCESSO: endereco $IP/$PREFIXO atribuido"
else
MENSAGEM="ERRO: nao foi possivel atribuir o endereco $IP/$PREFIXO"
fi
echo "$MENSAGEM"
echo "$MENSAGEM" >> $LOG

ip route replace default via $GATEWAY >> $LOG 2>&1
if [ $? -eq 0 ]; then
MENSAGEM="SUCESSO: gateway $GATEWAY configurado"
else
MENSAGEM="ERRO: nao foi possivel configurar o gateway $GATEWAY"
fi
echo "$MENSAGEM"
echo "$MENSAGEM" >> $LOG

command -v resolvectl > /dev/null
if [ $? -eq 0 ]; then
resolvectl dns $INTERFACE $DNS1 $DNS2 >> $LOG 2>&1
else
echo "nameserver $DNS1" > /etc/resolv.conf && echo "nameserver $DNS2" >> /etc/resolv.conf
fi
if [ $? -eq 0 ]; then
MENSAGEM="SUCESSO: DNS $DNS1 e $DNS2 configurados"
else
MENSAGEM="ERRO: nao foi possivel configurar os DNS"
fi
echo "$MENSAGEM"
echo "$MENSAGEM" >> $LOG
