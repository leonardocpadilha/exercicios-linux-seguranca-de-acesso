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

# ==========================================
# 2. CRIAR USUÁRIOS DO SISTEMA
# ==========================================
useradd -m -s /bin/bash carla 2>/dev/null
useradd -m -s /bin/bash lucas 2>/dev/null
useradd -m -s /bin/bash pedro 2>/dev/null
useradd -m -s /bin/bash pesquisador 2>/dev/null
useradd -m -s /bin/bash coordenacao 2>/dev/null

# Criar usuário do aluno ('suporte') com permissão de sudo
useradd -m -s /bin/bash -g suporte -G tecnicos,sudo suporte 2>/dev/null
echo "suporte:utfpr123" | chpasswd
echo "suporte ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers.d/suporte

# ==========================================
# 3. INSTALAR WRAPPER PEDAGÓGICO DO SUDO
# ==========================================
cat << 'EOF' > /usr/local/bin/sudo
#!/bin/bash
if [[ "$1" == "chmod" || "$1" == "chgrp" ]]; then
    eval ARQUIVO=\${$#}
    if [ -e "$ARQUIVO" ]; then
        DONO=$(stat -c '%U' "$ARQUIVO")
        if [ "$DONO" == "$USER" ]; then
            if [ "$1" == "chgrp" ]; then
                NOVO_GRUPO="$2"
                [[ "$NOVO_GRUPO" == -* ]] && NOVO_GRUPO="$3"
                if ! id -nG "$USER" | grep -qw "$NOVO_GRUPO"; then
                    /usr/bin/sudo "$@"
                    exit $?
                fi
            fi
            echo -e "\n\033[1;31m[BLOQUEIO PEDAGÓGICO UTFPR]\033[0m"
            echo -e "Você é o \033[1;32mPROPRIETÁRIO\033[0m do recurso '\033[36m$ARQUIVO\033[0m'."
            echo -e "No Linux, o proprietário altera permissões/grupos do seu arquivo sem elevação de privilégios."
            echo -e "\033[1;33mTente executar o mesmo comando SEM o 'sudo'.\033[0m\n"
            exit 1
        fi
    fi
fi
exec /usr/bin/sudo "$@"
EOF
chmod +x /usr/local/bin/sudo

# ==========================================
# 4. CRIAR ÁRVORE DE DIRETÓRIOS E ARQUIVOS (/dados)
# ==========================================
mkdir -p /dados/suporte
mkdir -p /dados/projetos/pesquisa_aplicada/docs
mkdir -p /dados/projetos/tcc_submissoes
mkdir -p /dados/academico/calendario
mkdir -p /dados/laboratorio
mkdir -p /dados/manutencao
mkdir -p /dados/config
mkdir -p /dados/laboratorios/praticas/lab01
mkdir -p /dados/laboratorios/praticas/lab02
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
chown suporte:suporte /dados/manutencao && chmod 755 /dados/manutencao

# SP 8: maquinas.cfg (dono root)
touch /dados/config/maquinas.cfg && chown root:alunos /dados/config/maquinas.cfg && chmod 644 /dados/config/maquinas.cfg

# SP 9: práticas (dono suporte)
touch /dados/laboratorios/praticas/lab01/manual_lab01.pdf
touch /dados/laboratorios/praticas/lab02/manual_lab02.pdf
chown -R suporte:professores /dados/laboratorios/praticas
chmod -R 755 /dados/laboratorios/praticas

# SP 10: monitores (dono suporte, mas mudará para grupo que não pertence -> exige sudo)
touch /dados/monitores/escala_outubro.txt
touch /dados/monitores/plantao.txt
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
touch /dados/projetos/tcc_submissoes/tcc_aluno1.pdf
touch /dados/projetos/tcc_submissoes/tcc_aluno2.pdf
chown -R root:professores /dados/projetos/tcc_submissoes
chmod -R 777 /dados/projetos/tcc_submissoes

# ==========================================
# 5. CONFIGURAÇÃO FINAL DO TERMINAL DO ALUNO
# ==========================================
# Limpa o terminal assim que o shell interativo do usuário suporte carregar
echo "clear" >> /home/suporte/.bashrc

touch /tmp/setup_done