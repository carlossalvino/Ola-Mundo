> Adotado do modelo v1 em modo delta: vale para código novo ou alterado; o legado se adapta aos poucos.

# Constituição do projeto — Ola-Mundo

Regras que valem para todo o projeto. Severidade: **MUST** (viola = bloqueia entrega) /
**SHOULD** (viola = precisa justificativa documentada). Ajuste/《adicione》 conforme o projeto.

## Arquitetura
- **MUST** — Regras de domínio não dependem diretamente do framework web/UI.
- **MUST** — Serviços externos (rede, LLM, banco, filas) atrás de **portas/adaptadores
  substituíveis** em teste (relógio, LLM, etc. injetáveis).
- **SHOULD** — Preferir a solução mais simples que resolve; evitar daemons pesados desnecessários.

## Qualidade
- **MUST** — Nenhuma regra de negócio nova sem teste automatizado que a dirija (TDD).
- **MUST** — Bug só corrigido com **teste de regressão** que primeiro reproduz a falha.
- **MUST** — Testes **determinísticos** (relógio/serviços mockáveis; sem rede real no unitário).
- **SHOULD** — Um comando único de verificação (`verify`): format → lint → testes → build.

## Segurança e privacidade
- **MUST** — Segredos só em `.env` (nunca hardcoded/commitados/ditos em chat).
- **MUST** — Dados pessoais/reais fora do git; tratados com cuidado (acesso mínimo).
- **MUST** — Entradas externas validadas; mensagens de auth não revelam existência de conta.
- **SHOULD** — Logs não despejam dados sensíveis além do necessário para depurar.

## IA (limites do agente)
- **MUST** — Não cria/altera regra de negócio nem decisão de arquitetura sem o Carlos.
- **MUST** — Executa testes antes de declarar conclusão; apresenta resumo do diff.
- **MUST** — Respeita o escopo da task; nada fora do escopo sem autorização.
- **MUST** — Não faz push/merge/deploy nem mexe na VPS por conta própria.
