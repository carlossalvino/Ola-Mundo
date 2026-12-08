> Adotado do modelo v1 em modo delta: vale para código novo ou alterado; o legado se adapta aos poucos.

# Definition of Done — Ola-Mundo

Uma funcionalidade só está pronta quando:

- [ ] a spec relacionada está aprovada e atualizada (sem contradição);
- [ ] os cenários BDD relevantes existem;
- [ ] os critérios de aceitação (`ACC-*`) passam;
- [ ] testes unitários passam (houve RED antes do GREEN);
- [ ] testes de integração/aceitação relevantes passam;
- [ ] lint/typecheck/build passam (`verify` verde);
- [ ] `traceability.md` atualizado (nenhum elo quebrado);
- [ ] segurança avaliada; segredos só em `.env`; dados reais fora do git;
- [ ] observabilidade adicionada quando necessária;
- [ ] resumo do diff apresentado; riscos e decisões registrados;
- [ ] veredito final: "PRONTO PARA REVISÃO" ou "PRECISA DE DECISÃO HUMANA: <motivo>".
