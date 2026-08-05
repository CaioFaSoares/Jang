# Solve Conflict & Merge — [HOMERO-_issueNumber_] [Short Title](_issueURL_)

> **Branch origem:** `feature/HOMERO-_issueNumber_-short-description`  
> **Branch destino:** `dev`  
> **Responsável:** @_responsible_  
> **Data:** _YYYY-MM-DD_

---

## 📋 Contexto

> Breve descrição da issue que está sendo fechada e do estado atual das branches envolvidas.  
> Ex.: _A issue #121 (Perfil do aluno) foi aprovada em code review. A branch `feature/HOMERO-121-profile` possui conflitos com `dev` introduzidos pelo merge da #119 (Dashboard). Este documento coordena a resolução antes do merge final._

---

## 🔍 Pré-Merge — Diagnóstico

Execute os comandos abaixo e registre o resultado antes de iniciar qualquer resolução.

```bash
# 1. Certifique-se de que dev está atualizado
git checkout dev
git pull origin dev

# 2. Acesse a branch da feature
git checkout feature/HOMERO-_issueNumber_-short-description

# 3. Visualize os conflitos existentes
git merge dev --no-commit --no-ff
git status
```

### Arquivos em conflito identificados

> Liste abaixo todos os arquivos reportados por `git status` como conflitantes.

| Arquivo | Tipo de conflito | Camada / Módulo |
|---------|-----------------|-----------------|
| `_path/to/File.swift_` | ☐ Edição × Edição ☐ Adição × Adição ☐ Exclusão × Edição | ☐ View ☐ ViewModel ☐ UseCase ☐ Repository ☐ Model ☐ Shared ☐ Outro |
| | | |

---

## ✅ Critérios Pré-Merge

| # | Critério | Status | Observação |
|---|----------|--------|------------|
| 1 | A branch de destino (`dev`) está atualizada com `origin/dev`? | ☐ Sim ☐ Não | |
| 2 | O code review desta branch foi aprovado? | ☐ Sim ☐ Não | |
| 3 | Todos os checks de CI/CD passam em `dev`? | ☐ Sim ☐ Não ☐ N/A | |
| 4 | Não há outras branches dependentes desta que precisam ser mergeadas antes? | ☐ Sim ☐ Não | |
| 5 | A issue está vinculada ao PR e marcada para fechamento automático (`Closes #_N_`)? | ☐ Sim ☐ Não | |

---

## ⚔️ Resolução de Conflitos por Camada

Analise cada conflito no contexto da camada arquitetural afetada. Use os critérios abaixo como guia de decisão.

---

### View

- [ ] A versão resultante mantém a View passiva (sem lógica de negócio).
- [ ] Bindings e observações de estado continuam corretos após a resolução.
- [ ] Nenhum componente de `Utils/Components` foi duplicado localmente para contornar o conflito.

> **Decisões tomadas:**
> - 

---

### ViewModel

- [ ] O `Source` (SSoT) resultante é consistente — não há propriedades de estado duplicadas das duas versões.
- [ ] As injeções via `@Discharge` não foram removidas ou substituídas por instanciação direta.
- [ ] A lógica de validação e a lógica de negócio continuam nos lugares corretos após o merge.

> **Decisões tomadas:**
> - 

---

### UseCase / Repository

- [ ] Protocolos não sofreram alterações silenciosas de assinatura que quebram implementações.
- [ ] Implementações `Default_Xxx` refletem corretamente o protocolo após a resolução.
- [ ] Nenhuma regra de negócio migrou acidentalmente para o Repository (ou vice-versa).

> **Decisões tomadas:**
> - 

---

### Model / State

- [ ] Enums de estado (`.idle`, `.loading`, `.success`, `.error`) não tiveram casos removidos involuntariamente.
- [ ] Modelos de domínio não foram mesclados com DTOs de rede.
- [ ] Propriedades novas adicionadas pelas duas branches não se sobrepõem semanticamente.

> **Decisões tomadas:**
> - 

---

### Shared / Utils / Services

- [ ] Extensions e Helpers não foram duplicados entre as versões conflitantes.
- [ ] Novos componentes de ambas as branches foram mantidos em `Utils/Components` (sem regredir para inline).
- [ ] O `NetworkService` e serviços compartilhados não foram alterados de forma inconsistente.

> **Decisões tomadas:**
> - 

---

### Recursos (Assets, String Catalogs, `Info.plist`)

- [ ] String Catalogs mantêm todas as chaves de localização das duas versões.
- [ ] Asset Catalogs não perderam imagens/cores de nenhuma das branches.
- [ ] O `Info.plist` (se conflitante) foi resolvido preservando todas as permissões necessárias.

> **Decisões tomadas:**
> - 

---

## 🛠️ Pós-Resolução — Validação Local

Execute a sequência abaixo após resolver todos os conflitos e antes de fazer o push.

```bash
# 1. Confirme que não há marcadores de conflito esquecidos
grep -rn "<<<<<<\|=======\|>>>>>>" --include="*.swift" .

# 2. Compile o projeto (via xcodebuild ou Xcode)
xcodebuild -workspace Homero.xcworkspace \
           -scheme Homero \
           -destination 'platform=iOS Simulator,name=iPhone 16' \
           build | tail -5

# 3. Execute os testes
xcodebuild test \
           -workspace Homero.xcworkspace \
           -scheme Homero \
           -destination 'platform=iOS Simulator,name=iPhone 16' \
           | tail -10

# 4. Finalize o merge e faça o push
git add .
git commit -m "chore: resolve conflicts with dev — HOMERO-_issueNumber_"
git push origin feature/HOMERO-_issueNumber_-short-description
```

### Resultados

| Verificação | Resultado | Observação |
|-------------|-----------|------------|
| Sem marcadores de conflito residuais | ☐ Ok ☐ Falhou | |
| Build sem erros | ☐ Ok ☐ Falhou | |
| Build sem warnings novos | ☐ Ok ☐ Falhou | |
| Todos os testes passam | ☐ Ok ☐ Falhou | |
| SwiftLint sem violações novas | ☐ Ok ☐ Falhou | |

---

## 🔀 Merge Final

Após o push, realize o merge via Pull Request no GitHub seguindo o fluxo padrão do projeto.

- [ ] O PR está apontando para `dev` (não para `main`).
- [ ] O PR referencia a issue com `Closes #_N_` na descrição.
- [ ] O squash/merge foi feito conforme a convenção do projeto.
- [ ] A branch de feature foi deletada após o merge.
- [ ] A issue foi fechada automaticamente ou fechada manualmente.
- [ ] O `dev` local foi atualizado após o merge (`git pull origin dev`).

---

## 📝 Observações Gerais

> _Registre aqui qualquer decisão de design tomada durante a resolução de conflitos que possa impactar futuras branches, ou contexto importante para a equipe._

- 

---

## 🏁 Status Final

| Dimensão | Avaliação |
|----------|-----------|
| Conflitos resolvidos corretamente | ⭐⭐⭐⭐⭐ |
| Integridade arquitetural preservada | ⭐⭐⭐⭐⭐ |
| Build & testes passando | ⭐⭐⭐⭐⭐ |
| Merge concluído | ☐ Sim ☐ Não |
