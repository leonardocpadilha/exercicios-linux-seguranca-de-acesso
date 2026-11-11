#!/bin/bash

if [ ! -f /tmp/groups_executado ]; then
    echo "Execute o comando groups antes de continuar."
    exit 1
fi

exit 0
