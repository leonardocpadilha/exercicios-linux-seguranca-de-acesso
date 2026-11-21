#!/bin/bash

# ==========================================
# 1. CRIAR GRUPOS DO SISTEMA
# ==========================================
groupadd professores 2>/dev/null
groupadd monitores 2>/dev/null
groupadd tecnicos 2>/dev/null
groupadd suporte 2>/dev/null
groupadd laboratorio 2>/dev/null
groupadd alunos 2>/dev/null
groupadd manutencao 2>/dev/null

# ==========================================
# 2. CRIAR USUÁRIOS DO SISTEMA
# ==========================================
useradd -m -s /bin/bash carla 2>/dev/null
useradd -m -s /bin/bash lucas 2>/dev/null
useradd -m -s /bin/bash pedro 2>/dev/null
useradd -m -s /bin/bash marcelo 2>/dev/null
useradd -m -s /bin/bash pesquisador 2>/dev/null
useradd -m -s /bin/bash coordenacao 2>/dev/null

# Criar usuário do aluno ('suporte') com permissão de sudo
useradd -m -s /bin/bash -g suporte -G tecnicos,laboratorio,sudo suporte 2>/dev/null
echo "suporte:utfpr123" | chpasswd
echo "suporte ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/suporte
chmod 440 /etc/sudoers.d/suporte

# ==========================================
# 3. INSTALAR WRAPPER PEDAGÓGICO DO SUDO
# ==========================================

# Cria um sudo personalizado para validação pedagógica
cat << 'EOF' > /usr/local/bin/sudo
#!/bin/bash

# Sem argumentos, encaminha diretamente para o sudo original.
if [[ $# -eq 0 ]]; then
    exec /usr/bin/sudo
fi

COMANDO="$1"
shift

# Guarda os argumentos originais para encaminhá-los sem alterações.
ARGS_ORIGINAIS=("$@")

# Identifica o usuário real que executou o comando.
UID_ATUAL=$(id -ru)
USUARIO_ATUAL=$(getent passwd "$UID_ATUAL" | cut -d: -f1)

# Não interfere quando o próprio root executa o comando.
if [[ "$UID_ATUAL" == "0" ]]; then
    exec /usr/bin/sudo "$COMANDO" "${ARGS_ORIGINAIS[@]}"
fi

# Monitora somente chmod e chgrp.
# Outros comandos, incluindo chown, seguem normalmente.
if [[ "$COMANDO" != "chmod" && "$COMANDO" != "chgrp" ]]; then
    exec /usr/bin/sudo "$COMANDO" "${ARGS_ORIGINAIS[@]}"
fi

# Analisa as opções do comando.
RECURSIVO=0

while (($#)); do
    case "$1" in
        --)
            shift
            break
            ;;

        -R|--recursive)
            RECURSIVO=1
            shift
            ;;

        -v|--verbose|-c|--changes|-f|--silent|--quiet|--preserve-root|--no-preserve-root)
            shift
            ;;

        --reference|--reference=*|--from|--from=*)
            # Sintaxes especiais: encaminha sem aplicar o bloqueio.
            exec /usr/bin/sudo "$COMANDO" "${ARGS_ORIGINAIS[@]}"
            ;;

        -*)
            # Reconhece combinações como -Rv, -Rc e -Rvc.
            if [[ "$1" =~ ^-[Rvcf]+$ ]]; then
                [[ "$1" == *R* ]] && RECURSIVO=1
                shift
            else
                # Opção não reconhecida: não interfere na execução.
                exec /usr/bin/sudo "$COMANDO" "${ARGS_ORIGINAIS[@]}"
            fi
            ;;

        *)
            break
            ;;
    esac
done

# Identifica o primeiro argumento posicional:
# modo no chmod ou grupo no chgrp.
if (($# < 2)); then
    exec /usr/bin/sudo "$COMANDO" "${ARGS_ORIGINAIS[@]}"
fi

DESTINO="$1"
shift

# Os argumentos restantes são os arquivos ou diretórios.
ARQUIVOS=("$@")

# Verifica se TODOS os recursos pertencem ao usuário atual.
todos_sao_proprietarios() {
    local arquivo
    local dono
    local resultado

    for arquivo in "${ARQUIVOS[@]}"; do

        if [[ ! -e "$arquivo" && ! -L "$arquivo" ]]; then
            return 1
        fi

        if [[ "$RECURSIVO" -eq 1 ]]; then
            # Examina o diretório e todo o seu conteúdo.
            resultado=$(find -- "$arquivo" -printf '%U\n' 2>/dev/null) || return 1

            if [[ -z "$resultado" ]]; then
                return 1
            fi

            while IFS= read -r dono; do
                if [[ "$dono" != "$UID_ATUAL" ]]; then
                    return 1
                fi
            done <<< "$resultado"

        else
            # Examina somente o arquivo ou diretório informado.
            dono=$(stat -c '%u' -- "$arquivo" 2>/dev/null) || return 1

            if [[ "$dono" != "$UID_ATUAL" ]]; then
                return 1
            fi
        fi
    done

    return 0
}

# No chgrp, verifica se o usuário pertence ao grupo solicitado.
if [[ "$COMANDO" == "chgrp" ]]; then

    # Resolve o nome ou GID do grupo.
    GRUPO=$(getent group "$DESTINO")

    if [[ -z "$GRUPO" ]]; then
        exec /usr/bin/sudo "$COMANDO" "${ARGS_ORIGINAIS[@]}"
    fi

    GID_DESTINO=$(cut -d: -f3 <<< "$GRUPO")
    GRUPOS_USUARIO=$(id -G "$UID_ATUAL")

    # Se não pertence ao grupo, o sudo pode ser necessário.
    if ! [[ " $GRUPOS_USUARIO " =~ " $GID_DESTINO " ]]; then
        exec /usr/bin/sudo "$COMANDO" "${ARGS_ORIGINAIS[@]}"
    fi
fi

# Se todos os recursos pertencem ao aluno,
# a operação pode ser realizada sem sudo.
if todos_sao_proprietarios; then

    echo
    echo -e "\033[1;33m[AVISO]\033[0m"
    echo "A operação solicitada não foi executada."
    echo "Revise o comando utilizado e verifique se você realmente precisa de privilégios administrativos para realizar essa operação."
    echo

    exit 1
fi

# Se nenhuma condição de bloqueio foi encontrada,
# executa o sudo original.
exec /usr/bin/sudo "$COMANDO" "${ARGS_ORIGINAIS[@]}"

EOF

# Concede permissão de execução ao script.
chmod +x /usr/local/bin/sudo


# ==========================================
# 4. CRIAR ÁRVORE DE DIRETÓRIOS E ARQUIVOS (/dados)
# ==========================================
mkdir -p /dados/suporte
mkdir -p /dados/projetos/pesquisa_aplicada/docs
mkdir -p /dados/projetos/tcc_submissoes/tcc_1
mkdir -p /dados/projetos/tcc_submissoes/tcc_2
mkdir -p /dados/academico/calendario
mkdir -p /dados/laboratorio
mkdir -p /dados/manutencao
mkdir -p /dados/config
mkdir -p /dados/aulas/praticas/lab01
mkdir -p /dados/aulas/praticas/lab02
mkdir -p /dados/monitores
mkdir -p /dados/provas
mkdir -p /dados/scripts

# --- POVOAR ARQUIVOS DA SEÇÃO CHOWN ---
# SP 1: anotacoes.txt (dono root)
touch /dados/suporte/anotacoes.txt && chown root:root /dados/suporte/anotacoes.txt && chmod 644 /dados/suporte/anotacoes.txt

# SP 2: testar_rede.sh (dono root)
touch /dados/suporte/testar_rede.sh && chown root:root /dados/suporte/testar_rede.sh && chmod 755 /dados/suporte/testar_rede.sh

# SP 3: inventario.txt (dono root)
touch /dados/suporte/inventario.txt && chown root:root /dados/suporte/inventario.txt && chmod 644 /dados/suporte/inventario.txt

# SP 4: pasta pesquisa_aplicada (dono root:professores)
touch /dados/projetos/pesquisa_aplicada/codigo_fonte.py
touch /dados/projetos/pesquisa_aplicada/dados.csv
touch /dados/projetos/pesquisa_aplicada/docs/relatorio.pdf
touch /dados/projetos/pesquisa_aplicada/docs/metodologia_utilizada.pdf
touch /dados/projetos/pesquisa_aplicada/docs/resultados_campo.txt
chown -R root:professores /dados/projetos/pesquisa_aplicada
chmod -R 755 /dados/projetos/pesquisa_aplicada

# SP 5: pasta academico (donos variados do sistema)
touch /dados/academico/relatorio_semestral.txt && chown carla:professores /dados/academico/relatorio_semestral.txt
touch /dados/academico/calendario/ata_reuniao.txt && chown lucas:monitores /dados/academico/calendario/ata_reuniao.txt
touch /dados/academico/projeto_pedagogico.txt && chown pedro:tecnicos /dados/academico/projeto_pedagogico.txt
touch /dados/academico/notas_finais.txt && chown carla:alunos /dados/academico/notas_finais.txt
touch /dados/academico/calendario/calendario_academico.txt && chown lucas:suporte /dados/academico/calendario/calendario_academico.txt
touch /dados/academico/planejamento_anual.txt && chown pedro:laboratorio /dados/academico/planejamento_anual.txt
touch /dados/academico/lista_docentes.txt && chown coordenacao:professores /dados/academico/lista_docentes.txt
touch /dados/academico/cronograma_aulas.txt && chown coordenacao:professores /dados/academico/cronograma_aulas.txt
touch /dados/academico/orcamento_curso.txt && chown pesquisador:tecnicos /dados/academico/orcamento_curso.txt
touch /dados/academico/registro_atividades.txt && chown pedro:alunos /dados/academico/registro_atividades.txt

# --- POVOAR ARQUIVOS DA SEÇÃO CHGRP ---
# SP 6: roteiro_aula.txt (dono suporte para fazer SEM sudo)
touch /dados/laboratorio/roteiro_aula.txt && chown suporte:professores /dados/laboratorio/roteiro_aula.txt && chmod 664 /dados/laboratorio/roteiro_aula.txt

# SP 7: diretório manutencao (dono suporte para fazer SEM sudo)
chown suporte:manutencao /dados/manutencao && chmod 755 /dados/manutencao

# SP 8: maquinas.cfg (dono root -> precisa do SUDO)
touch /dados/config/maquinas.cfg && chown root:alunos /dados/config/maquinas.cfg && chmod 644 /dados/config/maquinas.cfg

# SP 9: práticas (dono suporte)
touch /dados/aulas/praticas/lab01/manual_lab01.pdf
touch /dados/aulas/praticas/lab02/manual_lab02.pdf
chown -R suporte:professores /dados/aulas/praticas
chgrp laboratorio /dados/aulas/praticas
chmod -R 755 /dados/aulas/praticas

# SP 10: monitores (dono suporte e mudará para grupo tecnicos que faz parte -> resolve SEM sudo)
touch /dados/monitores/escala_outubro.txt
touch /dados/monitores/plantao.txt
touch /dados/monitores/disciplinas.txt
touch /dados/monitores/atividades_semestre1.pdf
touch /dados/monitores/atividades_semestre2.pdf
chown -R suporte:professores /dados/monitores
chmod -R 755 /dados/monitores

# --- POVOAR ARQUIVOS DA SEÇÃO CHMOD ---
# SP 11: testar_conexao.sh (dono suporte, sem permissão +x -> resolve SEM sudo)
touch /dados/laboratorio/testar_conexao.sh && chown suporte:tecnicos /dados/laboratorio/testar_conexao.sh && chmod 644 /dados/laboratorio/testar_conexao.sh

# SP 12: gabarito_oficial.txt (dono root -> exige sudo)
touch /dados/provas/gabarito_oficial.txt && chown root:root /dados/provas/gabarito_oficial.txt && chmod 777 /dados/provas/gabarito_oficial.txt

# SP 13: atendimentos.txt (dono suporte -> resolve SEM sudo)
touch /dados/suporte/atendimentos.txt && chown suporte:tecnicos /dados/suporte/atendimentos.txt && chmod 600 /dados/suporte/atendimentos.txt

# SP 14: publicar_notas.sh (dono suporte -> resolve SEM sudo)
touch /dados/scripts/publicar_notas.sh && chown suporte:tecnicos /dados/scripts/publicar_notas.sh && chmod 644 /dados/scripts/publicar_notas.sh

# SP 15: tcc_submissoes (dono root -> exige sudo)
touch /dados/projetos/tcc_submissoes/tcc_1/tcc_aluno1.pdf
touch /dados/projetos/tcc_submissoes/tcc_1/tcc_aluno2.pdf
touch /dados/projetos/tcc_submissoes/tcc_1/tcc_aluno3.pdf
touch /dados/projetos/tcc_submissoes/tcc_2/tcc_aluno4.pdf
touch /dados/projetos/tcc_submissoes/tcc_2/tcc_aluno5.pdf
chown -R root:professores /dados/projetos/tcc_submissoes
chmod -R 777 /dados/projetos/tcc_submissoes


# ==========================================
# 5. PREPARAÇÃO DO DESAFIO TÉCNICO FINAL
# ==========================================

# A estrutura /dados/projetos/pesquisa_aplicada já foi criada
# anteriormente e contém outros materiais que serão mantidos
# para dar realismo ao ambiente.

# Garantir que os diretórios do caminho possam ser percorridos.
chmod 755 /dados
chmod 755 /dados/projetos

# O usuário suporte pertence ao grupo tecnicos.
# Assim, poderá criar diretórios e arquivos dentro do projeto
# sem sudo, sem conceder escrita aos demais usuários.
chgrp tecnicos /dados/projetos/pesquisa_aplicada
chmod 775 /dados/projetos/pesquisa_aplicada

# Criar o relatório técnico com conteúdo para a atividade do cat.
cat << 'EOF' > /dados/projetos/pesquisa_aplicada/relatorio_tecnico.txt
RELATÓRIO TÉCNICO

Projeto: Pesquisa Aplicada
Instituição: UTFPR

Este documento contém informações técnicas necessárias
para as atividades de manutenção do projeto.
EOF

# Criar o documento administrativo.
cat << 'EOF' > /dados/projetos/pesquisa_aplicada/orcamento.txt
ORÇAMENTO DO PROJETO

Projeto: Pesquisa Aplicada
Instituição: UTFPR

Documento de uso administrativo.
EOF

# Configurar o estado inicial dos arquivos.
# O aluno deverá corrigir essas configurações durante o desafio.
chown root:root /dados/projetos/pesquisa_aplicada/relatorio_tecnico.txt
chmod 600 /dados/projetos/pesquisa_aplicada/relatorio_tecnico.txt

chown root:alunos /dados/projetos/pesquisa_aplicada/orcamento.txt
chmod 644 /dados/projetos/pesquisa_aplicada/orcamento.txt

# Os diretórios documentacao e suporte NÃO são criados aqui.
# O aluno deverá criá-los durante a resolução do desafio.

# ==========================================
# 6. CONFIGURAÇÃO FINAL DO TERMINAL DO ALUNO
# ==========================================
# Limpa o terminal assim que o shell interativo do usuário suporte carregar
echo "clear" >> /home/suporte/.bashrc

touch /tmp/setup_done