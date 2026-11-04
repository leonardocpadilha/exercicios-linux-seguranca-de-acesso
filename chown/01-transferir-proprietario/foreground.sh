#!/bin/bash

# Aguarda o término da execução do background.sh
echo "A preparar o ambiente do laboratório da UTFPR..."
while [ ! -f /tmp/setup_done ]; do
  sleep 1
done

# Limpa a tela e entra na conta do utilizador suporte
clear
su - suporte