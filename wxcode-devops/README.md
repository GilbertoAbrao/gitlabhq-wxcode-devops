# wxcode-devops

Fork white-labeled do GitLab CE (Community Edition) para integrar como módulo DevOps na plataforma WXCode.

## Funcionalidades

- Repositórios Git versionados
- CI/CD Pipelines automatizados
- Container Registry integrado
- Deploy multi-cloud (AWS, Azure, GCP, DigitalOcean)
- Issue tracking e merge requests

## Upstream

https://github.com/gitlabhq/gitlabhq

## PRD

Documentação completa no Obsidian:
`WXCode/wxcode-devops/PRD - wxcode-devops.md`

## Estrutura

```
wxcode-devops/
├── rebrand/          # Assets e patches de rebrand
├── ci-templates/     # Templates de pipeline para deploy multi-cloud
├── integration/      # OAuth2, webhooks e API helpers
├── scripts/          # Scripts de automação (install, upgrade, sync)
├── tests/            # Testes visuais e auditoria de rebrand
└── docker/           # Dockerfile e docker-compose
```
