# Painel da vida

Painel pessoal do Paulo: o dia (Rumo), dinheiro (Meu Planner e Finanças), loja (Café e Queijo), SENAI, Fisk, hábitos, metas 2027, saúde, leituras e notas (Segundo cérebro). Funciona no navegador e instala no celular como app.

- **Site:** https://pauloceq.github.io/painel/
- **Login:** o mesmo do Rumo, do Finanças e do painel da loja (mesmo projeto do Supabase). Se você já entrou no Rumo neste aparelho, o Painel abre direto.
- **Ao vivo:** tarefas e hábitos do Rumo (`rumo_itens`), notas do Segundo cérebro (`sc_registros`) e lançamentos do Finanças (`fin_tx`, `fin_meta`). Marcar um hábito aqui marca no Rumo.
- **Resumos do Duet:** loja e Meu Planner chegam 3 vezes ao dia pela rotina "Atualizar Painel da vida", gravados na tabela `painel_itens` (ids `snap-loja`, `snap-planner`, `snap-novidades`, `snap-hist`).
- **Do próprio painel:** metas, saúde, leituras, foco do dia e preferências, também em `painel_itens`. Cada conta só vê os próprios dados (RLS).

## Configuração (uma vez só)
1. **GitHub Pages:** *Settings → Pages* → *Deploy from a branch* → `main` e `/ (root)` → *Save*.
2. **Tabela:** no Supabase, *SQL Editor → New query*, cole [`schema.sql`](schema.sql) e clique em *Run*.

## Instalar
- **Android (Chrome):** menu ⋮ → *Instalar app*.
- **iPhone (Safari):** Compartilhar → *Adicionar à Tela de Início*.

## Como o Duet grava
Abre `https://pauloceq.github.io/painel/#grava=<JSON em base64url>` já logado. O JSON é um objeto ou uma lista de objetos `{ "id": "snap-…", "data": { … } }`. O título da aba vira "Painel · salvo (n)" ou "Painel · erro: …".

Formatos:
- `snap-loja`: `{ resumo: { vendas_hoje, faturamento_hoje, a_liberar, vendas_a_liberar, estoque_abaixo_minimo, compras_a_caminho, vendas_mes, faturamento_mes, liquido_mes, lucro_mes }, contas: [{ conta, vendas, faturamento, liquido, lucro }] }`
- `snap-planner`: `{ mes: { mes, receitas, despesas, saldo, proximas_faturas }, pendentes: [{ data, tipo: "Despesa"|"Receita", descricao, categoria, valor }] }`
- `snap-novidades`: `{ itens: [{ texto, fonte }] }`
- `snap-hist`: `{ dias: [{ data, lucro_mes, faturamento_mes, vendas_mes, saldo, a_liberar, tarefas_abertas }] }` (últimos 60 dias)
