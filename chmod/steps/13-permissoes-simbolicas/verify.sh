#!/bin/bash

ARQUIVO="/dados/suporte/atendimentos.txt"

if [ ! -f "$ARQUIVO" ]; then
    echo "ERRO: O arquivo $ARQUIVO não foi encontrado."
    exit 1
fi

PERMISSOES=$(stat -c '%a' "$ARQUIVO") || exit 1

if [ "$PERMISSOES" = "664" ]; then
    echo "SUCESSO: As permissões do arquivo são rw-rw-r--."
    exit 0
else
    echo "ERRO: As permissões do arquivo devem ser 664; valor atual: $PERMISSOES."
    exit 1
fi
