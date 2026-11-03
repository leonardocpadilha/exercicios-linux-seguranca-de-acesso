#!/bin/bash

# Cria a usuária Carla, caso ainda não exista
if ! id carla &>/dev/null; then
    useradd -m carla
fi

# Cria o arquivo de anotações
echo "Anotações da usuária Carla." > /home/carla/anotacoes.txt

# Garante que o arquivo pertença ao root
chown root:root /home/carla/anotacoes.txt

# Define permissões de leitura e escrita para o proprietário
chmod 644 /home/carla/anotacoes.txt
