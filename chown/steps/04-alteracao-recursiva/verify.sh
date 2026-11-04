#!/bin/bash

DIRETORIO="/dados/projetos/pesquisa_aplicada"

ERROS=0

while IFS= read -r ITEM; do
    PROPRIETARIO=$(stat -c '%U' "$ITEM")
    GRUPO=$(stat -c '%G' "$ITEM")

    if [ "$PROPRIETARIO" != "pesquisador" ] || [ "$GRUPO" != "professores" ]; then
        echo "ERRO: $ITEM - Proprietário: $PROPRIETARIO | Grupo: $GRUPO"
        ERROS=1
    fi
done < <(find "$DIRETORIO" -print)

if [ "$ERROS" -eq 0 ]; then
    echo "SUCESSO: Todos os arquivos e diretórios pertencem a pesquisador e mantêm o grupo professores."
    exit 0
else
    echo "ERRO: Existem itens com propriedades incorretas."
    exit 1
fi