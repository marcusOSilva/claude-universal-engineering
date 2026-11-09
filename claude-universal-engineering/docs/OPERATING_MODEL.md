# Modelo de operação

## Modos
- **DISCOVER**: entender projeto; só leitura.
- **PLAN**: decompor trabalho; sem escrita no código.
- **IMPLEMENT**: editar com autorização para a demanda; não implica commit/push.
- **REVIEW**: revisão independente; só leitura.
- **DELIVER**: relatório, evidências e documentação; publicação/deploy sob aprovação.

## Delegação
O agente principal Claude decide se chama especialistas. Para fluxo completo, peça explicitamente: "Use product-owner e architect para planejar; depois backend-engineer; finalize com code-reviewer e qa-engineer". Os agentes não funcionam como processos permanentes por simplesmente existirem arquivos.

## Fronteiras
Um projeto por cliente. Repositórios separados; sem compartilhamento de tokens/segredos. Os agentes podem usar técnicas genéricas, jamais copiar contexto de outro cliente. Nenhum arquivo HETech deve integrar esta base.

## Celular e nuvem
A disponibilidade de Claude Code Cloud depende de plano e conta. Para o Claude acessar agentes e skills específicos do projeto remoto, versionar `.claude/agents`, `.claude/skills` e `CLAUDE.md` no **repositório de trabalho privado autorizado**, não apenas no repositório de templates. Configurações de usuário locais e permissões podem não ser carregadas nas sessões remotas; verificar em cada sessão.
