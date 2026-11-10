#!/bin/bash

DIRETORIO="/dados/projetos/tcc_submissoes"

if [ ! -d "$DIRETORIO" ]; then
    echo "ERRO: O diretório $DIRETORIO não foi encontrado."
    exit 1
fi

ERROS=0

while IFS= read -r -d '' ITEM; do
    PERMISSOES=$(stat -c '%a' "$ITEM") || exit 1

    if [ "$PERMISSOES" != "700" ]; then
        echo "ERRO: $ITEM possui permissões $PERMISSOES; esperado 700."
        ERROS=1
    fi
done < <(find "$DIRETORIO" -print0)

if [ "$ERROS" -eq 0 ]; then
    echo "SUCESSO: Todos os arquivos e diretórios possuem permissões 700."
    exit 0
else
    echo "ERRO: Existem itens com permissões diferentes de 700."
    exit 1
fi
