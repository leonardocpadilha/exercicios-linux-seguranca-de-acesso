#!/bin/bash
DIR_DONO=$(stat -c '%U' /dados/projetos/pesquisa_aplicada 2>/dev/null)
ARQ_DONO=$(stat -c '%U' /dados/projetos/pesquisa_aplicada/codigo_fonte.py 2>/dev/null)
SUB_DONO=$(stat -c '%U' /dados/projetos/pesquisa_aplicada/docs/relatorio.pdf 2>/dev/null)

if [ "$DIR_DONO" == "pesquisador" ] && [ "$ARQ_DONO" == "pesquisador" ] && [ "$SUB_DONO" == "pesquisador" ]; then
    echo "done"
    exit 0
else
    echo "Certifique-se de ter aplicado a mudança recursiva em toda a pasta para o usuário pesquisador."
    exit 1
fi