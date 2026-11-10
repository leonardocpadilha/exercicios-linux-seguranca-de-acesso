#!/bin/bash

ARQUIVO="/dados/scripts/publicar_notas.sh"

if [ ! -f "$ARQUIVO" ]; then
    echo "ERRO: O arquivo $ARQUIVO não foi encontrado."
    exit 1
fi

PERMISSOES=$(stat -c '%a' "$ARQUIVO") || exit 1

if [ "$PERMISSOES" = "764" ]; then
    echo "SUCESSO: As permissões do arquivo são rwxrw-r--."
    exit 0
else
    echo "ERRO: As permissões do arquivo devem ser 764; valor atual: $PERMISSOES."
    exit 1
fi
