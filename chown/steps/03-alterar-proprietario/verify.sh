#!/bin/bash
DONO=$(stat -c '%U' /dados/suporte/inventario.txt 2>/dev/null)
if [ "$DONO" == "pedro" ]; then
    echo "done"
    exit 0
else
    echo "O arquivo inventario.txt ainda não pertence ao usuário pedro."
    exit 1
fi