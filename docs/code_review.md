# Code Review — [HOMERO-_issueNumber_] [Short Title](_issueURL_)

> **Branch:** `feature/HOMERO-_issueNumber_-short-description` → `dev`  
> **Reviewer:** @_reviewer_  
> **Author:** @_author_  
> **Review Date:** _YYYY-MM-DD_

---

## 📋 Contexto

> Breve descrição do que essa branch implementa ou corrige, referenciando a issue associada.  
> Ex.: _Esta branch implementa a tela de Perfil do aluno (issue #121), adicionando ViewModel, UseCase e integração com a API de perfil._

---

## ✅ Critérios Gerais

| # | Critério | Status | Observação |
|---|----------|--------|------------|
| 1 | O código compila sem warnings ou erros? | ☐ Sim ☐ Não ☐ N/A | |
| 2 | O SwiftLint não reporta violações novas? | ☐ Sim ☐ Não ☐ N/A | |
| 3 | Não há uso de `force_cast`, `force_try` ou `force_unwrapping`? | ☐ Sim ☐ Não ☐ N/A | |
| 4 | Não há código comentado, `TODO` não rastreado ou `print` esquecido? | ☐ Sim ☐ Não ☐ N/A | |
| 5 | As mudanças estão restritas ao escopo da issue? | ☐ Sim ☐ Não ☐ N/A | |
| 6 | Há testes cobrindo os novos caminhos de código? | ☐ Sim ☐ Não ☐ N/A | |

---

## 🏛️ Arquitetura & Camadas

### Feature (iOS/Features/_FeatureName_)

Cada feature deve conter somente as camadas abaixo. Avalie a presença e a coesão de cada uma.

#### View

- [ ] A View é passiva — não possui lógica de negócio nem chamadas diretas à rede.
- [ ] Toda leitura de estado é feita via ViewModel (`@Bindable` / `@State` via `source`).
- [ ] Ações de UI delegam para o ViewModel (ex.: `viewModel.login()`), nunca executam diretamente.
- [ ] Componentes reutilizáveis são extraídos para `Utils/Components` ou `Features/_Feature_/Components`.
- [ ] O layout utiliza o Design System (estilos, modificadores e extensões de `Utils/`).

> **Pontos identificados:**
> - 

---

#### ViewModel

- [ ] Anotado com `@Observable` e `@MainActor`.
- [ ] Possui um único `Source` (SSoT) que centraliza o estado mutável da tela.
- [ ] Usa `@Discharge` para injetar dependências (UseCase, Coordinator, Session…).
- [ ] Não faz chamadas de rede diretamente — delega ao UseCase.
- [ ] Estados são modelados via enum associado (ex.: `LoginState`) — não há múltiplos booleans de estado soltos.
- [ ] Validações simples de entrada vivem no ViewModel; regras de negócio ficam no UseCase.
- [ ] Métodos são assíncronos quando necessário e protegidos contra chamadas duplicadas (guard `isLoading`).

> **Pontos identificados:**
> - 

---

#### UseCase

- [ ] Exposto como `protocol` — a implementação concreta é `Default_XxxUseCase`.
- [ ] Contém apenas regras de negócio; não conhece detalhes de UI ou de persistência.
- [ ] Delega acesso a dados ao Repository.
- [ ] Lança erros tipados e descritivos; não engole exceções silenciosamente.

> **Pontos identificados:**
> - 

---

#### Repository

- [ ] Exposto como `protocol` — a implementação concreta é `Default_XxxRepository`.
- [ ] Responsável exclusivamente pelo acesso a dados (rede, Core Data, Keychain…).
- [ ] Mapeia respostas brutas de API para modelos de domínio (ex.: `LoginResult`).
- [ ] Não contém lógica de negócio.

> **Pontos identificados:**
> - 

---

#### Route / Coordinator

- [ ] A navegação é modelada via `enum XxxRoute: FlowRoute`.
- [ ] O Coordinator é injetado no ViewModel via `@Discharge` — a View não decide para onde navegar.
- [ ] Não há `NavigationLink` ou `sheet` hardcoded na View sem passar pelo Coordinator.

> **Pontos identificados:**
> - 

---

#### Model / State

- [ ] Modelos de domínio são `struct` imutáveis; só `class` quando há necessidade justificada.
- [ ] Estados de tela usam `enum` com casos semânticos (`.idle`, `.loading`, `.success`, `.error(_)`).
- [ ] Modelos de rede (DTOs) são separados dos modelos de domínio.

> **Pontos identificados:**
> - 

---

### Shared / Utils

- [ ] Componentes novos que servem a mais de uma feature foram colocados em `Utils/Components`.
- [ ] Extensões de tipos nativos foram colocadas em `Utils/Extensions`.
- [ ] Helpers/Managers novos estão em `Utils/Helpers`.
- [ ] Estilos e Modifiers SwiftUI novos estão em `Utils/Styles` e `Utils/Modifiers`.
- [ ] Novos recursos (String Catalogs, assets) foram adicionados em `Resources/`.

> **Pontos identificados:**
> - 

---

### Services

- [ ] Serviços compartilhados (ex.: `NetworkService`) não foram duplicados dentro de features.
- [ ] A camada de API (`Services/API`) está separada da camada de Networking.

> **Pontos identificados:**
> - 

---

## 🔒 Qualidade & Boas Práticas Swift

| # | Critério | Status | Observação |
|---|----------|--------|------------|
| 1 | Uso de `async/await` em vez de closures de completion onde aplicável | ☐ Ok ☐ Revisar | |
| 2 | Erros de cancelamento (`isCancellation`) tratados separadamente | ☐ Ok ☐ Revisar ☐ N/A | |
| 3 | Strings localizáveis usam String Catalogs (sem string literal hardcoded) | ☐ Ok ☐ Revisar | |
| 4 | Acesso a tipos de dado sensíveis (token, senha) não é logado | ☐ Ok ☐ Revisar | |
| 5 | Uso correto de `final` em classes que não devem ser subclassadas | ☐ Ok ☐ Revisar | |
| 6 | Comentários de documentação (`///`) nos protocolos e funções públicas | ☐ Ok ☐ Revisar | |
| 7 | MARK separadores presentes onde o arquivo tem múltiplas seções | ☐ Ok ☐ Revisar | |
| 8 | Sem memory leaks aparentes (sem retain cycles em closures) | ☐ Ok ☐ Revisar | |

---

## 🧪 Testes

- [ ] Existe ao menos um teste unitário para o UseCase novo/modificado.
- [ ] O ViewModel é testado com Mocks dos protocolos (UseCase, Repository).
- [ ] Casos de erro são cobertos por testes, não apenas o caminho feliz.
- [ ] Mocks estão localizados em `Utils/Mocks` e não foram commitados em targets de produção.

> **Cobertura estimada das mudanças:** _%_

---

## 🎨 UI / Design System

> _Preencher apenas se houver mudanças de interface._

- [ ] O design implementado está de acordo com o protótipo aprovado no Figma.
- [ ] Cores usam o sistema de cores do projeto (`Utils/Extensions` / Asset Catalogs) — sem hex literal.
- [ ] Fontes usam as tipografias definidas em `Utils/Fonts`.
- [ ] Ícones estão em `Utils/Icons`.
- [ ] Imagens estão em `Utils/Images` / Asset Catalogs.
- [ ] A UI foi validada em diferentes tamanhos de tela (iPhone SE, iPhone 16 Pro Max).
- [ ] O Dark Mode foi validado (se aplicável).
- [ ] Elementos interativos possuem feedback visual (loading state, disabled state).

> **Screenshots / Gravações:**  
> _Adicionar aqui ou referenciar as screenshots do PR._

---

## 📝 Feedback por Arquivo

> Use esta seção para comentários específicos por arquivo. Remova arquivos sem observação.

### `_FileName_.swift`

```
Linha XX: <descrição do problema ou sugestão>
Sugestão: <alternativa proposta>
```

---

## 🏁 Veredicto Final

| Dimensão | Avaliação |
|----------|-----------|
| Arquitetura | ⭐⭐⭐⭐⭐ |
| Qualidade de Código | ⭐⭐⭐⭐⭐ |
| Testes | ⭐⭐⭐⭐⭐ |
| Aderência ao Design System | ⭐⭐⭐⭐⭐ |

### Decisão

- [ ] ✅ **Aprovado** — pronto para merge.
- [ ] ✅ **Aprovado com ressalvas** — pode mergear após aplicar os pontos indicados.
- [ ] 🔄 **Solicitar alterações** — necessário resolver os itens abaixo antes do merge.

### Itens Bloqueadores

> _Liste os itens que impedem o merge. Remova esta seção se não houver._

- 

### Sugestões Não-Bloqueadoras

> _Melhorias desejáveis mas que não bloqueiam o merge._

- 
