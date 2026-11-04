#!/bin/bash

DIRETORIO="/dados/academico"

ERROS=0

while IFS= read -r -d '' ITEM; do
    PROPRIETARIO=$(stat -c '%U' "$ITEM")
    GRUPO=$(stat -c '%G' "$ITEM")

    if [ "$PROPRIETARIO" != "coordenacao" ] || [ "$GRUPO" != "professores" ]; then
        echo "ERRO: $ITEM - Proprietário: $PROPRIETARIO | Grupo: $GRUPO"
        ERROS=1
    fi
done < <(find "$DIRETORIO" -print0)

if [ "$ERROS" -eq 0 ]; then
    echo "SUCESSO: Todos os itens pertencem a coordenacao e ao grupo professores."
    exit 0
else
    echo "ERRO: Existem arquivos ou diretórios com propriedades incorretas."
    exit 1
fi