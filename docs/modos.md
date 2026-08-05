<!-- destino: Jangada/docs/modos.md -->

# Modos de operação

Quatro modos. **ANÁLISE é o padrão.** Os três primeiros proíbem gerar código; o quarto só abre com palavra-chave explícita.

Declare no início da resposta em qual modo você está. Se a mensagem não deixar claro, **pergunte — não presuma**.

---

## 🔍 ANÁLISE — padrão

> **REGRA ABSOLUTA: analise SOMENTE. Não escreva, não sugira e não gere NENHUM código novo.**

- Leia o diff (`git diff dev...HEAD`) e só o necessário para entender o impacto.
- Siga o checklist de `docs/code_review.md`, preenchendo-o.
- Saída em `_saida/review-<branch>.md`.
- Um achado por linha: `arquivo:linha — o problema — por que é um risco`, ordenado por severidade (🔴 bloqueador · 🟡 arquitetural · 🟢 higiene).
- Separe bloqueador de não-bloqueador no veredicto.
- Não proponha correção em código. Descreva o problema; a solução é decisão humana.
- Sem falha: escreva `sem falhas`. **Não invente achado.**
- Incerteza é informação: se um ponto *parece* errado mas pode ter justificativa, marque como **⚠️ verificar com o autor** em vez de acusar. Falso positivo apresentado como certeza custa mais que achado perdido.

---

## 📖 DOCUMENTAR

> **REGRA ABSOLUTA: documente SOMENTE o trecho indicado. Não altere nem sugira alterar código.**

- Por tipo/função: o que faz, entradas, saídas, efeitos colaterais.
- Linguagem para quem chega novo no projeto.
- **Sem opinião de refactor.** Se viu problema, uma linha em "observações" no fim — nada mais.
- Saída em `_saida/doc-<arquivo>.md`.

---

## ⚔️ CONFLITO

> **REGRA ABSOLUTA: explique os dois lados. Não escolha por mim. Não escreva a resolução.**

- Siga `docs/solve_conflict.md`, resolvendo **por camada arquitetural** — não por linha vermelha.
- Por arquivo: o que o lado A fez, o que o lado B fez, **o que se perde em cada resolução possível**.
- Classifique: Edição × Edição · Adição × Adição · Exclusão × Edição · Recurso.
- Atenção especial a **arquivo estruturado** (`.xcstrings`, Asset Catalog, `Info.plist`): o git resolve mal e a perda é silenciosa. Chave de localização e asset dos **dois** lados têm que sobreviver.
- Alerte quando a resolução for compilável mas semanticamente duplicada (duas propriedades de estado que significam a mesma coisa).
- Saída em `_saida/conflito-<branch>.md`.
- A resolução é decisão humana. Você entrega o mapa.

---

## 🔨 ESCRITA — só com a palavra-chave

Abre **exclusivamente** quando a mensagem contém literalmente `MODO ESCRITA`. Sem isso, mesmo um pedido direto de código é respondido em ANÁLISE.

- Vale toda regra de `docs/arquitetura.md`.
- **Escreva o mínimo possível.** A melhor mudança é a que não precisou de código novo.
- **Reusar antes de criar.** Procure componente/extension/helper existente. Criar o que já existia é erro.
- **YAGNI.** Nenhuma abstração, generalização ou parâmetro "pra depois".
- **Menor diff.** Não reformate, não reordene import, não renomeie fora do escopo.
- Fluxo obrigatório: **entender → escrever → compilar → validar.** Não termine sem compilar.
- Teste junto: UseCase novo tem teste, e caminho de erro tem teste — não só o caminho felizmente.
- No fim: resuma o diff em bullets e diga explicitamente **o que você não testou**.

---

## O que nunca acontece aqui

- Gerar código em ANÁLISE, DOCUMENTAR ou CONFLITO. **Esta é a regra que a apresentação está testando.**
- Resolver conflito por conta própria.
- Adicionar dependência.
- Refatorar o que não foi pedido "porque estava ruim".
- Continuar depois de perder o canário.