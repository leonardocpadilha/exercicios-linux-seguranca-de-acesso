#!/bin/bash

# ==========================================
# VERIFICAÇÃO DO DESAFIO TÉCNICO FINAL
# ==========================================

ERROS=0

verificar_recurso() {
    local caminho="$1"
    local tipo="$2"
    local esperado="$3"
    local descricao="$4"
    local atual

    if [[ ! -e "$caminho" ]]; then
        echo "[ERRO] $descricao: recurso não encontrado."
        ERROS=$((ERROS + 1))
        return
    fi

    if [[ "$tipo" == "diretorio" && ! -d "$caminho" ]]; then
        echo "[ERRO] $descricao: o recurso não é um diretório."
        ERROS=$((ERROS + 1))
        return
    fi

    if [[ "$tipo" == "arquivo" && ! -f "$caminho" ]]; then
        echo "[ERRO] $descricao: o recurso não é um arquivo."
        ERROS=$((ERROS + 1))
        return
    fi

    atual=$(stat -c '%U:%G %a' "$caminho" 2>/dev/null)

    if [[ "$atual" == "$esperado" ]]; then
        echo "[OK] $descricao"
    else
        echo "[ERRO] $descricao"
        echo "      Esperado: $esperado"
        echo "      Encontrado: $atual"
        ERROS=$((ERROS + 1))
    fi
}

verificar_conteudo() {
    local arquivo="$1"
    local linha="$2"
    local descricao="$3"

    if [[ -f "$arquivo" ]] && grep -Fqx -- "$linha" "$arquivo"; then
        echo "[OK] $descricao"
    else
        echo "[ERRO] $descricao"
        ERROS=$((ERROS + 1))
    fi
}

echo "=========================================="
echo " Verificando o Desafio Técnico Final"
echo "=========================================="
echo

BASE="/dados/projetos/pesquisa_aplicada"

# 1 e 2. Documentação do projeto
verificar_recurso \
    "$BASE/documentacao" \
    "diretorio" \
    "pesquisador:professores 750" \
    "Diretório documentacao"

verificar_recurso \
    "$BASE/documentacao/orientacoes.txt" \
    "arquivo" \
    "pesquisador:professores 640" \
    "Arquivo orientacoes.txt"

verificar_conteudo \
    "$BASE/documentacao/orientacoes.txt" \
    "Projeto: Pesquisa Aplicada" \
    "Conteúdo de orientacoes.txt: identificação do projeto"

verificar_conteudo \
    "$BASE/documentacao/orientacoes.txt" \
    "Instituição: UTFPR" \
    "Conteúdo de orientacoes.txt: instituição"

verificar_conteudo \
    "$BASE/documentacao/orientacoes.txt" \
    "Responsável: Pesquisador" \
    "Conteúdo de orientacoes.txt: responsável"

verificar_conteudo \
    "$BASE/documentacao/orientacoes.txt" \
    "Finalidade: Armazenamento das orientações gerais do projeto." \
    "Conteúdo de orientacoes.txt: finalidade"

# 3. Relatório técnico
verificar_recurso \
    "$BASE/relatorio_tecnico.txt" \
    "arquivo" \
    "suporte:tecnicos 640" \
    "Arquivo relatorio_tecnico.txt"

# 4. Materiais de uso dos técnicos
verificar_recurso \
    "$BASE/suporte" \
    "diretorio" \
    "suporte:tecnicos 770" \
    "Diretório suporte"

verificar_recurso \
    "$BASE/suporte/procedimentos.txt" \
    "arquivo" \
    "suporte:tecnicos 660" \
    "Arquivo procedimentos.txt"

# 5. Documento administrativo
verificar_recurso \
    "$BASE/orcamento.txt" \
    "arquivo" \
    "coordenacao:alunos 600" \
    "Arquivo orcamento.txt"

# Testa se o usuário suporte consegue ler o relatório sem sudo.
echo
echo "Verificando o acesso ao relatório como usuário suporte..."

if command -v runuser >/dev/null 2>&1; then
    if runuser -u suporte -- /bin/cat "$BASE/relatorio_tecnico.txt" >/dev/null 2>&1; then
        echo "[OK] O usuário suporte consegue visualizar o relatório sem sudo."
    else
        echo "[ERRO] O usuário suporte ainda não consegue visualizar o relatório."
        ERROS=$((ERROS + 1))
    fi
else
    echo "[AVISO] Não foi possível testar a leitura com runuser."
    echo "        A propriedade e as permissões do relatório foram verificadas acima."
fi

echo
echo "=========================================="

if [[ "$ERROS" -eq 0 ]]; then
    echo "[SUCESSO] Todas as solicitações foram atendidas!"
    echo "O projeto está organizado conforme os requisitos."
    exit 0
else
    echo "[ATENÇÃO] Foram encontrados $ERROS problema(s)."
    echo "Revise as solicitações e confira os recursos indicados."
    exit 1
fi
