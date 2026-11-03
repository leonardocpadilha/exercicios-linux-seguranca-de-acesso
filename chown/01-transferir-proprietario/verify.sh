#!/bin/bash

ARQUIVO="/home/carla/anotacoes.txt"

# Verifica se o arquivo existe
if [ ! -f "$ARQUIVO" ]; then
    echo "ERRO: O arquivo de anotações não foi encontrado."
    exit 1
fi

# Verifica se Carla é a proprietária do arquivo
PROPRIETARIO=$(stat -c "%U" "$ARQUIVO")

if [ "$PROPRIETARIO" = "carla" ]; then
    echo "Correto! O arquivo pertence à usuária carla."
    exit 0
else
    echo "Ainda não está correto. O proprietário atual é: $PROPRIETARIO"
    echo "Altere a propriedade do arquivo para carla e tente novamente."
    exit 1
fi
