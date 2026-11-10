#!/bin/bash

ARQUIVO="/dados/provas/gabarito_oficial.txt"

if [ ! -f "$ARQUIVO" ]; then
    echo "ERRO: O arquivo $ARQUIVO não foi encontrado."
    exit 1
fi

PERMISSOES=$(stat -c '%a' "$ARQUIVO") || exit 1

if [ "$PERMISSOES" = "600" ]; then
    echo "SUCESSO: Somente o proprietário pode ler e escrever no arquivo."
    exit 0
else
    echo "ERRO: As permissões do arquivo devem ser 600; valor atual: $PERMISSOES."
    exit 1
fi
