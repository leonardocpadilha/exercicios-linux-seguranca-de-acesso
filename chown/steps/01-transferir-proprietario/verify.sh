#!/bin/bash

ARQUIVO="/dados/suporte/anotacoes.txt"

PROPRIETARIO=$(stat -c '%U' "$ARQUIVO")
GRUPO=$(stat -c '%G' "$ARQUIVO")

if [ "$PROPRIETARIO" = "carla" ] && [ "$GRUPO" = "root" ]; then
    echo "SUCESSO: O arquivo pertence à usuária carla e mantém o grupo original."
    exit 0
else
    echo "ERRO: Verifique o proprietário e o grupo do arquivo."
    exit 1
fi