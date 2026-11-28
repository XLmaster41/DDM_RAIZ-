# Implementação mobile RAIZ — Atividade 5

## Escopo e arquitetura

A referência funcional é o checkout DSW_RAIZ indicado pela equipe. Os apps Flutter usam o pacote local raiz_ui para o tema Material 3 e raiz_online para sessão, verificação de perfil e operações Supabase. A API usa Supabase Auth, consultas PostgREST sob RLS e RPCs existentes. A versão web e as migrações permanecem intactas.

O modo de demonstração está desativado por padrão. A configuração vem de env/local.json, mantido fora do Git. O cliente guarda UUID e parâmetros da tentativa por conta em SharedPreferencesAsync para reutilização após reinício. A persistência em SQLite prevista pela atividade e o ensaio de duplicidade ainda precisam ser concluídos.

## Rastreabilidade

| ID | Requisito da Atividade 5 | Implementação | Evidência no código | Teste realizado | Status |
|---|---|---|---|---|---|
| R1–R2 | Backend compartilhado, autenticação e perfil | Supabase Auth e raiz_acesso nos quatro apps | apps_mobile/raiz_online/lib/raiz_online.dart | Entregador entrou no Android e visualizou registros, conforme relato do usuário. Demais perfis aguardam teste | Parcialmente atendido |
| R3–R6 | Carrinho, endereço, frete por loja e pagamento acadêmico | Consultas reais, estimativa, UUID persistido, checkout e ações financeiras. Fallback com confirmação explícita se o simulador estiver ausente | apps_mobile/raiz_online/lib/raiz_online.dart | Análise estática. Checkout real e retry aguardam teste | Parcialmente atendido |
| R7–R8 | Entrega, recebimento, avaliação e cancelamento | RPCs de etapas, confirmação, nota e cancelamento | apps_mobile/raiz_online/lib/raiz_online.dart | Usuário confirmou pedido web visível no app Entregador e atualização do app visível na web. Mudanças novas aguardam teste | Parcialmente atendido |
| CT-VEN-03/05/06 | Operações de produto, preparo e cancelamento | Formulários, ativação e inativação via raiz_produto, preparo e cancelamento via RPC | apps_mobile/raiz_online/lib/raiz_online.dart | Análise estática. Teste funcional pendente | Não verificado |
| CT-ADM-01/02 | Acesso admin e leitura de candidaturas | Guard de perfil, consulta de solicitações e projeto Android com ID próprio | apps_mobile/raiz_online/lib/raiz_online.dart e apps_mobile/app_admin/android | Análise estática do módulo compartilhado. APK admin não gerado nesta sessão | Não verificado |
| CT-AUT-01/09 | Cadastro e recuperação de senha | Pendente | — | — | Não atendido |
| CT-VEN-01/CT-ENT-01 | Candidatura de parceiros | Pendente nos apps | — | — | Não atendido |

## Arquivos e validação

- Integração e componentes compartilhados em apps_mobile/raiz_online e apps_mobile/raiz_ui.
- Projeto Android novo em apps_mobile/app_admin/android, baseado na configuração já usada pelo Entregador, com aplicação com.raiz.app_admin. A assinatura release ainda usa a configuração de debug.
- Adicionada dependência direta shared_preferences ao módulo de integração para persistir a tentativa de checkout.
- dart format executado no módulo de integração. dart analyze retornou No issues found para o módulo.
- flutter build apk --debug foi tentado nos quatro apps. O SDK externo ao workspace recusou uma escrita no cache, antes da compilação. Nenhum APK desta revisão foi confirmado.
- O registro do teste em aparelho está em apps_mobile/docs/atividade5/TESTES.md. O teste foi feito antes desta revisão.

## Execução

Dentro de app_cliente, app_vendedor, app_entregador ou app_admin, execute flutter pub get e flutter run --dart-define-from-file=../env/local.json. Selecione o dispositivo Android com depuração USB autorizada. Para gerar um APK de teste, execute flutter build apk --debug --dart-define-from-file=../env/local.json.

A paridade integral, os testes CT, a assinatura dos APKs e a demonstração completa permanecem pendentes.
