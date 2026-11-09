# Situação-problema 6

O professor de Programação Orientada a Objetos preparou o arquivo `roteiro_aula.txt` no diretório `/dados/laboratorio/` para ser utilizado pelos monitores da disciplina. Porém, o arquivo foi criado associado a um grupo errado, o que impede que os monitores façam anotações ou atualizações no material. Você precisa alterar o grupo desse arquivo para `monitores`.

*Para você pensar:*
*Qual é a principal vantagem de alterar apenas o grupo de um arquivo em vez de mudar o seu proprietário, quando várias pessoas precisam trabalhar no mesmo documento?*

## Parte Prática:

1. No terminal, consulte as informações detalhadas do arquivo `roteiro_aula.txt` para verificar qual grupo está associado a ele no momento.
2. Utilize o comando `chgrp` para alterar o grupo do arquivo para `monitores`.
3. Confira no terminal se o grupo foi atualizado corretamente e se o proprietário do arquivo continuou o mesmo.
