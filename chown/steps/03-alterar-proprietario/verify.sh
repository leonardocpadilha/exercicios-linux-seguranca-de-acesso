#!/bin/bash

ARQUIVO="/dados/suporte/inventario.txt"

PROPRIETARIO=$(stat -c '%U' "$ARQUIVO")
GRUPO=$(stat -c '%G' "$ARQUIVO")

if [ "$PROPRIETARIO" = "pedro" ] && [ "$GRUPO" = "root" ]; then
    echo "SUCESSO: O arquivo pertence ao usuário pedro e mantém o grupo original."
    exit 0
else
    echo "ERRO: Verifique o proprietário e o grupo do arquivo."
    exit 1
fi