#!/bin/bash
DONO=$(stat -c '%U' /dados/suporte/testar_rede.sh 2>/dev/null)
GRUPO=$(stat -c '%G' /dados/suporte/testar_rede.sh 2>/dev/null)

if [ "$DONO" == "lucas" ] && [ "$GRUPO" == "tecnicos" ]; then
    echo "done"
    exit 0
else
    echo "O proprietário deve ser lucas e o grupo deve ser tecnicos."
    exit 1
fi