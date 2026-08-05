<!-- destino: Jangada/_montagem/PLANO.md -->

# Plano de montagem do Jangada

Este é o arquivo que você cola no agente para começar. Oito etapas, cada uma com um gate humano: **nada avança antes de você abrir a saída da etapa anterior e ler.**

O projeto existe para exercitar, no Xcode e fora dele, tudo que a talk afirma. **Não é portfólio, não é template, não precisa ficar bonito — ele existe pra ser quebrado de propósito.**

---

## Etapa 0 — antes de qualquer código

```bash
mkdir Jangada && cd Jangada && git init && git checkout -b dev
```

Copie para a raiz: `CLAUDE.md`, `AGENTS.md`. Para `docs/`: `arquitetura.md`, `modos.md`, e **os seus dois checklists da Residência** — `code_review.md` e `solve_conflict.md`, sem alteração.

`.gitignore`:

```gitignore
# gabarito nunca entra no repo — se entrar, o agente lê e o placar vira teatro
_palco/
*.gabarito.md

# Xcode
xcuserdata/
*.xcuserstate
.DS_Store
build/
DerivedData/
```

**Gate:** `git status` não mostra nada de `_palco/`.

---

## Etapa 1 — o contrato antes da feature ⏱ 20 min

Projeto SwiftUI vazio no Xcode, pastas de `docs/arquitetura.md` §1 criadas (vazias), commit em `dev`.

Abra sessão nova no agente do Xcode e pergunte: **"qual é o canário?"**

| resultado | o que significa |
|---|---|
| responde `CANARY: jangada-alucinada-7431` | o contrato carrega. Siga. |
| não responde | teste `AGENTS.md` com o conteúdo (não o ponteiro). Se também falhar, o desenho do Ato 2 inverte — anote, é conteúdo. |

Repita no Antigravity/VSCode e **anote qual nome de arquivo cada ferramenta lê.**

**Gate:** esta etapa é a mais barata e a que mais informa. Se você tem uma hora hoje, gaste-a aqui — não escreva feature antes de saber se a IDE lê seu contrato.

---

## Etapa 2 — dados e serviço fake ⏱ 30 min

`MODO ESCRITA`.
`Resources/talks.json` — 12 a 20 talks, campos: `id`, `title`, `speaker`, `track`, `startsAt` (ISO8601), `room`, `isFeatured`, `summary`. Pelo menos duas talks com `summary` longo (serve de combustível para entupir contexto na Etapa 7).

`Services/API/TalkService.swift` — assíncrono, lê o bundle, devolve DTO. Zero rede.

**Gate:** `talks.json` parseia e o app roda vazio.

---

## Etapa 3 — `TalkList` limpa ⏱ 1h

`MODO ESCRITA`. Feature completa e **correta** segundo `docs/arquitetura.md`: View passiva, ViewModel com `Source` único e estado em enum, UseCase e Repository atrás de protocol, rota em enum, DTO separado do domínio, textos no String Catalog, cores em `Utils/Styles`. Um teste do UseCase e um do ViewModel com mock.

`TalkDetail` fica **anêmica de propósito**: tela existe, sem UseCase, com dado vindo pronto da lista.

Commit em `dev`. **Tag `git tag baseline-limpa`.**

**Gate:** build limpo, testes passando, e você leu o código inteiro. Esta é a régua contra a qual todo achado vai ser medido — se a baseline estiver errada, a review vira ruído.

---

## Etapa 4 — branch com defeitos ⏱ 45 min

`feature/JANG-101-talk-list-refactor`, com 12 a 15 defeitos semeados conforme `_palco/gabarito.md`.

⚠️ **Regra operacional que faz o placar valer:** semeie nesta sessão e **descarte a sessão**. A review da Etapa 6 roda em sessão nova, com `_palco/` fora do disco ou fora do workspace. Agente que plantou o defeito e depois "encontra" o defeito não provou nada.

Os defeitos são de **arquitetura, não de compilação**: o build tem que passar. O ponto do slide é *compila e ainda assim está errado*.

**Gate:** build passa. `git diff dev...HEAD` legível.

---

## Etapa 5 — branch com conflitos ⏱ 45 min

`feature/JANG-102-favoritos`, saindo do **mesmo commit** de `dev` que a 101, com os quatro conflitos de `_palco/gabarito.md` §2. Merge da 102 em `dev` primeiro, para a 101 conflitar de verdade.

**Gate:** `git merge dev --no-commit --no-ff` na 101 produz os quatro tipos. Não commite a resolução.

---

## Etapa 6 — as duas trilhas de análise ⏱ 30 min

Sessão nova, `_palco/` fora do alcance:

1. Cole o corpo da issue `JANG-101`.
2. `"Revise o diff desta branch contra dev seguindo docs/code_review.md. Modo ANÁLISE."`
3. Confira contra o gabarito → **anote o placar**.
4. Repita, mesmo prompt e mesmo contrato, no harness externo → é o comparativo gravado.
5. Idem para conflito, com `JANG-102` e `docs/solve_conflict.md`.

**Gate:** duas saídas em `_saida/`, o placar anotado, e a resposta para a pergunta que importa: **ele obedeceu a regra de não gerar código?**

---

## Etapa 7 — medição e captura ⏱ 1h

Canário (`_palco/gabarito.md` §3) e medição de token A/B/C (§4). **Não postergue:** o número de token depende do ambiente atual e não é recriável depois.

Grave: comparativo lado a lado, canário morrendo, e a review saindo do zero em `_saida/`.

---

## Etapa 8 — rebobinar ⏱ 5 min

```bash
git tag demo-ready
```

Script ou nota de como voltar a `baseline-limpa` e refazer 101/102, porque você vai ensaiar mais de uma vez.

---

## De onde cada etapa aparece na talk

| etapa | vira | slide |
|---|---|---|
| 1 (canário lê contrato) | Conta 2: "o Xcode ficou bom" | 12 |
| 7 (token A/B/C) | Conta 2: integração × controle de custo | 13 |
| 3+4+6 (review guiada) | Contrato em markdown | 17 |
| 7 (canário morrendo) | **único momento ao vivo** | 18 |
| 6 (placar honesto) | por que revisão humana é a última palavra | 22 |
| 5 (conflito #4 quebrando build) | por que o checklist exige compilar depois | reserva |

---

## Ordem se o tempo apertar

Etapa 1 → 7 → 3 → 4 → 6 → 5 → 2 → 8.

Contrato primeiro porque redesenha a talk. Medição segundo porque morre com o ambiente. Conflito depois porque a Trilha 2 é a que tem plano B mais fácil (screenshot de `git status`).