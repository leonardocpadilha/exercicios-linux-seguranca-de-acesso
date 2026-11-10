# SITUAÇÃO-PROBLEMA 11

O professor de Redes disponibilizou o script `testar_conexao.sh` no diretório `/dados/laboratorio/` para que os alunos façam um teste prático durante a aula. No entanto, quando os alunos tentam rodar o comando ./testar_conexao.sh, o terminal exibe a mensagem *"Permission denied"* (Permissão Negada). Ao checar o arquivo, você notou que ele possui permissão apenas de leitura e escrita, mas não de execução.

## Parte Teórica:

No Linux, qual letra representa a permissão de execução em um arquivo e por que um arquivo de script precisa dessa permissão?

## Parte Prática:

1. No terminal, inspecione as permissões atuais do arquivo `testar_conexao.sh` usando a listagem detalhada.
2. Utilize o comando `chmod` com **notação simbólica** para adicionar a permissão de execução para todos os usuários.
3. Verifique novamente as permissões no terminal e confirme se a alteração foi realizada com sucesso.
