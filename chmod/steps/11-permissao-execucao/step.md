# SITUAÇÃO-PROBLEMA 11

Você criou o script `testar_conexao.sh` no diretório `/dados/laboratorio/` para automatizar um teste prático durante a aula de Redes. No entanto, ao tentar executar o comando `./testar_conexao.sh`, o terminal exibiu a mensagem *"Permission denied"* (Permissão Negada). Ao checar os detalhes do arquivo, você notou que ele foi salvo sem a permissão de execução.

## Antes de Começar:

No Linux, qual letra representa a permissão de execução em um arquivo e por que um arquivo de script precisa dessa permissão?

## Mão na Massa:

1. No terminal, inspecione as permissões atuais do arquivo `testar_conexao.sh` usando a listagem detalhada.
2. Utilize o **método simbólico** no comando `chmod` para adicionar apenas a permissão de execução para todos, sem alterar as permissões já existentes.
3. Verifique novamente as permissões no terminal e confirme se a alteração foi realizada com sucesso.
