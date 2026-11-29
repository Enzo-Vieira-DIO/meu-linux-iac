#!/bin/bash

# =============================================================================
# Script Auxiliar - Criação de Usuários Temporários (Convidados)
# Uso: sudo ./criar_user.sh
# =============================================================================

set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

log_info()  { echo -e "${GREEN}[INFO]${NC}  $1"; }
log_warn()  { echo -e "${YELLOW}[WARN]${NC}  $1"; }
log_error() { echo -e "${RED}[ERROR]${NC} $1"; }

if [[ $EUID -ne 0 ]]; then
   log_error "Execute como root (sudo)"
   exit 1
fi

SENHA_PADRAO="Senha123"
HASH_SENHA=$(openssl passwd -6 "$SENHA_PADRAO")

log_info "=== Criando usuários convidados (guest10 a guest13) ==="

for i in {10..13}; do
    usuario="guest$i"
    if id "$usuario" &>/dev/null; then
        log_warn "  $usuario já existe, pulando..."
    else
        useradd -m -s /bin/bash -p "$HASH_SENHA" -c "Usuário convidado" "$usuario"
        # Força troca de senha no primeiro login
        passwd -e "$usuario" > /dev/null
        log_info "  $usuario criado (senha expira no 1º login)"
    fi
done

log_info "=== Finalizado! ==="
log_info "Usuários guest10-guest13 criados sem grupo especial."
log_info "Devem trocar senha no primeiro acesso."

