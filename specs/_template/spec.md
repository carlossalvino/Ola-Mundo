# SPEC-[DOMÍNIO]-[NÚMERO]: [Nome da funcionalidade]

## 1. Status
- **Estado:** Rascunho | Em revisão | Aprovada | Implementada | Obsoleta
- **Responsável:** Carlos (negócio/arquitetura) + agente (execução)
- **Data:** [AAAA-MM-DD]
- **Versão:** 0.1
- **Superada por / Nota de mudança:** — *(preencher se esta spec foi alterada/substituída; back-reference §23.3)*

## 2. Contexto
[Onde isto se encaixa; o que já existe.]

## 3. Problema
[Qual dor real está sendo resolvida.]

## 4. Objetivo
[O resultado desejado, em uma frase.]

## 5. Atores
- [quem usa / quais sistemas/agentes participam]

## 6. Escopo
### Incluído (v1)
- [...]
### Fora do escopo (v1)
- [...]
### Futuro (registrado, não agora)
- [...]

## 7. Requisitos funcionais
- **REQ-[DOM]-001** — [...]
- **REQ-[DOM]-002** — [...]

## 8. Regras de negócio
- **RULE-[DOM]-001** — [...]

## 9. Requisitos não funcionais
- **NFR-[DOM]-001** — [desempenho / recursos / privacidade / idioma / ...]

## 10. Fluxo principal
[Passo a passo do caminho feliz.]

## 11. Fluxos alternativos
[Variações relevantes.]

## 12. Erros e exceções
[O que acontece quando dá errado; mensagens seguras.]

## 13. Segurança e privacidade
[Dados sensíveis, segredos, autorização.]

## 14. Observabilidade
[O que logar/medir.]

## 15. Critérios de aceitação
- **ACC-[DOM]-001** — [...] (REQ/RULE de origem)
> Todo `ACC-*` precisa ser **observável e mensurável** — número/padrão, não "rápido".
> Ex.: "p95 da resposta < 300 ms sob 50 requisições simultâneas" (§20.15).

## 16. Dependências
[Serviços/bibliotecas/integrações.]

## 17. Riscos
[O que pode dar errado e mitigação.]

## 18. Suposições e dúvidas abertas
### Suposições (ASSUM-*) — palpite marcado, dono = IA, precisa confirmar antes de implementar
- **ASSUM-001** — [palpite razoável assumido]. *(confirmar)*
> Vazio é suspeito: quase toda feature esconde uma suposição — reveja antes de aprovar.
### Dúvidas abertas (Q-*) — decisão do dono do produto, bloqueia
- **Q-001** — [pergunta que bloqueia] *(bloqueante — não chutar)*

## 19. Decisões
[Referência aos ADRs / DECISIONS.md.]

## 20. Histórico de alterações
- 0.1 ([data]) — versão inicial.
