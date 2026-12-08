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
- [ ] **auditor mecânico verde** (`scripts/auditar.sh`; `scripts/verify.sh` roda tudo): 0 requisito/teste/código órfão, 0 suposição `ASSUM-*`/`Q-*`
      aberta, histórico de spec íntegro (`docs/auditoria.md`);
- [ ] **verificação viva pós-gate**: comportamento confirmado na **aplicação rodando**
      (navegador/MCP), não só no relatório de testes (§27.3);
- [ ] todo critério de aceite é **mensurável** (número/padrão, não "rápido") (§20.15);
- [ ] resumo do diff apresentado; riscos e decisões registrados;
- [ ] veredito final: "PRONTO PARA REVISÃO" ou "PRECISA DE DECISÃO HUMANA: <motivo>".
