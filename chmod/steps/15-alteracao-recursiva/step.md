# SITUAÇÃO-PROBLEMA 15

A pasta `/dados/projetos/tcc_submissoes` armazena os trabalhos finais entregues pelos alunos. Uma auditoria de segurança identificou que várias subpastas e arquivos dentro dessa área estão com permissões excessivas, permitindo que usuários de outros grupos leiam e alterem os trabalhos.

O supervisor determinou a seguinte política de segurança urgente: toda a estrutura do diretório tcc_submissoes deve ter suas permissões redefinidas para que apenas o proprietário tenha acesso total e ninguém mais tenha qualquer tipo de permissão. Além disso, o comando deve listar no terminal apenas os itens que tiveram suas permissões alteradas.

## Parte Prática:

1. Inspecione as permissões atuais da pasta `/dados/projetos/tcc_submissoes` e do seu conteúdo interno.
2. Calcule o **valor octal** correto para a regra definida anteriormente.
3. Execute o comando de alteração de permissões combinando:
- A opção de aplicação recursiva.
- A opção que reporta apenas modificações efetivas.
- O valor octal calculado.
4. Verifique no terminal se apenas os arquivos corrigidos foram exibidos na saída e se o acesso aos subdiretórios foi devidamente protegido.
