# DevOps Toolbox 🛠️

Coleção de **templates de pipelines**, **scripts** e **utilitários** para uso diário em atividades de **DevOps**, com foco em **Azure DevOps**, automação, padronização e reuso.

Este repositório funciona como um *canivete suíço DevOps*: tudo aquilo que você já fez mais de uma vez e não quer reinventar.

---

<details>
<summary><strong>📌 Conteúdo</strong></summary>

- [Azure DevOps](#azure-devops)
- [Scripts](#scripts)
- [Documentação](#documentação)
- [Como usar](#como-usar)
- [Boas práticas](#boas-práticas)
- [Contribuindo](#contribuindo)
- [Licença](#licença)


</details>


---

## Azure DevOps

### 📂 Estrutura
```
azure-devops/
  templates/
    build/
    deploy/
  examples/
    dotnet/
    node/
    python/
```

### 🎯 Objetivo
- Facilitar o reuso de pipelines
- Padronizar boas práticas
- Reduzir duplicação de YAML
- Servir como referência rápida no dia a dia

### 🧩 Templates
Os templates são pensados para serem reutilizados via `template` ou `extends`.

Exemplo:
```yaml
extends:
  template: azure-devops/templates/build/tpl-build-dotnet.yml
  parameters:
    buildConfiguration: Release
```

Cada template deve conter:
- Descrição no topo do arquivo
- Lista de parâmetros
- Exemplo de uso

---

## Scripts

### 📂 Estrutura
```
scripts/
  bash/
  powershell/
```

### 📜 Convenções
- Scripts devem ter comentário inicial explicando:
  - O que fazem
  - Como usar
  - Pré-requisitos
- Nomes seguem o padrão `verbo-objeto`
  - Ex: `cleanup-acr.ps1`, `rotate-logs.sh`

### 💡 Exemplos
```bash
./cleanup-acr.sh --subscription my-subscription --keep-last 5
```

```powershell
.\rotate-logs.ps1 -Path /var/log -Days 30
```

---

## Documentação

Documentação complementar fica em:
```
docs/
  index.md
```

Use esta pasta para:
- Guias rápidos
- Cheatsheets
- Decisões de arquitetura
- Padrões adotados

---

## Como usar

### Clone o repositório
```bash
git clone https://github.com/Pedroasmaia/devops-toolbox.git
cd devops-toolbox
```

### Use conforme a necessidade
- Copie templates/scripts para seu projeto **ou**
- Utilize como referência
- Execute scripts localmente ou em pipelines

> ⚠️ **Nunca commite segredos**  
> Utilize variáveis de ambiente, Azure Key Vault ou variáveis protegidas de pipeline.

---

## Boas práticas

- Templates pequenos e reutilizáveis
- Scripts idempotentes sempre que possível
- Automação acima de tudo
- Segurança em primeiro lugar
- Documentação simples e objetiva

---

## Contribuindo

Este é um repositório pessoal, mas sugestões são bem-vindas.

Regras básicas:
- Crie branches a partir de `main`
- Documente novos scripts/templates
- Não inclua dados sensíveis ou segredos

Instale:
```bash
pip install pre-commit
pre-commit install
pre-commit run --all-files
```

### Padrão de commits (Conventional Commits)

Formato:
`<tipo>(escopo opcional): descrição curta`

Tipos recomendados:
- `feat`: novo template/script
- `fix`: correção de bug
- `docs`: documentação (README, docs/)
- `refactor`: mudança interna sem alterar comportamento
- `chore`: manutenção (estrutura, CI, configs)

Escopos (sugestões):
`azure-devops`, `pipelines`, `scripts`, `bash`, `powershell`, `terraform`, `docs`, `repo`

Exemplos:
- `feat(azure-devops): adiciona template de build .NET`
- `feat(scripts): adiciona script de cleanup do ACR`
- `fix(pipelines): corrige variável de deploy`
- `docs(readme): adiciona seção de uso`
- `chore(ci): adiciona yamllint`

Breaking change (quando quebrar compatibilidade):
- `feat(scripts)!: muda interface do cleanup-acr`
- ou incluir no corpo: `BREAKING CHANGE: ...`


---

## Licença

Este projeto é licenciado sob a **MIT License**.  
Veja o arquivo [LICENSE](LICENSE) para mais detalhes.

---

## ✍️ Autor

**Pedro Maia**  
DevOps Engineer  

> *Automate what can be automated. Document what can’t.*
