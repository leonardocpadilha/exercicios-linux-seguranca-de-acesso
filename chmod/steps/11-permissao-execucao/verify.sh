#!/bin/bash

ARQUIVO="/dados/laboratorio/testar_conexao.sh"

if [ ! -f "$ARQUIVO" ]; then
    echo "ERRO: O arquivo $ARQUIVO não foi encontrado."
    exit 1
fi

PERMISSOES=$(stat -c '%a' "$ARQUIVO") || exit 1

if [ "$PERMISSOES" = "755" ]; then
    echo "SUCESSO: O script possui permissão de execução para todos os usuários."
    exit 0
else
    echo "ERRO: As permissões do script devem ser 755; valor atual: $PERMISSOES."
    exit 1
fi
