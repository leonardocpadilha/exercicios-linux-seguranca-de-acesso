# Situação-problema 5

O servidor de arquivos passou por um processo de migração e o diretório `/dados/academico/` contém dezenas de documentos. O supervisor ajustou manualmente a maioria dos arquivos, mas pediu que você aplique a propriedade do usuário `coordenacao` e o grupo `professores` aos documentos que restaram desatualizados.

Como a grande maioria dos arquivos já está configurada corretamente, o supervisor fez uma exigência específica: ele não quer uma poluição de mensagens no terminal. O comando deve informar apenas os arquivos em que o proprietário ou grupo realmente sofreram alteração, ignorando e ocultando as mensagens daqueles que já estavam no estado correto.

*## Dica*

*Observe os parâmetros do comando que controlam a exibição de mensagens.*

## Parte prática

1. Inspecione o conteúdo do diretório `/dados/academico/` para observar que alguns arquivos pertencem a usuários e grupos diversos.
2. Dentre as opções do comando de alteração de propriedade, identifique a *flag* que reporta apenas modificações efetivas no terminal.
3. Escreva e execute um único comando para definir o proprietário `coordenacao` e o grupo `professores` em todos os arquivos e diretórios existentes dentro de `/dados/academico/`, de modo que o terminal exiba mensagens apenas para os itens que foram de fato alterados.
4. Verfique a listagem do diretório e confirme que as alterações foram registradas.
