# Nekt MCP

O servidor MCP remoto da [Nekt](https://www.nekt.com). Conecte Claude, ChatGPT, Maestro, Cursor, VS Code, Codex, n8n, Make ou qualquer cliente MCP aos dados da sua empresa, a um data warehouse governado, à sua camada de contexto e aos apps que o seu time usa, por um único servidor.

Este repositório traz documentação e exemplos de configuração de clientes. Não há código para instalar: o servidor roda na Nekt. A referência é a [documentação da Nekt](https://docs.nekt.com/mcp-server/introduction); este repositório é mantido em sincronia com ela.

[English](README.md) | [Exemplos](examples/) | [Ficha no registro](server.json)

## Resumo

| | |
| --- | --- |
| Endpoint (workspaces hospedados pela Nekt) | `https://mcp.nekt.com/mcp` |
| Nuvem própria (GCP ou AWS) | Ative o servidor MCP na Nekt e use o endpoint dedicado que aparece na página **Nekt MCP** |
| Transporte | Streamable HTTP (servidor remoto, nada para instalar) |
| Autenticação | OAuth 2.1 com PKCE (login pelo navegador) ou Bearer token |
| Planos | Todos, inclusive o Free |
| Registro oficial de MCP | [`com.nekt/mcp`](https://registry.modelcontextprotocol.io/v0.1/servers?search=com.nekt/mcp) |
| Documentação | <https://docs.nekt.com/mcp-server/introduction> |
| Conta gratuita | <https://app.nekt.ai> |

## O que o seu agente consegue fazer

- **Explorar os dados**: descobrir quais tabelas existem, ver uma prévia e ler os schemas.
- **Consultar em linguagem natural**: perguntar em português e deixar a Nekt gerar e rodar o SQL no seu data warehouse.
- **Usar a camada de contexto**: ler os documentos de contexto que definem suas métricas e regras de negócio antes de responder.
- **Trabalhar com seus apps**: usar em tempo real as ferramentas dos apps conectados ao workspace.
- **Ler arquivos**: navegar por camadas, volumes e arquivos guardados na Nekt e ler o conteúdo.
- **Criar e rodar pipelines**: criar Queries e Notebooks, agendar e disparar execuções.

A lista completa de ferramentas está na [página de Tools](https://docs.nekt.com/mcp-server/tools), e os apps que dá para conectar estão em [MCPs](https://docs.nekt.com/mcps/overview).

## Primeiros passos

Os exemplos usam o endpoint dos workspaces hospedados pela Nekt, `https://mcp.nekt.com/mcp`. Na sua nuvem própria, troque pelo endpoint da página Nekt MCP (clique em **Nekt MCP** na Nekt ou abra <https://app.nekt.ai/mcp>). Os arquivos prontos para copiar estão em [`examples/`](examples/).

### Claude.ai e Claude Desktop

1. Abra [Adicionar a Nekt ao Claude](https://claude.ai/customize/connectors?modal=add-custom-connector&connectorName=Nekt&connectorUrl=https%3A%2F%2Fmcp.nekt.com%2Fmcp). O Claude abre com o conector preenchido. Clique em **Add**.
2. Para adicionar à mão, abra **Settings > Connectors > Add custom connector**, dê o nome `Nekt` e cole `https://mcp.nekt.com/mcp`.
3. Clique em **Connect**. Na janela da Nekt que abrir, cole um token de acesso em **Connect with a token** e clique em **Connect**, ou use o link no fim da tela para entrar na Nekt e escolher um token.

Guia: [Claude](https://docs.nekt.com/integrations/claude).

### Claude Code

```bash
claude mcp add --transport http --scope user nekt https://mcp.nekt.com/mcp
```

Abra o Claude Code, rode `/mcp`, escolha **nekt** e entre na Nekt na janela do navegador. Para usar um token, veja [`examples/claude-code-bearer.sh`](examples/claude-code-bearer.sh).

### ChatGPT

Exige assinatura ChatGPT Plus, Team ou Enterprise. A conexão usa OAuth com Dynamic Client Registration (DCR), então não precisa de client ID nem de secret.

1. Abra [chatgpt.com/plugins](https://chatgpt.com/plugins), clique em **Add** no canto superior direito e depois em **Add custom MCP server**.
2. Dê o nome `nekt`, mantenha **Server URL**, informe `https://mcp.nekt.com/mcp` e escolha **OAuth** em **Authentication**.
3. Em **Advanced OAuth settings**, escolha **Dynamic Client Registration (DCR)**, deixe os escopos padrão vazios e o **OIDC enabled** desligado.
4. Confirme o aviso de servidor personalizado, crie o plugin e entre na Nekt.

Os endpoints OAuth estão em [`examples/chatgpt-connector-fields.md`](examples/chatgpt-connector-fields.md). Guia: [ChatGPT](https://docs.nekt.com/integrations/chatgpt).

### Maestro

A Nekt está no catálogo de conectores do Maestro, o agente de IA da Adapta, então a conexão começa pelo Maestro.

1. No Maestro, clique em **Conectores** na barra lateral e fique na aba **Conectores** (não em **Integrações**).
2. Busque `Nekt` e clique em **Conectar**.
3. Entre na Nekt na janela que abrir e autorize a conexão.

Na nuvem própria (GCP ou AWS), use **Adicionar via URL**, com **Tipo** `http`, o endpoint do seu workspace e um token de acesso criado na página Nekt MCP.

Guia: [Adapta Maestro](https://docs.nekt.com/integrations/adapta-maestro).

### Cursor

Coloque isto em `~/.cursor/mcp.json` e entre na Nekt quando o Cursor pedir:

```json
{
  "mcpServers": {
    "nekt": {
      "url": "https://mcp.nekt.com/mcp"
    }
  }
}
```

O link de instalação e as variações com Bearer token estão em [`examples/`](examples/). Guia: [Cursor](https://docs.nekt.com/integrations/cursor).

### VS Code

Adicione isto ao seu `mcp.json`, inicie o servidor `nekt` e entre na Nekt quando pedir. O link de instalação está em [`examples/vscode-install-link.txt`](examples/vscode-install-link.txt).

```json
{
  "servers": {
    "nekt": {
      "type": "http",
      "url": "https://mcp.nekt.com/mcp"
    }
  }
}
```

### Codex

```bash
codex mcp add nekt --url https://mcp.nekt.com/mcp
```

O Codex detecta que a Nekt aceita OAuth e abre a página de login da Nekt no navegador. Entre e escolha o token que o Codex vai usar. Se o navegador não abrir, ou se o login expirar depois, rode `codex mcp login nekt`. O Codex CLI e a extensão para IDE usam a mesma configuração. Para usar Bearer token onde não dá para entrar pelo navegador, veja [`examples/codex-bearer.sh`](examples/codex-bearer.sh) e [`examples/codex-config.toml`](examples/codex-config.toml).

Guia: [Codex](https://docs.nekt.com/integrations/codex).

### Mais clientes

A documentação da Nekt tem guias passo a passo para estes clientes:

- [Microsoft 365 Copilot](https://docs.nekt.com/integrations/microsoft-365-copilot): adicione a Nekt como ferramenta Model Context Protocol de um agente do Copilot Studio, com Bearer token.
- [OpenClaw](https://docs.nekt.com/integrations/openclaw): registre a Nekt pela skill mcporter, com Bearer token.
- [Hermes](https://docs.nekt.com/integrations/hermes): adicione a Nekt em `mcp_servers` no `~/.hermes/config.yaml`, com Bearer token.
- [Lovable](https://docs.nekt.com/integrations/lovable): adicione a Nekt como conector pessoal, por OAuth ou Bearer token, para criar apps com os seus dados.

### n8n, Make, servidores e agentes sem navegador

Onde não dá para entrar pelo navegador, envie um token de acesso como Bearer token:

| Configuração | Valor |
| --- | --- |
| Endpoint MCP | `https://mcp.nekt.com/mcp` |
| Transporte | Streamable HTTP |
| Header | `Authorization: Bearer MCP_TOKEN` |

Crie o token na seção **Access tokens** da página Nekt MCP. Para automações, um token com escopo restrito ao que o fluxo precisa é a opção mais segura. A mesma configuração em JSON está em [`examples/generic-bearer-mcp.json`](examples/generic-bearer-mcp.json).

### Qualquer outro cliente MCP

Adicione um servidor MCP remoto com o endpoint e entre na Nekt por OAuth quando o cliente abrir o navegador. Outros guias estão em [Integrations](https://docs.nekt.com/integrations/overview).

## Autenticação

- **OAuth 2.1 com PKCE**, para apps de desktop e de chat: o cliente abre o navegador, você entra na Nekt (ou pelo SSO) e escolhe qual token o app usa. Os clientes podem se registrar sozinhos por Dynamic Client Registration.
- **Bearer token**, para plataformas de automação, servidores, CI e clientes sem navegador: envie `Authorization: Bearer MCP_TOKEN`. Os tokens são criados na página Nekt MCP ou pela Platform API, que entrega a uma pessoa um link de uso único em vez do segredo.

Detalhes: [Authentication](https://docs.nekt.com/mcp-server/authentication).

## Permissões

Um token só alcança o que quem o criou alcança na Nekt. Um token com escopo restringe mais, por tipo de recurso e por ferramenta. Trate todo token como senha: fora do controle de versão e, quando der, numa variável de ambiente. Detalhes: [Permissions](https://docs.nekt.com/mcp-server/permissions).

## Exemplos de perguntas

- Quais dados eu tenho na Nekt? Comece com um resumo das tabelas que você enxerga.
- Quais tabelas devo usar para analisar o churn de clientes?
- Explique como definimos a receita recorrente mensal.
- Quais foram os 5 maiores clientes em receita neste mês?
- Crie uma Query diária que agregue a receita por cliente e salve o resultado como tabela.

## Documentação

- [Nekt MCP](https://docs.nekt.com/mcp-server/introduction)
- [Setup](https://docs.nekt.com/mcp-server/setup), inclusive na nuvem própria
- [Authentication](https://docs.nekt.com/mcp-server/authentication)
- [Permissions](https://docs.nekt.com/mcp-server/permissions)
- [Tools](https://docs.nekt.com/mcp-server/tools)
- [MCPs](https://docs.nekt.com/mcps/overview)
- [Integrations](https://docs.nekt.com/integrations/overview)
- Qualquer página da documentação em Markdown: acrescente `.md` ao endereço. A documentação inteira num arquivo só: <https://docs.nekt.com/llms-full.txt>

## Sobre este repositório

A Nekt fornece o servidor e a plataforma. Este repositório documenta como se conectar e é atualizado a partir da documentação da Nekt sempre que as páginas de MCP mudam. Se os dois divergirem, vale a documentação. Para ajuda, use os canais de suporte dentro da Nekt; as issues não são acompanhadas aqui.

## Licença

A documentação e os exemplos deste repositório estão sob a [Licença MIT](LICENSE). O nome e o logo da Nekt são marcas da Nekt e não fazem parte dela.
