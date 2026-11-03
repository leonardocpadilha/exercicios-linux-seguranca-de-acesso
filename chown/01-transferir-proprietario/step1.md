# Situação-problema 1 — Transferência de propriedade

A estagiária Carla tentou atualizar o arquivo de texto `anotacoes.txt` dentro de sua pasta pessoal, mas o sistema bloqueou o salvamento exibindo a mensagem *"Permission denied"* (Permissão Negada).

Ao investigar, você notou que o arquivo foi criado acidentalmente com a conta `root` durante um procedimento de manutenção anterior. Como a Carla é a responsável por esse documento, você precisa transferir a propriedade do arquivo para ela.

## Para você pensar

Por que criar arquivos diretamente como superusuário (`root`) dentro das pastas dos usuários comuns pode causar problemas na rotina diária do sistema?

## Parte teórica

Qual das colunas exibidas pelo comando `ls -l` representa o usuário proprietário de um arquivo?

## Parte prática

1. No terminal, inspecione as propriedades atuais do arquivo `anotacoes.txt` utilizando o comando de listagem detalhada.
2. Consulte na apostila a sintaxe do comando `chown` para alteração de proprietário e execute o ajuste para que o arquivo passe a pertencer à usuária `carla`.
3. Execute novamente o comando de listagem detalhada para comprovar que a alteração foi realizada com sucesso.

**Atenção:** O arquivo está localizado em `/home/carla/anotacoes.txt`. Ao finalizar, confirme que o proprietário exibido no terminal é `carla`.
