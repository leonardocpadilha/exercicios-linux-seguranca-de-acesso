#!/bin/bash

DIRETORIO="/dados/laboratorios/praticas"

if [ ! -d "$DIRETORIO" ]; then
    echo "ERRO: O diretório $DIRETORIO não foi encontrado."
    exit 1
fi

ERROS=0

while IFS= read -r -d '' ITEM; do
    GRUPO=$(stat -c '%G' "$ITEM") || exit 1

    if [ "$GRUPO" != "laboratorio" ]; then
        echo "ERRO: $ITEM pertence ao grupo $GRUPO."
        ERROS=1
    fi
done < <(find "$DIRETORIO" -print0)

if [ "$ERROS" -eq 0 ]; then
    echo "SUCESSO: Todos os arquivos e diretórios pertencem ao grupo laboratorio."
    exit 0
else
    echo "ERRO: Existem itens que não pertencem ao grupo laboratorio."
    exit 1
fi
