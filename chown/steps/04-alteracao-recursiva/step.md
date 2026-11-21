## CONTINUANDO...

Você avançou na rotina do suporte técnico da UTFPR e agora ficou encarregado de reestruturar os diretórios compartilhados do servidor de arquivos. O coordenador da equipe solicitou ajustes na propriedade e no grupo de pastas que contêm múltiplos arquivos e subdiretórios.<br><br>

---

# SITUAÇÃO-PROBLEMA 04

A coordenação do curso transferiu a responsabilidade do Laboratório de Física para um novo professor pesquisador. O diretório `/dados/projetos/pesquisa_aplicada/` contém diversos arquivos de código-fonte, bases de dados e subdiretórios de documentação que foram criados por diferentes bolsistas e técnicos ao longo do semestre.

O coordenador determinou que a conta `pesquisador` passe a ser proprietária de todos os recursos pertencentes a esse diretório (incluindo subdiretórios e arquivos internos). Além disso, para fins de auditoria interna, ele pediu que você acompanhe no terminal a confirmação visual de cada item processado durante a execução da alteração.

## *Para você pensar:*
*Se você executar uma alteração de propriedade apontando apenas para o caminho indicado sem utilizar opções adicionais, o que acontecerá com os arquivos e subdiretórios que estão guardados dentro dele?*

## Mão na Massa:

1. Inspecione a estrutura do diretório `/dados/projetos/pesquisa_aplicada/` e verifique a propriedade atual do diretório e dos arquivos internos.
2. Identifique qual opção *(flag)* permite aplicar a mudança de forma recursiva em toda a árvore de diretórios.
3. Identifique qual opção *(flag)* permite exibir em modo detalhado uma mensagem de confirmação para cada arquivo e diretório alterado.
4. Monte e execute o comando que altere o proprietário de todo o diretório e seu conteúdo interno para `pesquisador`, e que exiba todos os itens processados durante a execução no terminal.
5. Inspecione os subdiretórios internos para confirmar que a propriedade de todo o conteúdo foi atualizada com sucesso.
