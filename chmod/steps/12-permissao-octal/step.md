# SITUAÇÃO-PROBLEMA 12

No diretório `/dados/provas/`, o arquivo `gabarito_oficial.txt` está configurado por engano com permissões abertas, permitindo que qualquer usuário do sistema leia o seu conteúdo. Como a prova ainda será aplicada, você precisa restringir as permissões imediatamente usando o **método numérico**, garantindo que somente o proprietário possa ler e escrever no arquivo, e que nem o grupo nem os outros usuários tenham qualquer tipo de acesso.

## Parte Prática:

1. Consulte as permissões atuais do arquivo `gabarito_oficial.txt` no terminal.
2. Calcule o valor octal correspondente à regra de permissões exigida.
3. Aplique as alterações utilizando o comando `chmod` com valor octal e confirme o resultado no terminal.
