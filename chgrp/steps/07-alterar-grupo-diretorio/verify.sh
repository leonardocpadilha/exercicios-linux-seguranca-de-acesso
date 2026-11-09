#!/bin/bash

DIRETORIO="/dados/manutencao"

if [ ! -d "$DIRETORIO" ]; then
    echo "ERRO: O diretório $DIRETORIO não foi encontrado."
    exit 1
fi

GRUPO=$(stat -c '%G' "$DIRETORIO") || exit 1

if [ "$GRUPO" = "suporte" ]; then
    echo "SUCESSO: O diretório pertence ao grupo suporte."
    exit 0
else
    echo "ERRO: O diretório ainda não pertence ao grupo suporte."
    exit 1
fi
