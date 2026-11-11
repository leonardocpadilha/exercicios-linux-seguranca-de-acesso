#!/bin/bash

if [ ! -f /tmp/ls_executado ]; then
    echo "Execute o comando ls -l antes de continuar."
    exit 1
fi

exit 0
