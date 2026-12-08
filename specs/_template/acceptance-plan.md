# Plano de aceitação — [feature] (§7.5)

> Mapeia cada critério `ACC-*`/cenário ao **menor nível** de teste que dá confiança.
> Preferir componente/API antes de UI completa. E2E só quando o comportamento depende dele.

| ID | Cenário | Nível | Automatizado? | Arquivo do teste |
|---|---|---|---|---|
| ACC-[DOM]-001 | [cenário] | unit / integração / aceitação / e2e | Sim/Não | `tests/.../...` |

> Nível ideal = o mais baixo que comprova o comportamento completo. Registrar preparação,
> ação e resultado observável no próprio `ACC-*` da spec.
