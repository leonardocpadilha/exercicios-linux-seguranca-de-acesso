#!/bin/bash

ARQUIVO="/tmp/sudo_executado"

if [ ! -f "$ARQUIVO" ]; then
    echo "Execute o comando sudo whoami antes de continuar."
    exit 1
fi

exit 0
