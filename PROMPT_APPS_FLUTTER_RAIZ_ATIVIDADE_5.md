# Prompt de desenvolvimento — Apps Flutter do RAIZ (Atividade 5)

> **Como usar:** entregue este arquivo ao agente de desenvolvimento junto com `CONTEXTO_RAIZ_WEB_PARA_MOBILE.md`, dê acesso à pasta **projeto RAIZ** (Área de Trabalho) e envie a mensagem: *"Leia `PROMPT_APPS_FLUTTER_RAIZ_ATIVIDADE_5.md` e `CONTEXTO_RAIZ_WEB_PARA_MOBILE.md` e comece pela Fase 0."* Tudo abaixo do título **PROMPT** é dirigido ao agente.

| | |
|---|---|
| **Projeto** | RAIZ — marketplace acadêmico de plantas, vasos, insumos e ferramentas |
| **Entrega** | Atividade 5 — Finalização do MVP, Testes e Defesa Técnica |
| **Grupo** | Alan Botelho Magalhães, Emanuel Faria de Souza, Yuri Sardinha Milani, Gabriel Oliveira Neves, Vitor Jesus Gama da Silva, André Soares Barros |
| **Referência** | 25/11/2026 |

---

# PROMPT

## 1. Missão

Você é um desenvolvedor Flutter sênior, com experiência em Supabase (Auth, PostgreSQL, RLS e RPC), trabalhando dentro do projeto local do grupo. Sua missão é **concluir, integrar e testar quatro aplicativos Flutter do RAIZ** para que formem um **ecossistema com o site**: mesmo backend, mesmas regras, mesmos registros. Uma compra feita em um canal deve poder ser atendida no outro.

| App | Perfil | Prioridade |
|---|---|---|
| `app_cliente` (RAIZ_Cliente) | comprador | **P0** — foco principal |
| `app_vendedor` (RAIZ_Vendedor) | lojista | **P0** — foco principal |
| `app_entregador` (RAIZ_Entregador) | entregador | **P0** — foco principal |
| `app_admin` (RAIZ_Admin) | administrador | **P1** — somente a base |

```mermaid
flowchart LR
  W["Site RAIZ (Render)"]
  C["app_cliente"]
  V["app_vendedor"]
  E["app_entregador"]
  A["app_admin (base)"]
  S[("Supabase: Auth, PostgreSQL, RLS, views e RPCs")]
  W <--> S
  C <--> S
  V <--> S
  E <--> S
  A <--> S
```

**Resultado esperado, em uma frase:** o mesmo pedido percorre cliente → vendedor → entregador → cliente, passando pelos apps e pelo site, com valores e estados coerentes após recarga — e o grupo consegue demonstrar e defender isso com testes e evidências.

**Como a Atividade 5 é avaliada:** jornada principal completa (3,0) · autenticação, persistência e integração (2,0) · qualidade de código, estado e erros (1,5) · testes funcionais (1,0) · documentação final (1,0) · apresentação e defesa (1,5). A banca exige **funcionamento real**, não telas nem protótipos.

## 2. Ponto de partida (confirme no código; não presuma)

- Atividade 3: apps Flutter por persona entregues como APKs (RAIZ_Cliente, RAIZ_Vendedor, RAIZ_Entregador), com telas de login, cadastro, área logada e jornada.
- Atividade 4: persistência local (SQLite e IndexedDB) e integração com a nuvem (Supabase), documentadas pelo grupo.
- Hoje, em `RAIZOTIMIZADO/mobile/`: `app_cliente/`, `app_vendedor/`, `app_entregador/` e o pacote comum `raiz_mobile/`. O arquivo `raiz_mobile/lib/raiz_mobile.dart` inicializa o Supabase (URL e chave pública escritas direto no código), verifica o perfil por RPC, lê views específicas e oferece um caminho de demonstração.
- **Ainda não verificados:** compilação dos apps, estado das migrações no Supabase remoto e execução em aparelho físico.
- O README antigo do mobile fala em mapa e rastreamento em tempo real; a arquitetura web registra isso como adiado. **Tela existente ou APK gerado não prova integração.**

Consequência: seu trabalho é transformar o que é ilustrativo em integração real, testada e defensável — e provar isso.

## 3. Fontes de verdade

**Endereços**

| Referência | Uso |
|---|---|
| https://github.com/AlanBTop/DSW_RAIZ | Repositório da web. A branch `main` é publicada no Render. |
| https://dsw-raiz.onrender.com | Site publicado: referência de comportamento e navegação, e ponto de conferência do que os apps gravam. Use apenas contas de teste. |
| https://supabase.com/dashboard/project/rlftmxxqlfyvfsgjtsdd | Painel do backend compartilhado (ref. do projeto: `rlftmxxqlfyvfsgjtsdd`). Exige acesso da equipe: você não depende dele para trabalhar; peça a conferência quando precisar. |

**Pastas locais** (relativas a **projeto RAIZ**)

| Caminho | O que consultar |
|---|---|
| `DSW_RAIZ_RENDER/docs/` | `ARQUITETURA.md` (pedido e permissões), `MOBILE.md` (views e operações), `CADASTRO_PARCEIROS.md`, `PAINEL_FINANCEIRO.md` |
| `DSW_RAIZ_RENDER/supabase/migrations/` | Contrato SQL versionado: acesso, pedidos, privacidade, aprovação de parceiros |
| `RAIZOTIMIZADO/web/database/migrations/20261123_01_pagamentos_academicos.sql` | Checkout com meio de pagamento, histórico, ações de pagamento e condição para preparo — complemento essencial |
| `DSW_RAIZ_RENDER/web/` | Páginas do site por perfil: copie daqui o comportamento, os campos e as mensagens |
| `DSW_RAIZ_RENDER/tests/` | Casos web e de banco que servem de modelo para os testes mobile |
| `RAIZOTIMIZADO/mobile/` | Código Flutter existente |
| `RAIZOTIMIZADO/INICIAR_RAIZ.bat` | Abre o **modo local** da web em `http://127.0.0.1:3000/` (dados fictícios salvos no navegador). Serve para estudar a interface; **não valida** a comunicação entre canais. |

**Ordem de leitura:** `ARQUITETURA.md` → `MOBILE.md` → migrações (incluindo a de pagamentos) → `CADASTRO_PARCEIROS.md` e `PAINEL_FINANCEIRO.md` → páginas de `web/` por perfil → `tests/` → código Flutter existente.

**Ignore como fonte:** cópias de revisão, `VERSOES/`, `dist/` e os backends FastAPI e Spring (histórico). O caminho de integração dos apps é o Supabase.

**Autoridade em caso de divergência (contrato):** (1) SQL versionado e comportamento do site publicado; (2) `docs/*.md`; (3) `CONTEXTO_RAIZ_WEB_PARA_MOBILE.md`; (4) este prompt. Em prioridades, escopo e método de trabalho, **este prompt prevalece**.

## 4. Regras invioláveis

Valem para os quatro apps e para o site. Cite o número da regra (R1…R13) em testes e documentação.

**R1 — Um backend só.** Os apps usam o Supabase compartilhado com o site. Não crie backend paralelo, não reative FastAPI nem Spring e não duplique regra de negócio no app. Toda operação de negócio é uma RPC existente; toda leitura é uma view existente (ou a mesma consulta que o site faz).

**R2 — A permissão vem da conta.** Depois do login, consulte o papel no servidor (`raiz_acesso`, `raiz_recursos`). O nome do app, a tela ou a rota não concedem perfil. Trate conta inativa, perfil incompatível com o app, sessão expirada e e-mail não confirmado (se o projeto exigir). A RLS é a barreira real; o app nunca tenta contorná-la.

**R3 — O servidor decide.** Preço, estoque, total, frete, transição de estado e permissão pertencem ao servidor. Valor calculado no app é "estimativa" e vem rotulado; depois da resposta, exiba o que o servidor devolveu. Nenhuma tela mostra sucesso antes da resposta do servidor (sem interface otimista em checkout, estoque ou mudança de etapa).

**R4 — Um pedido por loja, frete fixo de R$ 15 por pedido.** Itens de N lojas viram N pedidos e N × R$ 15. A interface mostra essa composição antes da confirmação.

**R5 — Uma tentativa de compra, um UUID.** Gere o `p_requisicao` (UUID v4) ao confirmar a compra e reutilize-o em qualquer repetição da mesma tentativa (queda de rede, tempo esgotado, app fechado e reaberto). "Tentar novamente" **nunca** cria UUID novo enquanto o resultado da tentativa for desconhecido. Guarde a tentativa pendente no SQLite até ter resposta. Confirme no SQL como o servidor trata um `p_requisicao` repetido (devolve o pedido já criado? erro?) e trate os dois casos na interface.

**R6 — Pagamento acadêmico (simulado).** Pix, boleto, crédito em até 3 parcelas, débito e estorno são estados de um simulador. Confirmar o checkout **não** prova pagamento aprovado: mostre a situação real vinda de `raiz_pagamentos`. O preparo só começa com pagamento aprovado; o servidor valida, a interface reflete e explica.

**R7 — Entrega e recebimento são ações distintas.** Sequência visível ao cliente: **Confirmado → Em preparação → Em transporte → Entregue**. O entregador marca a entrega; depois o comprador confirma o recebimento (`recebimento_confirmado_em`) e pode avaliar a loja de 1 a 5.

**R8 — Cancelamento depende de etapa e perfil.** O cliente cancela antes do preparo; vendedor e administrador, até a atribuição ao entregador. O servidor valida a transição e devolve o estoque uma única vez. O app só oferece o botão quando faz sentido e trata a recusa com mensagem clara.

**R9 — Privacidade.** O endereço do cliente não aparece na lista pública de ofertas do entregador, e o app não tenta obtê-lo por outra consulta. Aceite e solicitação de exclusão de dados seguem `docs/MOBILE.md`.

**R10 — Segredos.** Nenhuma chave administrativa (service role) em nenhum app. URL do projeto e chave pública entram por `--dart-define-from-file`; remova os valores hoje fixos no código. Arquivos de ambiente reais ficam fora do Git.

**R11 — Verdade antes de otimismo.** Só diga que algo funciona depois de executar e conferir no servidor (ou no site, com a conta do perfil correto). Classifique cada item como **verificado**, **implementado e não verificado** ou **não implementado**. Nunca marque como aprovado um teste que não foi executado.

**R12 — Escopo fechado.** Sem mapa ou rastreamento em tempo real, cobrança bancária real, repasses reais ou upload de imagens. O caminho de demonstração fica desligado por padrão.

**R13 — Backend e site intocados sem aviso.** Não edite migrações existentes nem o site para "fazer o app funcionar". Se o app exigir mudança no servidor, descreva a necessidade (regra, objeto, motivo), proponha uma **nova** migração versionada e aguarde a equipe aplicar.

## 5. Escopo e prioridades

- **Entra (P0):** fundação compartilhada · `app_cliente` · `app_vendedor` · `app_entregador` · jornada integrada com o site · testes e evidências · APKs · material de apoio à documentação v5.0 e à defesa.
- **Entra (P1):** `app_admin` como **base** (seção 8.4).
- **Fora do escopo** (paridade inicial documentada): mapa e rastreamento em tempo real, cobrança bancária real, repasses reais e upload de imagens. Câmera, GPS, notificações e armazenamento de arquivos só entram se o grupo declarar que fazem parte do MVP.
- **Plataforma:** Android (emulador e aparelho físico). iOS não é requisito.

**Como decidir o que é obrigatório:** o escopo do MVP é o definido pelo grupo desde a Atividade 1. Se algo listado neste prompt não estiver no MVP do grupo, é opcional; se algo estiver no MVP do grupo e não aparecer aqui, é obrigatório. Peça à equipe o documento de definição do MVP mais recente para conferir.

## 6. Arquitetura-alvo

```mermaid
flowchart TB
  UI["UI: páginas e widgets"] --> ST["Estado: controllers com AsyncState"]
  ST --> RP["Repositórios (interfaces)"]
  RP --> SB["Supabase: Auth, views e RPCs (nuvem, fonte de verdade)"]
  RP --> DB[("SQLite local: cache de leitura e checkout pendente")]
```

**Estrutura** (adapte ao que já existe; não renomeie sem necessidade):

```text
RAIZOTIMIZADO/mobile/
├── env/                      # exemplo.json (versionado) e local.json (fora do Git)
├── docs/atividade5/          # material de apoio ao documento v5.0 (seção 12.2)
├── raiz_mobile/              # pacote comum, dependência por path dos quatro apps
│   └── lib/
│       ├── raiz_mobile.dart  # exports públicos
│       └── src/
│           ├── core/         # config, cliente Supabase, AppFailure, validadores, formatadores (BRL, datas pt-BR)
│           ├── auth/         # sessão, resolução de papel (raiz_acesso, raiz_recursos), guards
│           ├── data/         # repositórios por domínio (catálogo, carrinho, pedidos, pagamentos, produtos, entregas, parceiros)
│           ├── domain/       # modelos tipados e enums (Pedido, EtapaPedido, MeioPagamento, StatusPagamento...)
│           ├── local/        # SQLite: cache do catálogo público e tentativa de checkout pendente
│           ├── state/        # AsyncState<T> e controller base
│           └── ui/           # tema RAIZ, scaffold, estados (carregando/vazio/erro), lista paginada, chip de status, linha do tempo do pedido, campos de formulário
├── app_cliente/
├── app_vendedor/
├── app_entregador/
└── app_admin/                # NOVO (base)
    # em cada app: lib/main.dart, app.dart, routes.dart e features/<tela>/ (page + controller)
```

**Camadas.** A UI nunca chama Supabase nem SQLite diretamente: UI → controller → repositório. Repositórios são interfaces, e os testes usam implementações falsas. Tudo que for compartilhado vai para `raiz_mobile`; cada app contém só o que é específico do perfil. Modelos tipados (nenhum `Map<String, dynamic>` chega à UI); enums com valor de reserva para estados desconhecidos, para não quebrar se o servidor devolver algo novo.

**Gerenciamento de estado.** Uma única abordagem nos quatro apps. Se o código atual já usa uma abordagem coerente (Provider, Riverpod, Bloc), mantenha. Se não, padronize em `provider` + `ChangeNotifier`, um controller por feature, expondo `AsyncState<T>` (carregando, dados, vazio ou erro). Após **toda** mutação, recarregue do servidor as listas afetadas; ofereça pull-to-refresh e recarregue ao retomar o app (`AppLifecycleState.resumed`). Sem tempo real (fora do escopo): a atualização é por recarga. Listas: 12 por página, filtro e ordenação no servidor, "carregar mais" ao rolar, paginação reiniciada ao mudar o filtro; itens de pedido só dos pedidos visíveis na página.

**Navegação.** Mantenha a atual se for consistente; senão, `go_router` com `redirect` por sessão e papel. Rotas públicas: login, cadastro, recuperação de senha e, no cliente, o catálogo. Se o visitante tentar uma ação que exige login, leve-o ao login e retome a ação depois (decisão a documentar; se o site mantém carrinho de visitante, replique o comportamento).

**Configuração e segredos (R10).** Arquivo `mobile/env/local.json` com `SUPABASE_URL`, `SUPABASE_ANON_KEY` (chave pública: anon ou publishable) e `DEMO_MODE`; cada app roda com `flutter run --dart-define-from-file=../env/local.json`. `AppConfig` lê os valores com `String.fromEnvironment` e `bool.fromEnvironment` e falha cedo, com mensagem clara, se faltarem. `DEMO_MODE` tem padrão `false`: o caminho de demonstração só existe atrás dessa flag, e telas reais nunca exibem dados fictícios.

**Persistência local (mecanismos da Atividade 4).** O Supabase é a nuvem e a fonte de verdade; o SQLite é local. A sessão é persistida pelo próprio `supabase_flutter`. Papel do SQLite:
- cache de leitura do catálogo público, com aviso "dados salvos em dd/mm hh:mm" quando estiver sem rede;
- tentativa de checkout pendente (UUID, meio, parcelas, horário), para sobreviver a queda de rede ou app fechado (R5);
- preferências simples, se necessárias.

**Nenhuma escrita de negócio offline** (R3). Se hoje carrinho, favoritos, endereços ou pedidos vivem só no SQLite, essas entidades **não participam do ecossistema**: migre-as para as views e RPCs e deixe o SQLite como cache ou rascunho; documente a mudança em relação à Atividade 4. Se o SQLite descrito na Atividade 4 não existir no código, implemente o papel acima e avise a equipe sobre a divergência.

**Tratamento de erros.** `AppFailure` (tipo, mensagem em português, causa técnica, `retryable`) mapeado a partir de `AuthException`, `PostgrestException` (inclusive as mensagens levantadas pelas RPCs), tempo esgotado e falta de rede. Reaproveite as mensagens que o site já usa (procure em `web/`). Nunca mostre stack trace nem JSON cru; registre o detalhe técnico no log.

**Interface.** Material 3; tema derivado da identidade visual do site (cores, tipografia, logo, tom de voz); componentes compartilhados. Toda tela de dados cobre os quatro estados: carregando, vazio, erro com "Tentar novamente" e conteúdo. Formulários com validação inline (obrigatórios, e-mail, senha, números, endereço — as mesmas regras do site), botão desabilitado e indicador de progresso enquanto envia (evita toque duplo). Textos em português do Brasil; áreas de toque de pelo menos 48 dp.

**Dependências e identidade dos apps.** Adicione só o necessário e anote a justificativa de cada dependência (ela vira a seção "Tecnologias" do documento). Base sugerida: `supabase_flutter`, `provider`, `go_router`, `sqflite`, `uuid`, `intl`, `flutter_lints`; para testes, `flutter_test` e `mocktail`. Cada app tem `applicationId` e nome próprios para coexistir no mesmo aparelho.

## 7. Contrato de integração com o backend

Use a chave pública no cliente; credenciais administrativas ficam fora dos apps. *Views* são leituras preparadas por perfil; *RPCs* são funções do PostgreSQL que executam as operações de negócio.

| Necessidade | Leitura (views) | Operações (RPCs) | Observações |
|---|---|---|---|
| Entrar e identificar o perfil | — | Supabase Auth, depois `raiz_acesso` e `raiz_recursos` | conta inativa, perfil incompatível, sessão expirada, recuperação de senha por link |
| Cliente: catálogo, carrinho, pedidos | `cliente_produtos`, `cliente_favoritos`, `cliente_carrinho`, `cliente_pedidos`, `cliente_itens_pedido` | `raiz_item_cliente`, `raiz_endereco` | listas de 12 com filtro e paginação no servidor; confirme quais ações `raiz_item_cliente` aceita (carrinho, favoritos) |
| Cliente: comprar e pagar | `raiz_pagamentos` (confirme se é view ou função) | `raiz_checkout_pagamento(p_requisicao, p_metodo, p_parcelas)` e `raiz_pagamento_acao`; o `MOBILE.md` também cita `raiz_checkout(p_requisicao)` | use a versão com pagamento se existir no ambiente escolhido; senão, registre a pendência. Confirme o valor de `p_parcelas` nos meios sem parcelamento |
| Cliente: encerrar a jornada | — | `raiz_confirmar_recebimento`, `raiz_avaliar_pedido`, `raiz_cancelar_pedido` (quando permitido) | R7 e R8 |
| Vendedor | `vendedor_lojas`, `vendedor_produtos`, `vendedor_pedidos`, `vendedor_itens_pedido` | `raiz_produto`, `raiz_preparo` | preparo exige pagamento aprovado |
| Entregador | `entregador_perfil`, `entregador_corridas`, `entregador_historico` | `raiz_disponibilidade`, `raiz_ofertas_pagina`, `raiz_etapa` (1 aceitar, 2 coletar, 3 entregar) | ofertas sem endereço do cliente |
| Parceiros e privacidade | conforme `CADASTRO_PARCEIROS.md` e `MOBILE.md` | solicitar cadastro, acompanhar e reenviar, aceite e solicitação de exclusão | |
| Administrador | conforme migrações e `CADASTRO_PARCEIROS.md` | aprovação e recusa de parceiros | só a base (8.4) |

**Passo obrigatório — `docs/atividade5/CONTRATO_SUPABASE_MOBILE.md`.** Antes de usar qualquer view ou RPC, abra a migração e registre: nome, parâmetros e tipos, colunas ou retorno, quem pode chamar (perfil e RLS), erros que levanta, onde o site a usa (arquivo em `web/`) e onde o app a usa. **Nunca invente nome, parâmetro ou coluna.** Se algo daqui divergir do SQL, vale o SQL.

**Ciclo do pedido** (confirme no SQL os valores exatos dos estados e em que etapa o estado visível muda):

| Estado visível ao cliente | Quem avança | Chamada | O servidor exige |
|---|---|---|---|
| Confirmado | cliente | `raiz_checkout_pagamento` | carrinho válido, estoque, endereço |
| Em preparação | vendedor | `raiz_preparo` | pagamento aprovado |
| Liberado para entrega (vira oferta) | confirme o gatilho no SQL | `raiz_ofertas_pagina` | pedido liberado para entrega |
| Em transporte → Entregue | entregador | `raiz_etapa` (1 aceitar, 2 coletar, 3 entregar) | coleta com checagem de vaso e folhagem |
| Recebimento confirmado | cliente | `raiz_confirmar_recebimento` e `raiz_avaliar_pedido` | pedido Entregue; nota de 1 a 5 |
| Cancelado | cliente, vendedor ou administrador | `raiz_cancelar_pedido` | etapa e perfil (R8) |

## 8. Especificação por app

O escopo de cada tela é o do site para o mesmo perfil. Para cada linha, confirme no SQL e em `web/` o que a view ou RPC realmente aceita e devolve.

### 8.1 `app_cliente` (RAIZ_Cliente) — P0

| # | Tela | O que faz | Chamadas | Regras |
|---|---|---|---|---|
| 1 | Abertura | restaura a sessão e resolve o papel | Auth, `raiz_acesso` | R2 |
| 2 | Entrar, cadastrar e recuperar senha | login, cadastro, nova senha por link, logout | Auth | campos e validações iguais às do site; aceite de privacidade conforme `MOBILE.md` |
| 3 | Vitrine | busca, filtros e paginação (12) no servidor | `cliente_produtos` | cache SQLite do catálogo público; visitante navega; adicionar, favoritar ou comprar exige login e retoma a ação depois |
| 4 | Produto | detalhes, loja, preço, disponibilidade, favoritar, adicionar ao carrinho | `cliente_produtos`, `raiz_item_cliente` | R3 |
| 5 | Favoritos | listar e remover | `cliente_favoritos`, `raiz_item_cliente` | |
| 6 | Carrinho | agrupado por loja; alterar quantidade, remover | `cliente_carrinho`, `raiz_item_cliente` | R4: mostrar "N pedidos × R$ 15,00"; totais são estimativa até o checkout |
| 7 | Endereços | criar, editar, excluir, escolher | `raiz_endereco` | obrigatório para finalizar |
| 8 | Checkout | revisar itens por loja, endereço e frete; escolher Pix, boleto, crédito (1 a 3x) ou débito; confirmar | `raiz_checkout_pagamento` | R3, R5, R6; o resultado mostra os IDs dos pedidos e a situação do pagamento; erros de estoque e endereço claros |
| 9 | Pagamento do pedido | situação e ações do simulador | `raiz_pagamentos`, `raiz_pagamento_acao` | exibir aprovado, pendente, vencido ou estornado exatamente como o servidor devolve; ações só as que o SQL permite ao perfil |
| 10 | Meus pedidos | lista (12 por página) com filtro por estado | `cliente_pedidos`, `cliente_itens_pedido` (só dos pedidos visíveis) | R2 |
| 11 | Detalhe do pedido | linha do tempo, pagamento, cancelar, confirmar recebimento, avaliar a loja (1 a 5) | `raiz_cancelar_pedido`, `raiz_confirmar_recebimento`, `raiz_avaliar_pedido` | R7 e R8 |
| 12 | Conta | dados, privacidade (aceite e exclusão), logout | conforme `MOBILE.md` | R9 |

**CRUD para a banca** — C: cadastro, endereço, item do carrinho, favorito, pedido, avaliação · R: catálogo, favoritos, carrinho, pedidos, pagamento · U: endereço, quantidade, dados da conta, confirmação de recebimento · D: item do carrinho, favorito, endereço, cancelamento de pedido, solicitação de exclusão.

### 8.2 `app_vendedor` (RAIZ_Vendedor) — P0

| # | Tela | O que faz | Chamadas | Regras |
|---|---|---|---|---|
| 1 | Abertura e autenticação | como no cliente | Auth, `raiz_acesso` | R2 |
| 2 | Solicitação de parceiro | formulário, protocolo, status (em análise, aprovado, recusado com motivo) e reenvio da recusada | conforme `CADASTRO_PARCEIROS.md` | sem aprovação não há acesso à loja; a aprovação cria o vínculo no servidor |
| 3 | Minha loja | dados da loja | `vendedor_lojas` | |
| 4 | Produtos | lista (12 por página, busca e filtro); criar, editar (nome, descrição, preço, estoque, disponibilidade), remover ou inativar | `vendedor_produtos`, `raiz_produto` | confirme no SQL as ações aceitas; imagens: só exibir o que o site já usa, sem upload |
| 5 | Pedidos da loja | lista e detalhe com itens, valores, estado do pedido, situação do pagamento e histórico financeiro | `vendedor_pedidos`, `vendedor_itens_pedido` (só dos visíveis) | sem registro financeiro → "Sem registro" |
| 6 | Iniciar preparo | muda o pedido para Em preparação | `raiz_preparo` | R6: o botão reflete o pagamento, mas a decisão é do servidor; mostrar o motivo da recusa |
| 7 | Cancelar pedido | até a atribuição ao entregador | `raiz_cancelar_pedido` | R8 |
| 8 | Vendas e pagamentos | andamento do pedido × situação do pagamento × histórico financeiro | conforme `PAINEL_FINANCEIRO.md` | leitura; não confundir os três conceitos |
| 9 | Conta | privacidade e logout | conforme `MOBILE.md` | R9 |

**CRUD para a banca** — C: produto, solicitação de parceiro · R: loja, produtos, pedidos, financeiro · U: produto (preço, estoque, disponibilidade), reenvio da solicitação, início do preparo · D: remoção ou inativação de produto, cancelamento de pedido, solicitação de exclusão.

### 8.3 `app_entregador` (RAIZ_Entregador) — P0

| # | Tela | O que faz | Chamadas | Regras |
|---|---|---|---|---|
| 1 | Abertura e autenticação | como no cliente | Auth, `raiz_acesso` | R2 |
| 2 | Solicitação de parceiro | como no vendedor | conforme `CADASTRO_PARCEIROS.md` | só aprovado opera |
| 3 | Início | perfil e disponibilidade (liga e desliga) | `entregador_perfil`, `raiz_disponibilidade` | |
| 4 | Ofertas | lista (12 por página); aceitar | `raiz_ofertas_pagina`, `raiz_etapa` (etapa 1) | R9: sem endereço do cliente; tratar "oferta já aceita ou indisponível" |
| 5 | Corrida em andamento | coletar com checagem de vaso e folhagem; entregar | `entregador_corridas`, `raiz_etapa` (etapas 2 e 3) | não avançar sem preencher a checagem exigida pela RPC; exibir dados de entrega só se a view da corrida os fornecer depois do aceite |
| 6 | Histórico | corridas concluídas | `entregador_historico` | |
| 7 | Conta | privacidade e logout | conforme `MOBILE.md` | R9 |

**CRUD para a banca** — C: solicitação de parceiro, aceite de corrida · R: perfil, ofertas, corridas, histórico · U: disponibilidade, coleta, entrega · D: solicitação de exclusão de dados.

### 8.4 `app_admin` (RAIZ_Admin) — P1, somente a base

O painel administrativo web continua sendo a ferramenta completa do administrador. O app começa pequeno, com a fundação certa para crescer:

1. Projeto `app_admin/` com a mesma fundação (config, autenticação, guard, erros, estado, tema) e `applicationId` próprio.
2. Login que só admite o papel de administrador (`raiz_acesso`); qualquer outro perfil recebe mensagem e nenhum dado.
3. Navegação com os módulos: Solicitações de parceiros, Usuários, Pedidos, Entregas, Moderação, Exclusões e Eventos. Módulo não implementado mostra um estado explícito de "Em desenvolvimento" — nunca dados fictícios.
4. Um módulo funcional, em leitura: **Solicitações de parceiros** (lista paginada com status e detalhe), usando o contrato existente. Se a conta de administrador não puder consultar esse contrato por causa da RLS, registre como pendência; não contorne.
5. Opcional, somente com os três apps P0 verdes (Gate 3): aprovar ou recusar com motivo.
6. `app_admin/README.md` com como rodar, contrato usado e próximos passos por módulo. Testes: CT-ADM-01 e CT-ADM-02.

## 9. Jornada principal e critério de conclusão

```mermaid
sequenceDiagram
  autonumber
  participant C as app_cliente
  participant S as Supabase (RLS + RPCs)
  participant V as Vendedor (site ou app_vendedor)
  participant E as app_entregador
  C->>S: raiz_checkout_pagamento(p_requisicao, p_metodo, p_parcelas)
  S-->>C: um pedido por loja, estado Confirmado, pagamento
  V->>S: raiz_preparo (exige pagamento aprovado)
  S-->>V: Em preparação
  E->>S: raiz_ofertas_pagina, depois raiz_etapa 1, 2 e 3
  S-->>C: Em transporte e Entregue (após recarga)
  C->>S: raiz_confirmar_recebimento e raiz_avaliar_pedido (nota 1 a 5)
```

**Roteiro de integração (execute e registre).** Em cada passo anote: ID do pedido, horário, o que a interface mostrou e o que o servidor ou o site mostrou.

1. **Preparar.** Contas de teste (cliente A, cliente B, vendedor com loja aprovada e produto com estoque, entregador aprovado e disponível) no ambiente integrado. Anote o estoque inicial.
2. **Cliente A (app).** Login → produto → carrinho (itens de duas lojas, se houver) → endereço → checkout (por exemplo, Pix). Registre os IDs dos pedidos e os valores devolvidos (itens, frete, total).
3. **Vendedor (site e/ou app).** Localize o pedido pelo mesmo ID; confira itens, valores e estado financeiro. Tente iniciar o preparo com pagamento pendente (deve ser recusado). Aprove o pagamento no simulador (`raiz_pagamento_acao`, conforme quem puder chamá-la no SQL), inicie o preparo e recarregue o app do cliente: deve mostrar Em preparação.
4. **Entregador (app).** Fique disponível → a oferta aparece sem o endereço do cliente → aceite → colete com a checagem de vaso e folhagem → entregue. Recarregue o app do cliente: Em transporte e, depois, Entregue.
5. **Cliente A (app).** Confirme o recebimento e avalie a loja (1 a 5). Confira `recebimento_confirmado_em` e a avaliação no servidor ou no site.

**Contra-provas** (distinguem demonstração de integração; todas obrigatórias):
- (a) perda de conexão logo após confirmar a compra, depois repetir → **um** pedido só (R5);
- (b) preparo com pagamento pendente → recusado com mensagem (R6);
- (c) cliente B consulta o pedido do cliente A → nada retorna (R2 e RLS);
- (d) cancelamento devolve o estoque **uma** vez (R8);
- (e) pedido criado no site aparece nos apps, e o inverso.

**Critério de conclusão:** o mesmo pedido aparece nos canais e perfis autorizados, com valores e estados coerentes após recarga; uma repetição por falha de rede não duplica a compra; e uma segunda conta de cliente não acessa o pedido alheio.

Se você não tiver acesso ao Supabase ou ao emulador, entregue o roteiro pronto e marque os passos como "aguardando execução pela equipe".

## 10. Plano de execução por fases

Trabalhe em ordem e **pare em cada gate** com um relatório (Anexo B). A fundação vem antes das telas, e a prova de integração antes da ampliação.

### Fase 0 — Reconhecimento e baseline (não altere comportamento)
1. Leia as fontes na ordem da seção 3.
2. Para cada app e para `raiz_mobile`, rode e registre o resultado (OK, ou erro e causa): `flutter --version`, `flutter pub get`, `flutter analyze`, `flutter test`, `flutter build apk --debug`.
3. Monte `docs/atividade5/INVENTARIO_TELAS.md`, uma linha por tela existente: *ação do usuário → chamada disparada (view, RPC, SQLite ou nenhuma) → onde conferir o resultado → classificação (**ilustrativo**, **leitura autenticada** ou **persistido**)*.
4. Compare o que a Atividade 4 documentou (SQLite e Supabase) com o que o código realmente faz e liste as divergências.
5. Compare `DSW_RAIZ_RENDER/supabase/migrations/` com `RAIZOTIMIZADO/web/database/migrations/`; informe as diferenças, em especial se a migração de pagamentos está nas duas.
6. Inicie `CONTRATO_SUPABASE_MOBILE.md` com os objetos da jornada principal (seção 7).
7. Relate: o que já serve, o que será refeito, riscos e as pendências da seção 15.

**Gate 0:** relatório entregue; pendências críticas respondidas (ambiente integrado, contas de teste, migração de pagamentos aplicada).

### Fase 1 — Fundação compartilhada
1. Configuração por ambiente e `AppConfig` (R10); remova URL e chave do código; `mobile/env/exemplo.json` versionado e `mobile/env/local.json` no `.gitignore`.
2. Reorganize `raiz_mobile` conforme a seção 6: cliente Supabase, sessão, papel, guards, `AppFailure`, `AsyncState`, validadores, formatadores, widgets base e tema.
3. SQLite: confirme ou implemente o cache do catálogo público e a tentativa de checkout pendente.
4. Autenticação completa nos apps P0 e no `app_admin`: login, cadastro (onde aplicável), logout, recuperação de senha por link (tratando o evento de recuperação do Auth e o deep link no `AndroidManifest.xml`), perfil incompatível, conta inativa e sessão expirada.
5. `app_admin`: projeto novo com login e guard.
6. Testes automatizados da fundação; execute CT-AUT-01 a 09.

**Gate 1:** `flutter analyze` limpo; os quatro apps compilam; CT-AUT verificados no ambiente integrado; nenhum segredo no código.

### Fase 2 — Fatia vertical da jornada (prova de integração)
Implemente apenas o necessário para executar o roteiro da seção 9 **pelos apps**: catálogo → carrinho → endereço → checkout (cliente); pedidos da loja → preparo (vendedor); ofertas → aceite → coleta → entrega (entregador); recebimento → avaliação (cliente). O site é o ponto de conferência. Execute o roteiro inteiro com as cinco contra-provas e registre as evidências.

**Gate 2:** critério de conclusão da seção 9 atendido.

### Fase 3 — Completar os apps
Telas e operações restantes das seções 8.1 a 8.3 (favoritos, endereços, CRUD de produtos, solicitação de parceiro, histórico, vendas e pagamentos, privacidade e exclusão), paginação e filtros, estados vazio e erro, acabamento visual consistente. `app_admin` com o módulo de solicitações em leitura.

**Gate 3:** todas as telas P0 funcionam contra o servidor; CRUD demonstrável em cada app; base do `app_admin` pronta.

### Fase 4 — Testes e correção
Complete os testes automatizados; execute todos os CT da seção 11; registre resultados e evidências; corrija os defeitos e reteste; congele o escopo.

**Gate 4:** `flutter test` verde; CT executados com resultado e evidência; defeitos críticos corrigidos.

### Fase 5 — Entrega
APKs, instruções, material de apoio ao documento, roteiro de defesa e checklist final (Anexo C).

**Gate 5:** checklist final completo.

## 11. Testes

**Níveis**
- **Estático:** `dart format .` e `flutter analyze` sem erros nem avisos nos quatro apps e no `raiz_mobile`.
- **Unidade e widget (`flutter test`):** validadores; formatadores (BRL e datas); mapeamento de erros para mensagens; ciclo da tentativa de checkout (gerar, persistir, reutilizar, limpar); composição por loja e frete (R4); controllers com repositórios falsos (carregando → dados, vazio ou erro; recarga após mutação); formulários de login, cadastro, endereço e produto; carrinho com duas lojas; linha do tempo do pedido; habilitação de botões por estado. Os testes automatizados **não** dependem do Supabase real.
- **Funcionais com backend real (casos CT abaixo):** executados no ambiente integrado, cada um com resultado e evidência.
- **Entre canais:** o roteiro da seção 9.

**Evidências:** `docs/atividade5/evidencias/<ID>_<aaaa-mm-dd>.(png|mp4|txt)`. **Defeitos:** tabela em `TESTES.md` com ID, caso, descrição, causa, correção (commit) e reteste. A atividade exige **corrigir** o que os testes revelarem.

**Casos obrigatórios** (use o modelo do Anexo A; acrescente outros se achar necessário):

*Autenticação (todos os apps)*

| ID | Caso | Resultado esperado |
|---|---|---|
| CT-AUT-01 | Cadastro com dados válidos | conta criada, seguindo o mesmo fluxo do site |
| CT-AUT-02 | Campos inválidos (vazio, e-mail malformado, senha curta) | erro inline; nenhuma chamada ao servidor |
| CT-AUT-03 | Login válido | entra na área do perfil correto |
| CT-AUT-04 | Senha errada | mensagem clara; permanece na tela |
| CT-AUT-05 | Conta de outro perfil no app errado (R2) | bloqueio com mensagem e nenhum dado exibido |
| CT-AUT-06 | Conta inativa | bloqueio com mensagem |
| CT-AUT-07 | Sessão expirada ou invalidada | volta ao login sem travar; a ação não é executada |
| CT-AUT-08 | Logout | sessão e estados limpos; "voltar" não reabre telas autenticadas |
| CT-AUT-09 | Recuperação de senha por link | o link abre a tela de nova senha no app; o login com a nova senha funciona |

*Cliente*

| ID | Caso | Resultado esperado |
|---|---|---|
| CT-CLI-01 | Catálogo: busca, filtro e paginação (12) | resultados vêm do servidor, página a página |
| CT-CLI-02 | Sem rede | catálogo em cache com aviso de data; ações de escrita bloqueadas com mensagem (R3) |
| CT-CLI-03 | Favoritar e desfavoritar | persiste e reaparece após recarga |
| CT-CLI-04 | Carrinho: adicionar, alterar quantidade, remover | estado do servidor refletido na tela |
| CT-CLI-05 | Carrinho com duas lojas | mostra 2 pedidos e 2 × R$ 15,00 (R4) |
| CT-CLI-06 | Endereço: criar, editar, excluir | persiste; o checkout exige endereço |
| CT-CLI-07 | Checkout com cada meio: Pix, boleto, crédito 1 a 3x, débito | valores e situação do pagamento vindos do servidor (R6) |
| CT-CLI-08 | Falha de rede após confirmar, depois repetir | um único pedido, mesmo UUID (R5) |
| CT-CLI-09 | Estoque insuficiente | mensagem clara; nada criado |
| CT-CLI-10 | Cancelar antes e depois do preparo | antes: cancela e devolve o estoque uma vez; depois: recusado (R8) |
| CT-CLI-11 | Confirmar recebimento e avaliar | só após Entregue; nota de 1 a 5; `recebimento_confirmado_em` preenchido (R7) |
| CT-CLI-12 | Cliente B consulta o pedido do cliente A | nada retorna (RLS) |

*Vendedor*

| ID | Caso | Resultado esperado |
|---|---|---|
| CT-VEN-01 | Solicitação de parceiro | protocolo exibido; recusada mostra o motivo e permite reenvio |
| CT-VEN-02 | Conta sem aprovação | sem acesso à área da loja |
| CT-VEN-03 | Produto: criar, editar preço, estoque e disponibilidade, remover ou inativar | persiste e aparece no site |
| CT-VEN-04 | Pedido da loja | itens, valores e estado financeiro; sem registro → "Sem registro" |
| CT-VEN-05 | Iniciar preparo | pagamento pendente: recusado com motivo; aprovado: Em preparação (R6) |
| CT-VEN-06 | Cancelar pedido | até a atribuição ao entregador; depois: recusado (R8) |
| CT-VEN-07 | Dados de outra loja | produtos e pedidos alheios não aparecem (RLS) |

*Entregador*

| ID | Caso | Resultado esperado |
|---|---|---|
| CT-ENT-01 | Solicitação de parceiro e aprovação | só aprovado opera |
| CT-ENT-02 | Disponibilidade liga e desliga | reflete nas ofertas |
| CT-ENT-03 | Ofertas | não exibem o endereço do cliente (R9) |
| CT-ENT-04 | Aceitar oferta | aceite registrado; oferta já aceita por outro: mensagem tratada |
| CT-ENT-05 | Coleta | exige a checagem de vaso e folhagem; avança para Em transporte |
| CT-ENT-06 | Entrega | conclui, entra no histórico; o cliente vê Entregue |
| CT-ENT-07 | Etapa fora de ordem | recusada pelo servidor com mensagem clara |

*Integração e administrador*

| ID | Caso | Resultado esperado |
|---|---|---|
| CT-INT-01 | Jornada completa (seção 9) | mesmo pedido em todos os canais e perfis |
| CT-INT-02 | Pedido criado no site aparece nos apps, e o inverso | dados coerentes |
| CT-INT-03 | Recarga em todos os canais | valores e estados coerentes |
| CT-ADM-01 | Login de administrador | administrador entra; outros perfis são bloqueados |
| CT-ADM-02 | Solicitações de parceiros | a lista exibe dados do servidor |

## 12. Entregáveis

### 12.1 Código e execução
- Código-fonte em repositório Git (local definido na seção 15), com `README.md` na raiz de `mobile/` explicando estrutura, configuração e execução.
- `env/exemplo.json` com `SUPABASE_URL`, `SUPABASE_ANON_KEY` e `DEMO_MODE`; execução: `flutter run --dart-define-from-file=../env/local.json` dentro de cada app.
- APKs de release dos apps P0 e do `app_admin` (`RAIZ_Cliente.apk`, `RAIZ_Vendedor.apk`, `RAIZ_Entregador.apk`, `RAIZ_Admin.apk`) com `DEMO_MODE=false`. Confirme `android.permission.INTERNET` em `android/app/src/main/AndroidManifest.xml` (necessária no release) e o intent-filter do link de recuperação de senha. Não versione binários: use a aba Releases do GitHub ou a pasta de entrega do grupo.
- Demonstração em emulador ou aparelho físico, com os quatro apps instalados lado a lado.

### 12.2 Material de apoio ao documento v5.0
Pasta `RAIZOTIMIZADO/mobile/docs/atividade5/`. O PDF consolidado é montado pela equipe a partir destes arquivos (Markdown com diagramas Mermaid):

| Item exigido no documento | Arquivo |
|---|---|
| Produto, personas, proposta de valor, escopo final do MVP; requisitos funcionais e não funcionais | documentos das atividades anteriores (peça à equipe); atualize só o que mudou e ligue cada requisito a `RASTREABILIDADE.md` |
| Diagrama de telas e fluxo de navegação final | `FLUXO_TELAS.md` (um diagrama por app) |
| Modelo de dados atualizado | `MODELO_DE_DADOS.md` (a partir das migrações; entidades usadas pelos apps) |
| Arquitetura final: interface, estado, persistência local e serviços externos | `ARQUITETURA.md` |
| Autenticação e fluxo principal | `AUTENTICACAO_E_FLUXO_PRINCIPAL.md` (Supabase Auth como solução equivalente a API REST ou Firebase Authentication, com a justificativa) |
| Tecnologias, bibliotecas e serviços | `TECNOLOGIAS.md` (a partir de `pubspec.lock`, com a justificativa de cada uma) |
| Casos de teste com resultados e evidências | `TESTES.md` e `evidencias/` |
| Funcionalidades implementadas, limitações e evoluções | `FUNCIONALIDADES_LIMITACOES_EVOLUCOES.md` (honesto: use as três classes da R11) |
| Instalação, configuração e execução | `INSTALACAO.md` |
| Apoio geral | `CONTRATO_SUPABASE_MOBILE.md`, `INVENTARIO_TELAS.md`, `RASTREABILIDADE.md` (requisito → tela → chamada → teste → evidência → status) |

### 12.3 Demonstração e defesa — `ROTEIRO_DEFESA.md`
- **Sequência:** problema e solução (1 min) · fluxo principal ao vivo, cliente → vendedor → entregador → cliente (5 min) · autenticação e CRUD (2 min) · arquitetura e tecnologias (2 min) · testes e limitações (1 min) · perguntas.
- **Preparação antes de subir:** loja com produto em estoque, entregador aprovado e disponível, cada app já instalado e com a conta correta, rede estável. Deixe um campo para a equipe preencher quem apresenta cada parte.
- **Plano B:** vídeo gravado do fluxo completo e prints das evidências.
- **Perguntas técnicas prováveis**, respondidas com base no que foi **realmente** implementado: por que Supabase (Auth + Postgres + RLS) e não API REST própria ou Firebase; por que RPCs e não escrita direta nas tabelas; como a RLS impede que um cliente veja pedido alheio; como se evita compra duplicada; qual o papel do SQLite e o que é cache; como a interface se atualiza após uma operação; como erros e falta de rede são tratados; como o app descobre o perfil; como apps e site se comunicam; por que o frete é por pedido; o que ficou fora do MVP e por quê; quais defeitos os testes acharam.

## 13. Como cada critério de avaliação é atendido

| Critério | Peso | Como demonstrar | Onde está a evidência |
|---|---|---|---|
| Jornada principal do MVP | 3,0 | roteiro da seção 9 ao vivo, com o mesmo pedido nos canais | CT-INT-01 a 03, vídeo do fluxo |
| Autenticação, persistência e integração | 2,0 | login, cadastro e logout reais; CRUD por views e RPCs; SQLite local; apps e site no mesmo backend | CT-AUT, CT-INT, `CONTRATO_SUPABASE_MOBILE.md`, `ARQUITETURA.md` |
| Código, estado e erros | 1,5 | camadas, estado único, validação, carregamento e mensagens | `flutter analyze`, testes de unidade e widget, `ARQUITETURA.md` |
| Testes e validação dos requisitos | 1,0 | casos executados, defeitos corrigidos e retestados | `TESTES.md`, `RASTREABILIDADE.md`, `evidencias/` |
| Documentação final | 1,0 | material completo para o PDF v5.0 | `docs/atividade5/` |
| Apresentação e defesa | 1,5 | demonstração real e respostas técnicas | `ROTEIRO_DEFESA.md` |

## 14. Como trabalhar e reportar

**Idioma.** Responda e escreva documentos em português do Brasil; a interface dos apps também.

**Autonomia e paradas.** Trabalhe sozinho dentro de cada fase e pare nos gates. Peça confirmação **antes** de: alterar migrações ou o site, aplicar SQL no ambiente remoto, remover código existente, adicionar dependência relevante, mudar o escopo ou o contrato (R13).

**Definição de pronto de uma funcionalidade.** (1) usa view ou RPC real, nunca dado fictício; (2) cobre carregando, vazio e erro; (3) valida formulários; (4) atualiza a interface após a operação; (5) tem teste automatizado quando houver lógica e caso CT quando houver fluxo; (6) foi conferida no servidor ou no site com a conta do perfil correto; (7) consta em `RASTREABILIDADE.md` com status.

**Verificação.** Rode `flutter pub get`, `dart format .`, `flutter analyze`, `flutter test` e `flutter run --dart-define-from-file=../env/local.json`. Se você não conseguir executar Flutter, o emulador ou o Supabase no seu ambiente, diga isso logo: entregue o código e o roteiro de verificação e marque tudo como **implementado e não verificado**; casos que dependem da equipe ficam como "aguardando execução", nunca como aprovados.

**Git.** Commits pequenos, com mensagem objetiva em português (por exemplo, `cliente: checkout com UUID reutilizável`). Use uma branch por fase se a equipe trabalhar em paralelo. Nunca versione segredos, `env/local.json`, keystores nem APKs.

**Relatório ao fim de cada fase:** modelo no Anexo B.

**Primeira resposta.** Não escreva código ainda. Entregue o relatório da Fase 0 ou, se não puder executar nada, o plano de leitura, o que vai verificar e as perguntas da seção 15. **Comece agora pela Fase 0.**

## 15. Pendências que dependem da equipe (pergunte; não presuma)

1. **Onde versionar o Flutter.** O GitHub `AlanBTop/DSW_RAIZ` é o repositório da web; a atividade exige repositório Git com a implementação. Definir repositório ou pasta e quem faz o push.
2. **Ambiente integrado de teste.** Projeto Supabase usado por site e apps; contas de teste (cliente A, cliente B, vendedor com loja aprovada e produto com estoque, entregador aprovado, administrador); permissão para criar dados de teste identificáveis.
3. **Migração de pagamentos** (`20261123_01_pagamentos_academicos.sql`): está aplicada no Supabase remoto? Quem aplica, se não estiver?
4. **Recuperação de senha.** O redirecionamento do app precisa estar permitido na configuração de URLs do Auth no painel do Supabase; informar também se o e-mail de confirmação é exigido.
5. **Documento do MVP mais recente** (definição do produto, personas, requisitos, diagrama de telas), para alinhar o que é obrigatório e alimentar o documento v5.0.
6. **Dispositivo da demonstração.** Emulador ou aparelho físico; versão do Flutter da equipe; assinatura de release dos APKs.
7. **Recursos extras.** Câmera, GPS ou notificações estão no MVP? (padrão: não).
8. **Divergências** que você encontrar entre a Atividade 4 (SQLite e Supabase documentados) e o código.

---

## Anexo A — Modelo de caso de teste

| Campo | Conteúdo |
|---|---|
| ID | CT-CLI-08 |
| Perfil e app | cliente / `app_cliente` |
| Regra ou requisito | R5; fluxo principal |
| Pré-condições | conta de teste, carrinho com itens, rede disponível |
| Passos | 1… 2… 3… |
| Resultado esperado | … |
| Resultado obtido | … |
| Status | Passou · Falhou · Bloqueado · Aguardando execução |
| Evidência | `docs/atividade5/evidencias/CT-CLI-08_2026-11-27.png` |
| Conferência no servidor | view ou consulta e conta usada |
| Defeito relacionado | D-007 (se houver) |

## Anexo B — Modelo de relatório de fase

**Relatório — Fase N**
1. **Feito:** lista curta.
2. **Arquivos principais:** caminhos.
3. **Como verificar:** comandos e passos.
4. **Testes:** automatizados (passou ou falhou) e CT executados (ID e status).
5. **Classificação (R11):** verificado · implementado e não verificado · não implementado.
6. **Pendências e riscos.**
7. **Decisões que precisam da equipe.**

## Anexo C — Checklist final

- [ ] Os apps P0 compilam e rodam em emulador ou aparelho com `DEMO_MODE=false`.
- [ ] Login, cadastro, logout e recuperação de senha funcionam nos apps (Supabase Auth).
- [ ] Roteiro de integração (seção 9) executado, com evidências e as cinco contra-provas.
- [ ] CRUD demonstrável em cada app (seção 8).
- [ ] Nenhum segredo ou URL fixa no código; `env/exemplo.json` versionado.
- [ ] `flutter analyze` limpo e `flutter test` verde.
- [ ] CT executados; defeitos registrados, corrigidos e retestados.
- [ ] APKs gerados, com `INTERNET` no manifesto.
- [ ] `app_admin` base: login com guard e lista de solicitações (ou pendência registrada).
- [ ] `docs/atividade5/` completo; `RASTREABILIDADE.md` com status honesto (R11).
- [ ] `ROTEIRO_DEFESA.md` ensaiado, com plano B.
- [ ] Repositório Git com histórico limpo e `README.md`.
