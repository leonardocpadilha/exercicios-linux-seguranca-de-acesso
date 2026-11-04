#!/bin/bash

if [ "$(stat -c '%U' /dados/suporte/anotacoes.txt)" = "carla" ]; then
    echo "Parabéns! Você transferiu corretamente a propriedade do arquivo para Carla."
    exit 0
else
    echo "Ainda não está correto. Verifique o proprietário do arquivo."
    exit 1
fi