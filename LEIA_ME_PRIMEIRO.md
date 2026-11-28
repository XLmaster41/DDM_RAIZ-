# RAIZ Marketplace — v6.0: persistência e Supabase

## Qual arquivo abrir primeiro?

**Windows:** abra esta pasta (Sistema_Raiz_Mobile) e dê dois cliques em `INICIAR_TUDO.bat`.

- Portal: http://127.0.0.1:3000/index.html
- **CRUD persistente e sincronização:** http://127.0.0.1:3000/dados/index.html
- Documentação interativa FastAPI: http://127.0.0.1:8000/docs
- Manual completo: `RAIZ_Planta_Market_v2_Completo/documentacao/RAIZ_Documento_Consolidado_v6.0.pdf`

**Pré-requisitos Windows:** Python 3 no PATH e conexão para baixar pacotes FastAPI na primeira execução. Se o Windows mostrar `python não é reconhecido`, instale Python 3 do site oficial e marque "Add python.exe to PATH". Se as portas 3000/8000 estiverem ocupadas, encerre instâncias antigas.

O script principal abre duas janelas: uma serve os arquivos do frontend e outra executa o backend FastAPI no SQLite local. Fechar as janelas encerra os servidores. O navegador não precisa estar conectado ao backend para utilizar o novo painel `dados/` em modo local.

## PASSO OBRIGATÓRIO para integrar à nuvem

1. Acesse seu projeto Supabase pelo Dashboard com uma conta que tenha permissão de administrar o banco.
2. Abra **SQL Editor**, crie uma consulta e copie o conteúdo de `RAIZ_Planta_Market_v2_Completo/database/05_PERSISTENCIA_SEGURA_SUPABASE.sql`.
3. Execute o SQL e confira se foram criadas as tabelas `public.raiz_produtos` e `public.raiz_perfis`.
4. Entre na aplicação `http://127.0.0.1:3000/dados/index.html`, crie uma conta com e-mail e senha; confirme o e-mail se solicitado.
5. Entre com a conta, cadastre produtos e selecione **Sincronizar agora**. O SQL usa RLS, ou seja, uma conta não pode editar registros de outra conta.

A Project URL e a chave pública já foram configuradas em `config/persistencia-config.js`. **Elas não dão acesso ao painel administrativo**, e o simples preenchimento não comprova que as tabelas existam. **O acesso ao Supabase real não pôde ser testado neste ambiente sem a conta administrativa e conexão externa**. Nunca coloque `service_role` ou senha do banco dentro do frontend/mobile.

**Não execute automaticamente `00_SETUP_COMPLETO_ECOSSISTEMA.sql` ou os SQL antigos:** eles contêm configurações de demonstração que podem conceder permissões excessivas. Para este adendo, use **apenas** `05_PERSISTENCIA_SEGURA_SUPABASE.sql`.

## Como testar offline

1. Abra a página `dados/` ao menos uma vez conectado. Aguarde o carregamento da página.
2. Desconecte a internet (você pode usar o menu Network → Offline no DevTools do navegador).
3. Cadastre, pesquise, edite e exclua produtos. Eles são guardados em **IndexedDB**, com aviso de pendências.
4. Reative a internet, faça login e clique em **Sincronizar agora**. Veja os registros no Table Editor do Supabase.
5. Repita no aplicativo Android Cliente ou Vendedor, acessando o ícone de banco de dados (tela adicionada). Neste caso os registros ficam em **SQLite** do dispositivo.

**Aviso:** as telas de vitrine preexistentes mantêm dados e fluxos de demonstração próprios. O novo módulo `dados/` é o fluxo persistente incremental: não afirma que checkout, pagamentos, entregas e vitrines legadas estejam integralmente migrados para as novas tabelas. A API FastAPI usa **SQLite separado**, sem replicação automática para o Supabase.

## Como compilar o aplicativo Flutter

No VS Code, abra `RAIZ_Planta_Market_v2_Completo/apps_mobile/app_cliente` ou `app_vendedor`. Com Flutter/Android SDK configurados, execute:

```
flutter pub get
flutter run
```

Os apps Entregador e Administrador originais também foram preservados, mas as novas telas com SQLite foram integradas aos apps **Cliente** e **Vendedor**. O módulo usa `sqflite` para Android/iOS; não é compatível com Flutter Web sem um adaptador local. Os binários gerados, SDKs, caches de build, ambientes virtuais e instaladores pesados foram removidos do ZIP para facilitar a instalação em outra máquina. Eles podem ser recriados pelo Flutter/Python quando necessários.

## Testes executados

- `sistema_raiz/backend_python/test_backend.py`: **12/12 aprovados** sobre SQLite isolado.
- `tests/test_integra_api_local.py`: **3/3 aprovados**, incluindo hash de senha, token imprevisível, bloqueio de escalonamento de privilégios e CRUD autenticado.
- `node --check`: verificação sintática dos scripts JS.
- Documentação v6 gerada e revisada em DOCX/PDF.
- **Não verificado nesta máquina:** compilação Flutter (SDK indisponível), execução do SQL no projeto Supabase e operações remotas reais. A fila e serviços de sincronização foram implementados, mas exigem testes de aceitação após você aplicar o SQL.

## Estrutura de saída

```
Sistema_Raiz_Mobile/
├── INICIAR_TUDO.bat
├── LEIA_ME_PRIMEIRO.md
├── RAIZ_Planta_Market_v2_Completo/
│   ├── dados/ (Web: CRUD offline-first e Supabase)
│   ├── apps_mobile/app_cliente/lib/persistencia/ (Flutter: SQLite)
│   ├── apps_mobile/app_vendedor/lib/persistencia/ (Flutter: SQLite)
│   ├── database/05_PERSISTENCIA_SEGURA_SUPABASE.sql
│   └── documentacao/RAIZ_Documento_Consolidado_v6.0.{pdf,docx}
├── sistema_raiz/backend_python/ (FastAPI e SQLite)
└── tests/ (testes de integração local)
```
