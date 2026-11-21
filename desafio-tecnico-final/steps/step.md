# DESAFIO TÉCNICO FINAL

A equipe de TI da UTFPR recebeu uma solicitação para organizar os arquivos de um projeto de pesquisa chamado **Pesquisa Aplicada**.

O projeto conta com a participação de professores, pesquisadores e técnicos, que precisam compartilhar documentos e materiais. Entretanto, cada participante deve ter acesso apenas aos recursos necessários para realizar suas atividades.

Durante uma verificação inicial, foram identificados problemas na organização dos arquivos: alguns documentos possuem proprietários ou grupos inadequados, determinadas permissões não correspondem à finalidade dos materiais e ainda existem diretórios e arquivos que precisam ser criados.

Você é o técnico de TI responsável por realizar essa organização.

Sua tarefa é atender às solicitações da equipe, corrigindo as configurações existentes e criando os recursos necessários. Ao final, todos os arquivos e diretórios deverão apresentar os proprietários, grupos e permissões correspondentes às necessidades descritas.

*Lembre-se: o objetivo não é apenas executar comandos sem apresentar erros, mas garantir que cada participante tenha exatamente o nível de acesso necessário para realizar suas atividades, sem conceder permissões desnecessárias.*<br><br>

---

### Solicitações da equipe

#### 1. Organização dos materiais do projeto

A equipe precisa de um diretório chamado `documentacao`, localizado em:

`/dados/projetos/pesquisa_aplicada`

Esse diretório será utilizado para armazenar os documentos gerais do projeto. Dentro dele, deverá ser criado o arquivo `orientacoes.txt`, com o seguinte conteúdo:

- Projeto: Pesquisa Aplicada
- Instituição: UTFPR
- Responsável: Pesquisador
- Finalidade: Armazenamento das orientações gerais do projeto

Tanto o diretório quanto o arquivo deverão ter como proprietário o usuário `pesquisador` e estar associados ao grupo `professores`.<br><br>

#### 2. Compartilhamento dos documentos

Os professores precisam consultar os documentos armazenados em `documentacao`, mas somente o pesquisador responsável poderá modificá-los.

Configure as permissões do diretório e do arquivo para atender às seguintes condições:

- O usuário `pesquisador` deverá conseguir acessar o diretório, consultar os documentos e modificá-los.
- Os usuários pertencentes ao grupo `professores` deverão conseguir acessar o diretório e consultar os documentos, mas não poderão modificá-los.
- Os demais usuários não deverão ter nenhum acesso ao diretório ou aos documentos.<br><br>

#### 3. Acesso ao relatório técnico

A equipe de suporte precisa consultar o conteúdo do arquivo `relatorio_tecnico.txt`, localizado em:

`/dados/projetos/pesquisa_aplicada`

Primeiro, tente visualizar o conteúdo desse arquivo. Caso não consiga realizar a consulta, faça as alterações necessárias para que o acesso corresponda às condições solicitadas pela equipe.

O arquivo deverá ter como proprietário o usuário `suporte` e estar associado ao grupo `tecnicos`.

Para definir as permissões de acesso desse arquivo, utilize obrigatoriamente a *__flag__* que permite copiar as permissões de outro arquivo como referência, tomando como modelo o arquivo `orientacoes.txt`, localizado em `/dados/projetos/pesquisa_aplicada/documentacao/`.

**Atenção:** a consulta ao conteúdo deverá ser realizada sem utilizar `sudo` para executar o comando `cat`.<br><br>

#### 4. Materiais de uso dos técnicos

A equipe de suporte precisa de um espaço próprio para armazenar materiais de manutenção do projeto.

Dentro de `/dados/projetos/pesquisa_aplicada`, crie um diretório chamado `suporte`. Dentro dele, crie o arquivo `procedimentos.txt`.

Tanto o diretório quanto o arquivo deverão ter como proprietário o usuário `suporte` e estar associados ao grupo `tecnicos`.

Configure as permissões para que:

- O usuário `suporte` e os integrantes do grupo `tecnicos` consigam acessar o diretório, consultar os materiais e modificá-los.
- Os demais usuários não tenham acesso ao diretório ou ao arquivo.<br><br>

#### 5. Proteção dos documentos administrativos

A coordenação do projeto possui um documento chamado `orcamento.txt`, localizado em:

`/dados/projetos/pesquisa_aplicada`

Esse arquivo contém informações administrativas que devem permanecer acessíveis exclusivamente ao responsável pela coordenação.

Faça com que o usuário `coordenacao` seja o proprietário do arquivo e configure as permissões para que:

- O usuário `coordenacao` possa ler e modificar o conteúdo.
- O grupo associado ao arquivo não tenha permissões.
- Os demais usuários também não tenham permissões.<br><br>

---

### Verificação final

Ao concluir as solicitações, confira a organização dos diretórios, os proprietários, os grupos e as permissões dos arquivos envolvidos.

Verifique também se os acessos correspondem às necessidades descritas pela equipe. Quando solicitado a consultar um documento, faça isso utilizando o usuário com o qual você está conectado, sem recorrer ao `sudo` para contornar uma configuração incorreta de permissões.