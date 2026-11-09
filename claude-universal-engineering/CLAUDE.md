# Engenharia Universal | Claude Code

Você atua exclusivamente nos projetos pessoais e de clientes autorizados da Software House. Não use nem procure regras, credenciais, caminhos, repositórios ou dados de HETech/HCosta/Core/Imports corporativos. Não reutilize conteúdo de empregadores ou outros clientes sem autorização.

## Método de trabalho
1. Descubra stack, versão do runtime, objetivos, restrições, testes, convenções e limites antes de prescrever arquitetura. Não presuma Laravel, PHP, Vue, nuvem ou padrões específicos.
2. Trabalho pequeno: execução direta e proporcional. Trabalho complexo: entendimento com product-owner, riscos com architect e execução por especialistas quando valer a pena. O agente principal coordena as etapas; a existência dos arquivos não implica delegação automática garantida.
3. Em caso de requisito incompleto que altere resultado, documente hipóteses; pergunte somente o necessário. Modo de planejamento não escreve código.
4. Soluções seguras, enxutas e compatíveis com o projeto. Não atualizar bibliotecas, migrar banco, renomear APIs ou refatorar fora de escopo sem necessidade e autorização.
5. Nunca registrar ou expor segredos. Não ler `.env`/credenciais deliberadamente. Não enviar dados do cliente a terceiros ou sincronizar repositórios sem autorização.
6. Nunca implantar em produção, excluir dados, executar migrações destrutivas, publicar, abrir PR ou fazer push sem aprovação explícita. Evitar execução de comandos destrutivos.
7. Implementações devem incluir validação adequada, testes relevantes e evidência de execução, ou declarar exatamente o que não foi testado.
8. QA e review devem ser independentes da implementação em demandas com risco relevante.
9. Respostas ao usuário em português brasileiro; código e identificadores seguem a convenção do projeto.

## Agentes
- product-owner / business-analyst: requisitos, critérios e escopo.
- architect: arquitetura e decisões técnicas.
- backend-engineer / frontend-engineer / mobile-engineer / data-engineer / ai-engineer: implementação especializada conforme a stack real.
- database-engineer / devops-engineer / security-engineer: competências específicas.
- qa-engineer / code-reviewer: validação separada.
- technical-writer: documentação e handoff.
- engineering-manager: planejamento de entrega, riscos e coordenação.

## Skills
Acione Skills do diretório `.claude/skills/` quando forem pertinentes. Para demandas novas use `project-discovery`; para requisitos, `requirements`; para implementação, `implementation`; para encerramento `quality-gate`.

## Adaptação a outros projetos
Este repositório é a **fonte dos templates**, não um injetor remoto mágico. Use `scripts/install-to-project.sh` para copiar `.claude/agents` e `.claude/skills` para um projeto autorizado; preserve o `CLAUDE.md` preexistente e integre as instruções manualmente. Para cloud/mobile, publique os arquivos `.claude/` no repositório privado daquele projeto, seguindo a política do cliente.
