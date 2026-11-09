#!/bin/bash

ARQUIVO="/dados/laboratorio/roteiro_aula.txt"

if [ ! -f "$ARQUIVO" ]; then
    echo "ERRO: O arquivo $ARQUIVO não foi encontrado."
    exit 1
fi

PROPRIETARIO=$(stat -c '%U' "$ARQUIVO") || exit 1
GRUPO=$(stat -c '%G' "$ARQUIVO") || exit 1

if [ "$PROPRIETARIO" = "suporte" ] && [ "$GRUPO" = "monitores" ]; then
    echo "SUCESSO: O arquivo pertence ao usuário suporte e ao grupo monitores."
    exit 0
else
    echo "ERRO: Verifique se o grupo é monitores e se o proprietário continua sendo suporte."
    exit 1
fi
