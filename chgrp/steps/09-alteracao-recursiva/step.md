## CONTINUANDO...

Em um ambiente universitário, muitos recursos são mantidos colaborativamente por setores inteiros. Você avançou nas suas tarefas mas ainda precisa garantir que os arquivos e diretórios pertençam aos grupos corretos, ajustando as permissões de equipe de forma pontual ou em lote.<br><br>

---

# SITUAÇÃO-PROBLEMA 09

A equipe de manutenção criou uma nova estrutura de diretórios para as aulas práticas do semestre em `/dados/aulas/praticas`. Dentro desse diretório existem subdiretórios referentes aos laboratórios das disciplinas, cada um com seus respectivos manuais e rotinas.

Atualmente, o grupo associado ao diretório principal foi alterado para `laboratorio`, mas os arquivos e subdiretórios internos ainda pertencem a grupos de semestres anteriores. O coordenador solicitou que você padronize o grupo de toda essa árvore de diretórios para `laboratorio` e acompanhe visualmente o processamento de cada item.

## Mão na Massa:

1. No terminal verifique o grupo atual dos arquivos contidos dentro dos subdiretórios de `/dados/aulas/praticas`.
2. Identifique a opção *(flag)* responsável pela alteração recursiva em subdiretórios e a opção *(flag)* que exibe os detalhes de cada item modificado no terminal.
3. Combine essas duas opções no comando de alteração de grupo e execute-o no diretório solicitado.
4. Liste detalhadamente o conteúdo de um dos subpdiretórios para confirmar se o novo grupo proprietário foi aplicado nos arquivos e subdiretórios internos.
