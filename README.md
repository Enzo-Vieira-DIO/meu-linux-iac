# 🐧 Linux IaC - Provisionamento Automatizado de Usuários, Diretórios e Permissões

> **Infrastructure as Code** para ambientes Linux.  
> Automatiza a criação de estrutura completa de usuários, grupos, diretórios e permissões via script.

---

## 📋 Sobre o Projeto

Este repositório implementa **IaC (Infrastructure as Code)** para provisionar automaticamente:

- ✅ **4 Diretórios** com permissões específicas
- ✅ **3 Grupos** de usuários (ADM, VEN, SEC)
- ✅ **9 Usuários** distribuídos nos grupos com senhas seguras
- ✅ **3 Usuários convidados** temporários (senha expira no 1º login)

Ideal para: **VMs novas, ambientes de treino, laboratórios, onboarding rápido**.

---

## 🏗️ Estrutura Criada

```
/
├── publico/     (777)  → Acesso total para todos
├── adm/         (770)  → root:GRP_ADM  (carlos, maria, joao)
├── ven/         (770)  → root:GRP_VEN  (debora, sebastiana, roberto)
└── sec/         (770)  → root:GRP_SEC  (josefina, amanda, rogerio)
```

**Usuários convidados**: `guest10`, `guest11`, `guest12`, `guest13` (sem grupo, senha expira no 1º acesso)

---

## 🚀 Como Usar

### Pré-requisitos
- Linux (testado em Ubuntu/Debian/CentOS)
- `openssl` instalado (para hash SHA-512)
- Acesso `root` / `sudo`

### Instalação Rápida

```bash
# 1. Clone o repositório
git clone https://github.com/Enzo-Vieira-DIO/meu-linux-iac.git
cd meu-linux-iac

# 2. Dê permissão de execução
chmod +x iac1.sh criar_user.sh

# 3. Execute o script principal (como root)
sudo ./iac1.sh

# 4. (Opcional) Crie usuários convidados
sudo ./criar_user.sh
```

---

## 📁 Arquivos do Projeto

| Arquivo | Descrição |
|---------|-----------|
| `iac1.sh` | **Script principal** - Cria dirs, grupos, usuários, permissões |
| `criar_user.sh` | **Script auxiliar** - Cria usuários temporários (guest10-13) |
| `README.md` | Esta documentação |

---

## 🔐 Segurança

- **Hash SHA-512** (`openssl passwd -6`) - mais seguro que `crypt` legado
- **Senha padrão**: `Senha123` ⚠️ **ALTERE EM PRODUÇÃO**
- **Princípio do menor privilégio**: cada grupo acessa apenas seu diretório
- **Usuários convidados** expiram senha no primeiro login (`passwd -e`)

> 💡 **Dica**: Para produção, use variáveis de ambiente ou arquivo `.env` para senhas:
> ```bash
> export SENHA_ADMIN="$(openssl rand -base64 32)"
> ```

---

## ✅ Verificação Pós-Instalação

```bash
# Ver estrutura de diretórios
ls -la / | grep -E "publico|adm|ven|sec"

# Ver grupos criados
getent group GRP_ADM GRP_VEN GRP_SEC

# Ver usuários e grupos
id carlos
id debora
id josefina

# Testar acesso (como usuário carlos)
su - carlos -c "cd /adm && touch teste.txt && echo 'OK: acesso /adm'"
su - carlos -c "cd /ven && touch teste.txt 2>&1"  # Deve falhar
```

**Resultado esperado**:
```
drwxrwxrwx 2 root root     4096 publico
drwxrwx--- 2 root GRP_ADM  4096 adm
drwxrwx--- 2 root GRP_VEN  4096 ven
drwxrwx--- 2 root GRP_SEC  4096 sec
```

---

## 🛠️ Personalização

Edite as variáveis no topo do `iac1.sh`:

```bash
SENHA_PADRAO="SuaSenhaForteAqui"
DIRETORIOS=("/seu" "/diretorios" "/personalizados")
GRUPOS=("GRP_SEU" "GRP_OUTRO")

declare -A USUARIOS=(
    ["GRP_SEU"]="user1 user2"
    ["GRP_OUTRO"]="user3 user4"
)
```

---

## 📚 Referências e Créditos

- **Projeto base**: [denilsonbonatti/linux-projeto1-iac](https://github.com/denilsonbonatti/linux-projeto1-iac)
- **Curso**: Formação Linux Fundamentals - DIO (Digital Innovation One)
- **Comandos Linux**: [Apostila USP](https://www.linux.ime.usp.br/~albasalo/Apostila/apostila.pdf)
- **Usuários/Grupos Linux**: [InfoWester](https://www.infowester.com/usuarioslinux.php)

---

## 📄 Licença

MIT License - Livre para uso, modificação e distribuição.

---

## 👤 Autor

**Enzo Vieira**  
🎓 Estudante de Análise e Desenvolvimento de Sistemas (5º semestre) — UniBF  
📍 São Paulo, Brasil  

🔗 **Conecte-se comigo:**
- GitHub: [@Enzo-Vieira-DIO](https://github.com/Enzo-Vieira-DIO)
- LinkedIn: [linkedin.com/in/enzovieira](https://linkedin.com/in/enzovieira)
- Email: enzovieira.trabalho@outlook.com

---

## 🏆 Formações & Certificações

- **Formação Linux Fundamentals** — DIO (Digital Innovation One) — *Em andamento*
- **Formação GitHub Certification** — DIO — *Em andamento*
- **Formação Lógica de Programação** — DIO — *Concluído*
- **Introdução à Programação e Pensamento Computacional** — DIO — *Concluído*

---

## 🛠️ Tech Stack

`Java` `Python` `JavaScript` `TypeScript` `SQL` `HTML` `CSS`  
`Spring Boot` `React` `Node.js` `Django` `FastAPI` `Docker` `PostgreSQL` `Linux` `Git` `GitHub Actions`

---

> Projeto desenvolvido como parte da **Formação Linux Fundamentals - DIO**  
> Portfólio de projetos GitHub 🚀

---

⭐ **Deixe uma estrela se este projeto te ajudou!**
