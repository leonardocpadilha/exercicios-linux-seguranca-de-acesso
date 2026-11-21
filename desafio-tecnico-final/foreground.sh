#!/bin/bash

# Aguarda a preparação do ambiente
while [ ! -f /tmp/setup_done ]; do
    sleep 1
done

# Inicia o terminal como usuário suporte
exec su - suporte -c "clear; exec bash"