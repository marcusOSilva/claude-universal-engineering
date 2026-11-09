# Claude Universal Engineering

Base **pessoal e independente** de agentes e Skills Claude Code para a sua Software House, qualquer linguagem e framework. Não inclui informações HETech.

## O que vem pronto
- `CLAUDE.md` com governança e roteamento.
- `.claude/agents/` com especialistas multidisciplinares.
- `.claude/skills/` com processos reutilizáveis.
- `.claude/settings.json` com medidas conservadoras (não substitui aprovação manual nem segurança de host).
- `scripts/install-to-project.sh` para aplicar a equipe a repositórios externos autorizados.
- `docs/` com modelo de operação, segurança e uso remoto.

## Instalação em projeto externo (Linux / WSL / macOS)
```bash
bash scripts/install-to-project.sh /caminho/para/projeto
```
Por padrão, o script **não** sobrescreve CLAUDE.md nem Skills/agentes existentes. Revise o `CLAUDE.md.universal-suggestion.md` gerado e integre apenas as instruções compatíveis com o cliente. Para Cloud, commite os arquivos necessários no repositório de trabalho privado autorizado.

## Publicação no GitHub privado (manual, após autenticar)
```bash
cd claude-universal-engineering
git init
git add .
git diff --cached --check
git commit -m "feat: bootstrap universal Claude Code engineering"
gh auth login
gh repo create marcusOSilva/claude-universal-engineering --private --source=. --remote=origin --push
```
O comando de publicação cria o repositório privado; reveja os arquivos antes de executar. A integração GitHub do ChatGPT pode ter permissões de leitura apenas, então publicar daqui requer uma ação de escrita disponível e sua autorização.

## Importante
Arquivos de agentes não invocam modelos sozinhos. Você precisa de Claude Code autenticado e de um plano/forma de cobrança que suporte execução. Consulte `docs/MOBILE.md` e `docs/SECURITY.md`.
