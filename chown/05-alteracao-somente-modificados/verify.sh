#!/bin/bash
DONO1=$(stat -c '%U' /dados/academico/relatorio_semestral.txt 2>/dev/null)
GRUPO1=$(stat -c '%G' /dados/academico/relatorio_semestral.txt 2>/dev/null)
DONO2=$(stat -c '%U' /dados/academico/ata_reuniao.txt 2>/dev/null)

if [ "$DONO1" == "coordenacao" ] && [ "$GRUPO1" == "professores" ] && [ "$DONO2" == "coordenacao" ]; then
    echo "done"
    exit 0
else
    echo "A propriedade e o grupo do diretório /dados/academico não foram atualizados corretamente."
    exit 1
fi