#!/bin/bash

echo "--- Passo 4: testar conectividade ---"
echo "--- Passo 4: testar conectividade ---" >> $LOG

ip link show $INTERFACE | grep "state UP" >> $LOG
if [ $? -eq 0 ]; then
MENSAGEM="OK: interface $INTERFACE ativa"
else
MENSAGEM="FALHOU: interface $INTERFACE ativa"
fi
echo "$MENSAGEM"
echo "$MENSAGEM" >> $LOG

ip addr show $INTERFACE
ip addr show $INTERFACE >> $LOG
ip addr show $INTERFACE | grep -F "inet $IP/$PREFIXO " > /dev/null
if [ $? -eq 0 ]; then
MENSAGEM="OK: endereco $IP/$PREFIXO atribuido"
else
MENSAGEM="FALHOU: endereco $IP/$PREFIXO atribuido"
fi
echo "$MENSAGEM"
echo "$MENSAGEM" >> $LOG

ping -c 4 $GATEWAY >> $LOG 2>&1
if [ $? -eq 0 ]; then
MENSAGEM="OK: ping ao gateway $GATEWAY"
else
MENSAGEM="FALHOU: ping ao gateway $GATEWAY"
fi
echo "$MENSAGEM"
echo "$MENSAGEM" >> $LOG

ping -c 4 8.8.8.8 >> $LOG 2>&1
if [ $? -eq 0 ]; then
MENSAGEM="OK: ping ao endereco externo 8.8.8.8"
else
MENSAGEM="FALHOU: ping ao endereco externo 8.8.8.8"
fi
echo "$MENSAGEM"
echo "$MENSAGEM" >> $LOG

ping -c 2 google.com >> $LOG 2>&1
if [ $? -eq 0 ]; then
MENSAGEM="OK: resolucao de nomes DNS (google.com)"
else
MENSAGEM="FALHOU: resolucao de nomes DNS (google.com)"
fi
echo "$MENSAGEM"
echo "$MENSAGEM" >> $LOG
