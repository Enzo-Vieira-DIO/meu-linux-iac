#!/bin/bash

# =============================================================================
# IaC - Infrastructure as Code
# Script de Criação de Estrutura de Usuários, Diretórios e Permissões
# Autor: [SEU NOME/GITHUB]
# Baseado no projeto: https://github.com/denilsonbonatti/linux-projeto1-iac
# =============================================================================

set -euo pipefail  # Para em erro, variável não definida, pipe falha

# Cores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

log_info()  { echo -e "${GREEN}[INFO]${NC}  $1"; }
log_warn()  { echo -e "${YELLOW}[WARN]${NC}  $1"; }
log_error() { echo -e "${RED}[ERROR]${NC} $1"; }

# Verifica se é root
if [[ $EUID -ne 0 ]]; then
   log_error "Este script deve ser executado como root (sudo)"
   exit 1
fi

# Configurações (altere conforme necessário)
SENHA_PADRAO="Senha123"
DIRETORIOS=("/publico" "/adm" "/ven" "/sec")
GRUPOS=("GRP_ADM" "GRP_VEN" "GRP_SEC")

# Usuários por grupo
declare -A USUARIOS=(
    ["GRP_ADM"]="carlos maria joao"
    ["GRP_VEN"]="debora sebastiana roberto"
    ["GRP_SEC"]="josefina amanda rogerio"
)

# Função para gerar hash da senha (SHA-512 - mais seguro que crypt)
gerar_hash_senha() {
    local senha="$1"
    # openssl passwd -6 = SHA-512 (moderno)
    openssl passwd -6 "$senha"
}

# =============================================================================
# INÍCIO DA EXECUÇÃO
# =============================================================================

log_info "=== Iniciando provisionamento IaC ==="

# 1. Criar diretórios
log_info "Criando diretórios..."
for dir in "${DIRETORIOS[@]}"; do
    if [[ ! -d "$dir" ]]; then
        mkdir -p "$dir"
        log_info "  Diretório $dir criado"
    else
        log_warn "  Diretório $dir já existe"
    fi
done

# 2. Criar grupos
log_info "Criando grupos de usuários..."
for grupo in "${GRUPOS[@]}"; do
    if ! getent group "$grupo" > /dev/null; then
        groupadd "$grupo"
        log_info "  Grupo $grupo criado"
    else
        log_warn "  Grupo $grupo já existe"
    fi
done

# 3. Criar usuários
log_info "Criando usuários..."
HASH_SENHA=$(gerar_hash_senha "$SENHA_PADRAO")

for grupo in "${!USUARIOS[@]}"; do
    for usuario in ${USUARIOS[$grupo]}; do
        if id "$usuario" &>/dev/null; then
            log_warn "  Usuário $usuario já existe, pulando..."
        else
            useradd -m -s /bin/bash -p "$HASH_SENHA" -G "$grupo" "$usuario"
            log_info "  Usuário $usuario criado no grupo $grupo"
        fi
    done
done

# 4. Configurar permissões dos diretórios
log_info "Configurando permissões..."

chown root:GRP_ADM /adm
chown root:GRP_VEN /ven
chown root:GRP_SEC /sec

chmod 770 /adm
chmod 770 /ven
chmod 770 /sec
chmod 777 /publico

log_info "  /adm  -> root:GRP_ADM (770)"
log_info "  /ven  -> root:GRP_VEN (770)"
log_info "  /sec  -> root:GRP_SEC (770)"
log_info "  /publico -> root:root (777)"

# 5. Verificação final
log_info "=== Verificação da estrutura ==="
ls -la / | grep -E "(publico|adm|ven|sec)"

log_info "=== Verificação de grupos ==="
for grupo in "${GRUPOS[@]}"; do
    getent group "$grupo"
done

log_info "=== Provisionamento concluído com sucesso! ==="
log_info "Próximos passos:"
log_info "  1. Teste: su - carlos && cd /adm && touch teste.txt"
log_info "  2. Usuários do GRP_ADM acessam /adm, GRP_VEN acessam /ven, etc."
log_info "  3. /publico é acessível por todos"

