# SITUAÇÃO-PROBLEMA 01

A estagiária Carla tentou atualizar o arquivo de texto `anotacoes.txt` localizado no diretório `/dados/suporte/`, mas o sistema bloqueou o salvamento exibindo a mensagem *"Permission denied"* (Permissão Negada).

Ao investigar, você notou que o arquivo foi criado acidentalmente com a conta `root` durante um procedimento de manutenção anterior. Como a Carla é a responsável por esse documento, você precisa transferir a propriedade do arquivo para ela.

## *Para você pensar:*
*Por que criar arquivos diretamente como superusuário (`root`) dentro dos diretórios de usuários comuns pode causar problemas na rotina diária do sistema?*

## Antes de Começar:

Qual das colunas exibidas pelo comando `ls -l` representa o usuário proprietário de um arquivo?

## Mão na Massa:

1. No terminal, inspecione as propriedades atuais do arquivo `anotacoes.txt` utilizando o comando de listagem detalhada.
2. Consulte na apostila a sintaxe do comando `chown` para alteração de proprietário e execute o ajuste para que o arquivo passe a pertencer à usuária `carla`.
3. Execute novamente o comando de listagem detalhada para comprovar que a alteração foi realizada com sucesso.

