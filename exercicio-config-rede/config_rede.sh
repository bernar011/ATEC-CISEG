#!/bin/bash

LOG=logs/config_rede.log

if [ $EUID -ne 0 ]; then
echo "ERRO: tem de executar como root (sudo ./config_rede.sh)"
exit 1
fi

echo "Inicio da execucao: $(date)" > $LOG

source scripts/1-identificar-interface.sh
source scripts/2-pedir-parametros.sh
source scripts/3-aplicar-configuracao.sh
source scripts/4-testar-conectividade.sh
source scripts/5-resumo.sh
