# SITUAÇÃO-PROBLEMA 06

A pedido do professor de Programação Orientada a Objetos, você preparou o arquivo `roteiro_aula.txt` no diretório `/dados/laboratorio/`, para ser utilizado na verificação do laboratório em que será realizada a aula da disciplina. Porém, durante a criação, o arquivo acabou ficando associado a um grupo incorreto, o que impede que os tecnicos façam anotações ou atualizações no material. Assim, você precisa alterar o grupo desse arquivo para `tecnicos`.

## *Para você pensar:*
*Qual é a principal vantagem de alterar apenas o grupo de um arquivo em vez de mudar o seu proprietário, quando várias pessoas precisam trabalhar no mesmo documento?*

## Mão na Massa:

1. No terminal, consulte as informações detalhadas do arquivo `roteiro_aula.txt` para verificar qual grupo está associado a ele no momento.
2. Utilize o comando `chgrp` para alterar o grupo do arquivo para `tecnicos`.
3. Confira no terminal se o grupo foi atualizado corretamente e se o proprietário do arquivo continuou o mesmo.
