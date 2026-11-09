# Segurança e isolamento

- Não colocar senhas, tokens, `.env`, certificados ou dados pessoais em Git, Skills ou prompts.
- Use MFA e autenticação oficial GitHub/Claude. Nunca pedir credenciais pelo chat.
- Antes de dar acesso ao Claude Cloud a um repo de cliente, confirmar autorização contratual para tratamento remoto do código.
- `private` no GitHub limita visibilidade, mas não substitui segregação, gestão de acesso e autorização do cliente.
- Não instalar agentes corporativos no perfil global da conta pessoal nem copiar repositórios corporativos para a nuvem pessoal.
- Projetos externos devem usar credenciais com privilégio mínimo e revogáveis.
- Recomenda-se rodar scanner de segredos antes do primeiro push.
