# Webhook Endpoints — wxcode-devops

## GitLab → WXCode (via rede privada Hetzner)

| Evento | URL | Ação no WXCode |
|--------|-----|-----------------|
| Pipeline concluído | `https://10.0.0.10/webhooks/gitlab/pipeline` | Atualizar status de conversão |
| Deploy bem-sucedido | `https://10.0.0.10/webhooks/gitlab/deploy` | Notificar usuário |
| Merge request | `https://10.0.0.10/webhooks/gitlab/merge-request` | Sincronizar com OpenSpec |
| Push event | `https://10.0.0.10/webhooks/gitlab/push` | Re-análise de dependências |
