#!/usr/bin/env bash
# auditar.sh — auditor mecânico mínimo (docs/auditoria.md). Veredito = exit code.
# Verifica: REQ/RULE sem teste, teste sem REQ/RULE/ACC, ASSUM/Q aberta em spec "Implementada".
# Não verifica "código órfão" (precisa de ferramenta por linguagem). Rode na raiz do projeto.
set -u
fail=0; err() { echo "- $*"; fail=1; }
[ -d specs ] || { echo "AUDITORIA: sem pasta specs/, nada a auditar"; exit 0; }
for spec in specs/*/spec.md; do
  [ -f "$spec" ] || continue
  case "$spec" in specs/_template/*) continue;; esac
  # 1) requisito/regra sem teste vinculado
  grep -nE '^\s*[-*]\s*\*\*(REQ|RULE)-[A-Z0-9-]+\*\*' "$spec" | while IFS=: read -r ln rest; do
    id=$(echo "$rest" | grep -oE '(REQ|RULE)-[A-Z0-9-]+' | head -1)
    grep -rqF "$id" tests 2>/dev/null || echo "- $id sem teste vinculado   ($spec:$ln)"
  done > "${TMPDIR:-/tmp}/aud.$$" ; [ -s "${TMPDIR:-/tmp}/aud.$$" ] && { cat "${TMPDIR:-/tmp}/aud.$$"; fail=1; }; rm -f "${TMPDIR:-/tmp}/aud.$$"
  # 2) suposição/pergunta aberta em feature Implementada
  if grep -qE 'Estado:\*\*\s*Implementada' "$spec"; then
    grep -nE '^\s*[-*]\s*\*\*(ASSUM|Q)-[0-9]+\*\*.*(confirmar|bloqueante)' "$spec" | while IFS=: read -r ln rest; do
      echo "- suposição/pergunta aberta em feature Implementada   ($spec:$ln)"; done > "${TMPDIR:-/tmp}/aud.$$"
    [ -s "${TMPDIR:-/tmp}/aud.$$" ] && { cat "${TMPDIR:-/tmp}/aud.$$"; fail=1; }; rm -f "${TMPDIR:-/tmp}/aud.$$"
  fi
done
# 3) teste órfão: arquivo de teste sem nenhuma referência REQ/RULE/ACC
if [ -d tests ]; then
  while IFS= read -r t; do
    grep -qE '(REQ|RULE|ACC)-[A-Z0-9-]+' "$t" || err "teste órfão: nenhum REQ/RULE/ACC referenciado   ($t:1)"
  done < <(find tests -type f \( -name 'test_*.py' -o -name '*_test.py' -o -name '*.test.*' -o -name '*.spec.*' \) 2>/dev/null)
fi
if [ $fail -ne 0 ]; then echo "AUDITORIA FALHOU (exit 1)"; exit 1; fi
echo "AUDITORIA OK (exit 0)"
