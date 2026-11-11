#!/bin/bash

ARQUIVO="/tmp/whoami_executado"

if [ ! -f "$ARQUIVO" ]; then
    echo "Execute o comando whoami antes de continuar."
    exit 1
fi

USUARIO=$(cat "$ARQUIVO")

if [ "$USUARIO" != "suporte" ]; then
    echo "O usuário identificado não é o esperado."
    exit 1
fi

exit 0
