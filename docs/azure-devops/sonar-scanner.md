# SonarQube Scanner Template

Template de steps para **executar análise de código no SonarQube** dentro de uma pipeline do **Azure DevOps**.  
A análise roda **somente** quando o build está na branch configurada em `branchDefault`.

> Arquivo: `templates/sonar-scanner.yaml`

---

## O que este template faz

Quando a pipeline roda na branch definida em `branchDefault`, ele executa:

1. **Prepare analysis on SonarQube Server** (SonarQubePrepare)
2. **Run Code Analysis** (SonarQubeAnalyze)
3. **Publish Quality Gate Result** (SonarQubePublish)

Se o build estiver em qualquer outra branch, **os steps não rodam** (por causa do `condition`).

---

## Pré-requisitos

- Um **Service Connection** do SonarQube configurado no Azure DevOps com o nome:
  - `SonarQube`
- Variável `imageVersion` disponível na pipeline (usada em `cliProjectVersion`)
- Extensão do SonarQube instalada no Azure DevOps

---

## Parâmetros

| Parâmetro | Obrigatório | Default | Descrição |
|----------|-------------|---------|-----------|
| `sonarProjectKey` | recomendado | `""` | Chave do projeto no SonarQube |
| `branchDefault` | recomendado | `""` | Branch que habilita a execução do Sonar (ex: `main`) |

> A condição compara com `refs/heads/<branchDefault>`.

---

## Condição de execução

Os steps só executam quando:

```
Build.SourceBranch == refs/heads/<branchDefault>
```

---

## Exemplo de uso

```yaml
steps:
  - template: templates/docker-build-template.yml
    parameters:
      sonarProjectKey: "minha-org_meu-projeto"
      branchDefault: "main"
```

---

## Observações

- Scanner CLI versão `8.0.1.6346`
- `cliProjectVersion` usa `$(imageVersion)`

---

## Troubleshooting

- Confirme a branch correta
- Verifique o nome do service connection
- Confirme se o projeto existe no SonarQube
