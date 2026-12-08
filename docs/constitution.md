> Adotado do modelo v1 em modo delta: vale para código novo ou alterado; o legado se adapta aos poucos.

# Constituição do projeto — Ola-Mundo

Regras que valem para todo o projeto. Severidade: **MUST** (viola = bloqueia entrega) /
**SHOULD** (viola = precisa justificativa documentada). Ajuste/adicione conforme o projeto.

## Perfil de rigor deste projeto (§18)
Marcar um: **A** protótipo descartável (spec curta, smoke test, sem doc pesada) ·
**B** interno baixo risco (SDD por feature, BDD nos fluxos, ATDD nos casos críticos, TDD,
CI, revisão de diff) · **C** produção convencional (+ constituição, rastreabilidade, ACC,
segurança automatizada, revisão humana, observabilidade, rollback) · **D** sistema crítico
(tudo de C + threat modeling, testes de carga/concorrência, auditoria, segregação de
funções, aprovação formal, testes de recuperação, ambientes segregados, evidências
armazenadas). **Perfil deste projeto: [A/B/C/D].**

## Arquitetura
- **MUST** — Regras de domínio não dependem diretamente do framework web/UI.
- **MUST** — Serviços externos (rede, LLM, banco, filas) atrás de **portas/adaptadores
  substituíveis** em teste (relógio, LLM, etc. injetáveis).
- **SHOULD** — Preferir a solução mais simples que resolve; evitar daemons pesados desnecessários.

## Qualidade
- **MUST** — Nenhuma regra de negócio nova sem teste automatizado que a dirija (TDD).
- **MUST** — Bug só corrigido com **teste de regressão** que primeiro reproduz a falha.
- **SHOULD** — Ao corrigir bug, além do remendo, **avaliar e propor a correção na
  raiz** que elimina a *classe* do problema — proativamente, com trade-offs, mesmo
  sem o Carlos pedir. Sinal de causa estrutural: acoplamento a algo frágil/mutável
  (nome, rótulo, ordem, posição, índice, formato de texto) em vez de um
  identificador/estrutura estável. Quando couber, sugerir **rede de segurança**
  (alerta/checagem) que detecte a recorrência cedo.
- **MUST** — Testes **determinísticos** (relógio/serviços mockáveis; sem rede real no unitário).
- **SHOULD** — Um comando único de verificação (`verify`): format → lint → testes → build.
- **MUST** (`scripts/auditar.sh`; projeto sem ele: SHOULD manual) — **Auditor mecânico verde** antes de "pronto": 0 requisito/teste/código órfão,
  0 suposição `ASSUM-*`/`Q-*` aberta em feature `Implementada`, histórico de spec íntegro
  (ver `docs/auditoria.md`). Veredito é `exit code == 0`, não "a IA disse que acabou".
- **MUST** — **Integridade histórica da spec**: spec que altera outra carrega back-reference;
  spec superada fica `Obsoleta` com link pra vigente e nota de mudança (§23.3).

## Segurança e privacidade
- **MUST** — Segredos só em `.env` (nunca hardcoded/commitados/ditos em chat).
- **MUST** — Dados pessoais/reais fora do git; tratados com cuidado (acesso mínimo).
- **MUST** — Entradas externas validadas; mensagens de auth não revelam existência de conta.
- **SHOULD** — Logs não despejam dados sensíveis além do necessário para depurar.

## IA (limites do agente)
- **MUST** — Não cria/altera regra de negócio nem decisão de arquitetura sem o Carlos.
- **MUST** — Executa testes antes de declarar conclusão; apresenta resumo do diff.
- **MUST** — Respeita o escopo da task; nada fora do escopo sem autorização.
- **MUST** — Confirma com o Carlos antes de: destruir algo em produção (force push, `reset --hard`, apagar banco/volume), mexer em repo sensível ou mudar infra da VPS (porta, rede, serviço novo). Push, merge e deploy comuns são autorizados.
- **MUST** — Distinguir **Suposição (`ASSUM-*`)** — palpite marcado, dono = IA, exige
  confirmação antes de implementar — de **Pergunta em aberto (`Q-*`)** — decisão do dono do
  produto, **bloqueia**. Não preencher lacuna em silêncio: parar e perguntar com opções +
  recomendado. Feature **não** vira `Implementada` com `ASSUM-*` não confirmada ou `Q-*`
  aberta. Seção de suposições vazia é suspeita — revisar.

## Severidade e desvio consciente (§25)
`MUST` violado = **erro, bloqueia** o gate. `SHOULD` violado = **aviso** + **desvio
consciente documentado** (senão, bloqueia). Toda regra deve ser verificável por script;
violação sai com arquivo:linha.

Template de desvio (para `SHOULD` violado):
```markdown
## Desvio consciente
- Regra: SHOULD "[regra]".
- Violação: [o quê] em [arquivo:linha].
- Justificativa: [motivo + ticket pra corrigir].
- Aprovado por: [responsável] — AAAA-MM-DD.
```

## Preset LGPD (importar quando a feature toca dado pessoal)
- **MUST** — Base legal por dado coletado (consentimento, contrato, legítimo interesse...).
- **MUST** — Minimização: só o dado necessário à finalidade declarada.
- **MUST** — Logs/erros sem dados pessoais/sensíveis (PII).
- **MUST** — Dado sensível nunca em texto puro (repo, log, resposta de API).
- **MUST** — Endpoints não revelam existência de titular por diferença de resposta/tempo.
- **SHOULD** — Retenção definida + expurgo/anonimização após o prazo.
- **SHOULD** — Direitos do titular: acesso, correção, exclusão, portabilidade.
- **SHOULD** — Registro de tratamento (quem, o quê, pra quê, por quanto tempo).
