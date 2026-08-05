<!-- destino: Jangada/docs/arquitetura.md -->

# Arquitetura, estilo e convenções

Referência estável. Vale para **construir** (`MODO ESCRITA`) e para **revisar** (`ANÁLISE`) — é o mesmo contrato nos dois sentidos.

---

## 1. Forma do repo

```
Jang/  (raiz do repo)
├── CLAUDE.md              ← contrato-roteador (fonte única)
├── AGENTS.md              ← ponteiro
├── docs/                  ← FÁBRICA (estável entre execuções)
│   ├── arquitetura.md
│   ├── modos.md
│   ├── code_review.md     ← checklist da Residência, copiado
│   └── solve_conflict.md  ← idem, de conflito
├── _montagem/PLANO.md     ← como este projeto é construído
├── _saida/                ← PRODUTO: artefato gerado pelo agente
├── Jang/
│   ├── App/
│   ├── Features/
│   │   ├── TalkList/      ← View · ViewModel · UseCase · Repository · Model · Route
│   │   └── TalkDetail/    ← mesma forma, deliberadamente incompleta
│   ├── Utils/
│   │   ├── Components/    ← componente usado por 2+ features
│   │   ├── Extensions/
│   │   ├── Styles/
│   │   └── Mocks/         ← nunca em target de produção
│   ├── Services/API/      ← fake: lê JSON do bundle
│   └── Resources/         ← talks.json · Localizable.xcstrings · Assets
└── JangTests/
```

`TalkList` é a feature completa. `TalkDetail` é anêmica **de propósito** — serve para o agente apontar *o que falta*, que é um tipo de achado diferente de *o que está errado*.

---

## 2. Restrições do laboratório

Não negociáveis. Cada uma protege um momento da apresentação:

1. **Offline.** Wi-Fi de evento cai. Zero chamada de rede real — a camada de rede existe na forma, não no tráfego.
2. **Sem framework privado.** Onde `code_review.md` cita `@Discharge` e `FlowRoute` (do projeto Homero), aqui é injeção por `init` e `enum` de rota simples. Isso é vantagem: a plateia também não tem aquele framework, e o checklist sobrevive à substituição.
3. **Pequeno.** Duas features, uma camada compartilhada, um serviço fake. Passar disso deixa o diff ilegível no projetor.
4. **Reproduzível do zero.** Todo passo está escrito ou em script — o repo precisa rebobinar entre ensaio e palco.
5. **Legível a 10 metros.** Nome curto. Nada de `TalkDetailViewModelFactoryProtocol`.

---

## 3. Regras de camada

- **View** — passiva. Sem regra de negócio, sem rede, sem formatação de dado. Lê estado via ViewModel, delega ação pro ViewModel.
- **ViewModel** — `@Observable` + `@MainActor`. **Um** `Source` como única fonte de estado mutável. Estado é **enum** (`.idle / .loading / .success / .error`), nunca coleção de `Bool` soltos. Não chama rede: chama UseCase.
- **UseCase** — `protocol` + `Default_XxxUseCase`. Só regra de negócio. Não conhece UI nem persistência. Erro tipado, nunca engolido.
- **Repository** — `protocol` + `Default_XxxRepository`. Só acesso a dado. Mapeia DTO → domínio. **Zero** regra de negócio (ordenar, filtrar por destaque, priorizar: é negócio).
- **Route** — `enum XxxRoute`. A View não decide destino: sem `NavigationLink`/`sheet` com destino concreto hardcoded.
- **Model** — domínio é `struct` imutável. DTO de rede separado do modelo de domínio.
- **Dependência** — injetada por `init`. Nunca instanciada dentro de quem usa.

---

## 4. Estilo Swift/SwiftUI

**Modo de linguagem: Swift 6.** `SWIFT_VERSION = 6.0` em Debug e Release, com `SWIFT_DEFAULT_ACTOR_ISOLATION = MainActor` e `SWIFT_APPROACHABLE_CONCURRENCY = YES`. Deployment target iOS 27.

Consequência para quem revisa: **defeito de concorrência não compila.** `@MainActor` faltando, estado mutável compartilhado sem isolamento, `Sendable` violado — o compilador barra antes do PR. Achado dessa classe apontado em código que compila é falso positivo. O que sobrevive ao Swift 6 e ainda assim está errado é violação de **camada** (§3) e de estilo, não de concorrência.

`ExistentialAny` **não** está ligado: `protocol` aparece sem `any` e isso é correto aqui.

- `async/await`. Sem closure de completion em código novo.
- `try!`, `as!` e force unwrap **proibidos**. Erro de decode é caminho tratado.
- `final` em classe que não é feita pra herança.
- Texto de UI **sempre** via String Catalog. Zero literal na View.
- Cor e fonte **sempre** via Asset Catalog / `Utils/Styles`. Zero hex literal.
- Cancelamento de `Task` tratado separado de erro real.
- Nunca logar dado sensível (token, senha, sessão) — nem em `print`, nem em log estruturado.
- Sem `print` esquecido, sem código comentado, sem `TODO` sem issue.
- Método assíncrono público protegido contra chamada duplicada (`guard` de estado).
- `///` em protocolo e API pública. `// MARK:` quando o arquivo tem mais de uma seção.

---

## 5. Convenções de trabalho

| item | regra |
|---|---|
| branch base | `dev` |
| branch de trabalho | `feature/JANG-<n>-descricao-curta` |
| PR | sempre pra `dev`, nunca `main`, com `Closes #<n>` |
| issue | título curto + 3-5 linhas de escopo |
| commit | `feat:` · `fix:` · `chore:` |

As issues precisam existir de verdade no GitHub, com corpo escrito: o fluxo demonstrado é **colar o corpo da issue no agente** e ele preencher o checklist. Issue vazia estraga a demo.

---

## 6. Comandos

O deployment target é iOS 27, então o destino precisa ser um device que tenha runtime iOS 27 instalado (`xcrun simctl list runtimes`). Hoje o mais novo disponível é o `iPhone 17` — **`iPhone 16` não serve** e falha com "Unsupported destination".

```bash
# build
xcodebuild -scheme Jang \
  -destination 'platform=iOS Simulator,name=iPhone 17' build | tail -5

# testes
xcodebuild test -scheme Jang \
  -destination 'platform=iOS Simulator,name=iPhone 17' | tail -10

# testes em dois passos — use se o passo único acima for barrado ou travar
xcodebuild build-for-testing -scheme Jang \
  -destination 'platform=iOS Simulator,name=iPhone 17' | tail -5
xcodebuild test-without-building -scheme Jang \
  -destination 'platform=iOS Simulator,name=iPhone 17' | tail -10

# diff da branch contra dev
git diff dev...HEAD

# marcador de conflito esquecido
grep -rn "<<<<<<\|=======\|>>>>>>" --include="*.swift" .
```

No agente do Xcode, prefira as ferramentas nativas de build e leitura de erro em vez de shell.