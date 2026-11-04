#!/bin/bash
DONO=$(stat -c '%U' /dados/suporte/anotacoes.txt 2>/dev/null)
if [ "$DONO" == "carla" ]; then
    echo "done"
    exit 0
else
    echo "O arquivo anotacoes.txt ainda não pertence à usuária carla."
    exit 1
fi