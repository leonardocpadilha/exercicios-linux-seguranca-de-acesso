# SITUAÇÃO-PROBLEMA 13

A pedido dos monitores do laboratório, você criou o arquivo de anotações `atendimentos.txt` no diretório `/dados/suporte/`. Agora, o arquivo precisa permitir que o proprietário e o grupo leiam e escrevam nele, mas os outros usuários do sistema devem apenas conseguir ler o conteúdo, sem permissão de alteração.

## *Para você pensar:*
*Como é possível aplicar alterações para diferentes públicos (proprietário, grupo e outros) em um único comando chmod sem precisar executá-lo mais de uma vez?*

## Mão na Massa:

1. Inspecione o arquivo `atendimentos.txt` para verificar o estado atual de suas permissões.
2. Execute o comando chmod usando o **método simbólico** para:
   * Definir permissão de leitura e escrita para o proprietário e para o grupo.
   * Definir apenas permissão de leitura para os outros usuários.
3. Valide o estado final das permissões no terminal utilizando a listagem detalhada.
