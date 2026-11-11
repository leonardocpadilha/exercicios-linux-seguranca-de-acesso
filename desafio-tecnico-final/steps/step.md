# DESAFIO TÉCNICO FINAL

## Organização e controle de acesso aos arquivos de um projeto acadêmico

### Contexto

A equipe de TI da UTFPR recebeu uma solicitação para organizar os arquivos de um projeto de pesquisa chamado **Pesquisa Aplicada**.

O projeto envolve professores, pesquisadores e técnicos, que precisam compartilhar documentos e materiais. Entretanto, cada participante deve ter acesso apenas ao que é necessário para desempenhar suas atividades.

Durante uma verificação inicial, foram identificados problemas na organização dos arquivos: existem documentos com proprietários ou grupos inadequados, permissões que não correspondem à finalidade dos materiais e diretórios que ainda precisam ser criados.

Você é o técnico de TI responsável por realizar essa organização.

Seu objetivo é corrigir os problemas existentes, criar os elementos que estão faltando e garantir que os arquivos e diretórios tenham proprietários, grupos e permissões adequados às necessidades da equipe.

---

### Solicitações da equipe

#### 1. Organização dos materiais do projeto

A equipe precisa de um diretório chamado `documentacao`, dentro de:

`/dados/projetos/pesquisa_aplicada`

Esse diretório será destinado ao armazenamento dos documentos gerais do projeto.

Dentro dele, deverá existir um arquivo chamado `orientacoes.txt`, contendo as seguintes informações:

- Projeto: Pesquisa Aplicada.
- Instituição: UTFPR.
- Responsável: Pesquisador.
- Finalidade: Armazenamento das orientações gerais do projeto.

O diretório e o arquivo deverão pertencer ao usuário `pesquisador` e ao grupo `professores`.

#### 2. Compartilhamento dos documentos

Os professores precisam consultar os documentos gerais do projeto, mas somente o pesquisador responsável poderá modificá-los.

Configure os acessos de modo que:

- O pesquisador possa acessar e modificar o diretório e seu conteúdo.
- Os integrantes do grupo `professores` possam acessar o diretório e consultar os documentos, sem modificá-los.
- Os demais usuários não tenham acesso ao diretório nem aos documentos.

#### 3. Acesso ao relatório técnico

A equipe de suporte precisa consultar o conteúdo do arquivo `relatorio_tecnico.txt`, localizado em:

`/dados/projetos/pesquisa_aplicada`

Visualize o conteúdo do arquivo. Caso não seja possível devido a restrições de permissão, realize então as alterações para garantir que você consiga consultá-lo.

**Atenção:** a consulta deverá ser realizada sem utilizar `sudo` para executar o comando `cat`.

O arquivo deverá pertencer ao usuário `suporte` e ao grupo `tecnicos`. O usuário responsável pelo atendimento técnico deverá conseguir ler e modificar o documento, enquanto os integrantes do grupo `tecnicos` poderão apenas consultá-lo. Os demais usuários não deverão ter acesso.

#### 4. Materiais de uso dos técnicos

A equipe de suporte precisa de um espaço próprio para armazenar materiais de manutenção do projeto.

Crie, dentro de `/dados/projetos/pesquisa_aplicada`, um diretório chamado `suporte` e, dentro dele, um arquivo `procedimentos.txt`.

O diretório e o arquivo deverão pertencer ao usuário `suporte` e ao grupo `tecnicos`.

Configure os acessos de modo que o usuário `suporte` e os integrantes do grupo `tecnicos` consigam consultar e modificar os materiais. Os demais usuários não deverão ter acesso.

#### 5. Proteção dos documentos administrativos

A coordenação do projeto possui um documento chamado `orcamento.txt`, localizado em:

`/dados/projetos/pesquisa_aplicada`

Esse documento contém informações administrativas que não devem ser compartilhadas com os demais participantes.

O arquivo deverá pertencer ao usuário `coordenacao`. Somente esse usuário poderá ler e modificar seu conteúdo. O grupo e os demais usuários não deverão possuir permissões sobre o arquivo.

---

### Verificação final

Ao concluir as solicitações, confira a organização dos diretórios, os proprietários, os grupos e as permissões dos arquivos envolvidos.

Verifique também se os acessos correspondem às necessidades descritas pela equipe. Quando solicitado a consultar um documento, faça isso utilizando o usuário com o qual você está conectado, sem recorrer ao `sudo` para contornar uma configuração incorreta de permissões.

*Lembre-se: o objetivo não é apenas executar comandos sem apresentar erros, mas garantir que cada participante tenha exatamente o nível de acesso necessário para realizar suas atividades, sem conceder permissões desnecessárias.*