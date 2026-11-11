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

# Garantir que os diretórios existentes possam ser percorridos
# pelo usuário suporte.
chmod 755 /dados
chmod 755 /dados/projetos
chmod 755 /dados/projetos/pesquisa_aplicada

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
touch /tmp/setup_done