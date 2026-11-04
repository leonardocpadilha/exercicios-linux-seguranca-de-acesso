#!/bin/bash

ARQUIVO="/dados/suporte/testar_rede.sh"

PROPRIETARIO=$(stat -c '%U' "$ARQUIVO")
GRUPO=$(stat -c '%G' "$ARQUIVO")

if [ "$PROPRIETARIO" = "lucas" ] && [ "$GRUPO" = "tecnicos" ]; then
    echo "SUCESSO: O arquivo pertence ao usuário lucas e ao grupo tecnicos."
    exit 0
else
    echo "ERRO: O proprietário ou o grupo do arquivo está incorreto."
    exit 1
fi