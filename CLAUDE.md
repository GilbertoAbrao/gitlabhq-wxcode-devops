# wxcode-devops

Fork white-labeled do GitLab CE (Community Edition) para o projeto wxcode-devops, módulo DevOps integrado à plataforma WXCode (wx-killer).

## Upstream

https://github.com/gitlabhq/gitlabhq

## PRD

Obsidian → WXCode/wxcode-devops/PRD - wxcode-devops.md

## Regras

- **NUNCA** modificar código fora de `wxcode-devops/` e `CLAUDE.md`
- **NUNCA** commitar no branch `master` — ele é espelho do upstream
- **Prefixo `[wxcode]`** em todos os commits
- Todas as customizações ficam em `wxcode-devops/`
- Não tentar buildar o GitLab from source
- Não alterar lógica de negócio do GitLab (autenticação, permissões, CI engine)
- Não remover funcionalidades do GitLab — apenas rebrandar e adicionar

## Branches

| Branch | Propósito |
|--------|-----------|
| `master` | Espelho do upstream — NUNCA commitar |
| `wxcode-devops/develop` | Branch principal de desenvolvimento |
| `wxcode-devops/rebrand` | Patches de rebrand (assets, templates, textos) |
| `wxcode-devops/ci-templates` | Templates de pipeline para deploy multi-cloud |
| `wxcode-devops/integration` | OAuth2, webhooks, API helpers |
| `release/wxcode-devops-vX.Y.Z` | Releases baseadas em tags do GitLab CE |

## Fases do Projeto

1. **MVP** — Deploy GitLab CE, rebrand básico, OAuth2/SSO, criação automática de repos, pipeline básico CI
2. **Container & Registry** — Container Registry, build de imagens Docker, push automático
3. **Deploy Multi-Cloud** — Templates de pipeline para AWS, Azure, GCP, DigitalOcean, Docker genérico
4. **White-Label Completo** — Rebrand profundo, script automatizado, testes visuais, docs customizadas
5. **Multi-Tenant** — Isolamento por tenant, domínios customizados, billing por tenant

## Autenticação

- WXCode é o Identity Provider (OIDC) — GitLab consome tokens via OmniAuth
- Backend usa service account (PAT) para operações via API
- JIT Provisioning cria contas no GitLab automaticamente no primeiro acesso

## Estrutura wxcode-devops/

```
wxcode-devops/
├── README.md
├── rebrand/          # Assets e patches de rebrand
├── ci-templates/     # Templates de pipeline multi-cloud
├── integration/      # OAuth2, webhooks, API helpers
├── scripts/          # Automação (install, upgrade, sync, verify)
├── tests/            # Testes visuais e auditoria de rebrand
└── docker/           # Dockerfile e docker-compose
```
