#!/bin/bash
# ============================================================
# push-to-github.sh
# Cria o repositório training-content-kit no GitHub e faz push
# Uso: bash push-to-github.sh (dentro da pasta training-content-kit)
# ============================================================

set -e

echo ""
echo "============================================================"
echo " Training Content Kit — Push para GitHub"
echo "============================================================"
echo ""

# -- Diretório do script
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"

# -- Lê o token do .env (busca nas pastas pai)
ENV_FILE="$(dirname "$(dirname "$(dirname "$SCRIPT_DIR")")")/.env"

if [ -f "$ENV_FILE" ]; then
    GITHUB_TOKEN=$(grep -i "^GITHUB_TOKEN=" "$ENV_FILE" | cut -d'=' -f2 | tr -d ' ')
fi

if [ -z "$GITHUB_TOKEN" ]; then
    echo "[AVISO] Token não encontrado no .env"
    read -p "Cole seu GitHub Token: " GITHUB_TOKEN
fi

echo "[1/5] Token GitHub detectado..."

# -- Obtém o username via API
echo "[2/5] Verificando conta GitHub..."
GITHUB_USER=$(curl -s -H "Authorization: token $GITHUB_TOKEN" \
    https://api.github.com/user | grep '"login"' | head -1 | cut -d'"' -f4)

if [ -z "$GITHUB_USER" ]; then
    read -p "Username do GitHub: " GITHUB_USER
fi

echo "    Usuário: $GITHUB_USER"

# -- Cria o repositório
echo "[3/5] Criando repositório training-content-kit..."
curl -s -X POST \
    -H "Authorization: token $GITHUB_TOKEN" \
    -H "Content-Type: application/json" \
    -d '{"name":"training-content-kit","description":"Squad AIOS para POPs, treinamentos e onboardings com identidade visual do cliente","private":false,"auto_init":false}' \
    https://api.github.com/user/repos > /dev/null 2>&1

echo "    Repositório criado (ou já existia)."

# -- Inicializa git local
echo "[4/5] Inicializando repositório git local..."

git init
git config user.email "cleber.ihs@gmail.com"
git config user.name "Cléber Donato"
git checkout -b main 2>/dev/null || git branch -M main
git add .
git commit -m "feat: initial commit — Training Content Kit v1.0.0

Squad AIOS para criação de materiais de treinamento, POPs e onboardings.
Suporta outputs em HTML, DOCX e PPTX com brand-config agnóstico de marca.

Agentes: Nova, Pix, Opi, Prez, Docu, Kira"

# -- Push
echo "[5/5] Fazendo push para GitHub..."
git remote remove origin 2>/dev/null || true
git remote add origin "https://${GITHUB_TOKEN}@github.com/${GITHUB_USER}/training-content-kit.git"
git push -u origin main

echo ""
echo "============================================================"
echo " Concluído!"
echo " Repositório: https://github.com/${GITHUB_USER}/training-content-kit"
echo "============================================================"
echo ""
