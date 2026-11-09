#!/bin/bash

ARQUIVO="/dados/config/maquinas.cfg"

if [ ! -f "$ARQUIVO" ]; then
    echo "ERRO: O arquivo $ARQUIVO não foi encontrado."
    exit 1
fi

GRUPO=$(stat -c '%G' "$ARQUIVO") || exit 1

if [ "$GRUPO" = "tecnicos" ]; then
    echo "SUCESSO: O arquivo pertence ao grupo tecnicos."
    exit 0
else
    echo "ERRO: O arquivo ainda não pertence ao grupo tecnicos."
    exit 1
fi
