# Azure Policy Library (Azure)

Este diretório faz parte do repositório **devops-toolbox** e contém uma biblioteca organizada de **Azure Policies prontas para uso em ambientes corporativos**, separadas por categoria (Segurança, FinOps e Governança), além de **Initiatives** para aplicar padrões completos em escala.

O objetivo é facilitar a implementação de **controles automáticos no Azure**, reduzindo riscos, custos e inconsistências de configuração.

---

## 🧱 Categorias

### 🔐 Security (Segurança)

Policies voltadas para proteção do ambiente e prevenção de configurações inseguras.

Exemplos:
- Bloquear Storage Accounts públicos
- Exigir HTTPS em recursos
- Restringir SKUs não aprovadas
- Exigir Managed Identity

📌 Recomendado para: **Management Group** (padrão global)

---

### 💰 FinOps (Custos)

Policies para controle financeiro, padronização de tags e bloqueio de desperdício.

Exemplos:
- Exigir tags obrigatórias (`costCenter`, `owner`, `environment`)
- Bloquear regiões fora do padrão
- Bloquear SKUs premium sem aprovação

📌 Recomendado para: **Management Group ou Subscription**

---

### 🧩 Governance (Governança)

Policies para padronização, observabilidade e conformidade.

Exemplos:
- Naming convention
- Forçar Diagnostic Settings habilitado
- Garantir backup habilitado

📌 Recomendado para: **Subscription / Resource Group**

---

### 📦 Initiatives (Baselines)

Initiatives agrupam múltiplas policies e permitem aplicar um baseline completo.

Exemplo:
- `landing-zone-baseline.json` → conjunto recomendado para Landing Zones

📌 Recomendado para: **Management Group**

---

## ⚠️ Nível de Risco (Risk Level)

Cada policy pode ser classificada em:

- 🟢 **Low** → Audit / recomendações, sem impacto operacional
- 🟡 **Medium** → Pode bloquear padrões específicos ou exigir ajustes
- 🔴 **High** → Pode impedir deploys e impactar workloads existentes

📌 Sugestão prática:  
Comece sempre com **Audit**, revise os resultados e depois migre para **Deny**.

---

## 🎯 Scope Recomendado

| Scope | Quando usar |
|------|-------------|
| Management Group | Padronização global (Landing Zones) |
| Subscription | Regras específicas por ambiente (Dev/Prod) |
| Resource Group | Casos específicos por aplicação ou time |

---

# 🚀 Como aplicar

## 1) Portal Azure (Assign Policy)

1. Acesse **Azure Policy**
2. Vá em **Definitions**
3. Clique em **+ Policy definition**
4. Cole o JSON da policy
5. Vá em **Assignments**
6. Clique em **Assign policy**
7. Selecione o **scope** (MG / Subscription / RG)
8. Configure parâmetros (se houver)

---

## 2) Azure CLI

### Criar a policy definition
```bash
az policy definition create \
  --name "deny-public-storage" \
  --display-name "Deny Public Storage Accounts" \
  --description "Blocks public access on Storage Accounts" \
  --rules security/deny-public-storage.json \
  --mode All
