#!/usr/bin/env bash
# auditar.sh — auditor mecânico mínimo (docs/auditoria.md). Veredito = exit code. Rode na raiz do projeto.
# Cobra: REQ/RULE sem teste, teste sem REQ/RULE/ACC, ASSUM/Q aberta em spec "Implementada" e, em delta.md
# "Implementada", ACC sem teste e Prova vazia. O que já existia quando o projeto adotou o modelo (commit que trouxe
# specs/_template/delta.md) é legado: vira aviso, não reprova. Não verifica "código órfão".
set -u
[ -d specs ] || { echo "AUDITORIA: sem pasta specs/, nada a auditar"; exit 0; }
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
fail=0; legado=0
err() { echo "- $*"; fail=1; }

# Marco da adoção. Projeto que nasceu do modelo (adoção é o 1º commit) ou sem git: não há legado.
base=$(git log --diff-filter=A --format=%H -- specs/_template/delta.md 2>/dev/null | tail -1)
if [ -n "$base" ] && ! git rev-parse -q --verify "$base^" >/dev/null 2>&1; then
  [ "$(git rev-parse --is-shallow-repository)" = true ] && echo "(clone raso: sem histórico não dá para separar o legado; use fetch-depth: 0)"
  base=""
fi
: > "$TMP/ids_legado"; : > "$TMP/arq_legado"
if [ -n "$base" ]; then
  git grep -hoE '(REQ|RULE)-[A-Z0-9-]+' "$base" -- specs 2>/dev/null | sort -u > "$TMP/ids_legado"
  git -c core.quotePath=false ls-tree -r --name-only "$base" . > "$TMP/arq_legado"
fi

# Testes: tudo em tests/ e qualquer arquivo com nome de teste, em qualquer pasta.
find . \( -name node_modules -o -name .git -o -name '.venv*' -o -name 'venv*' -o -name site-packages -o -name dist -o -name build -o -name .next \
  -o -name vendor -o -name worktrees \) -prune -o -type f \( -name 'test_*.py' -o -name '*_test.py' -o -name '*_test.go' \
  -o -name 'test_*.sh' -o -name '*.test.*' -o -name '*.spec.*' \) -print 2>/dev/null | sed 's#^\./##' | sort > "$TMP/testes"
{ cat "$TMP/testes"; [ -d tests ] && find tests -type f; } | sort -u | tr '\n' '\0' \
  | xargs -0 -r grep -hoE '(REQ|RULE|ACC)-[A-Z0-9-]+' -- 2>/dev/null | sort -u > "$TMP/ids_testados"
testado() { grep -qxF -- "$1" "$TMP/ids_testados"; }
implementada() { grep -qE 'Estado:\*\*[[:space:]]*Implementada[[:space:]]*($|[^|[:space:]])' "$1"; }

# 1) requisito/regra sem teste vinculado; 2) suposição/pergunta aberta em feature Implementada
for spec in specs/*/spec.md; do
  [ -f "$spec" ] || continue
  case "$spec" in specs/_template/*) continue;; esac
  while IFS=: read -r ln resto; do
    [ -n "$ln" ] || continue
    id=$(grep -oE '(REQ|RULE)-[A-Z0-9-]+' <<<"$resto" | head -1)
    testado "$id" && continue
    if grep -qxF -- "$id" "$TMP/ids_legado"; then legado=$((legado+1)); else err "$id sem teste vinculado   ($spec:$ln)"; fi
  done < <(grep -nE '^\s*[-*]\s*\*\*(REQ|RULE)-[A-Z0-9-]+\*\*' "$spec")
  implementada "$spec" || continue
  while IFS=: read -r ln _; do
    [ -n "$ln" ] && err "suposição/pergunta aberta em feature Implementada   ($spec:$ln)"
  done < <(grep -nE '^\s*[-*]\s*\*\*(ASSUM|Q)-[0-9]+\*\*.*(confirmar|bloqueante)' "$spec")
done

# 3) delta Implementada: todo ACC tem teste e a Prova foi preenchida
for delta in specs/*/delta.md; do
  [ -f "$delta" ] || continue
  case "$delta" in specs/_template/*) continue;; esac
  implementada "$delta" || continue
  while IFS=: read -r ln resto; do
    [ -n "$ln" ] || continue
    id=$(grep -oE 'ACC-[A-Z0-9-]+' <<<"$resto" | head -1)
    testado "$id" || err "$id sem teste vinculado   ($delta:$ln)"
  done < <(grep -nE '^\s*[-*]\s*\*\*ACC-[A-Z0-9-]+\*\*' "$delta")
  prova=$(sed -n '/^## Prova/,/^## [^P]/p' "$delta" | grep -E '^\s*[-*]')
  if [ -z "$prova" ] || grep -qF -e '[arquivo::teste]' -e '[comando e resultado]' <<<"$prova"; then
    err "Prova não preenchida em mudança Implementada   ($delta)"
  fi
done

# 4) teste órfão: arquivo de teste sem nenhuma referência REQ/RULE/ACC
while IFS= read -r t; do
  grep -qE '(REQ|RULE|ACC)-[A-Z0-9-]+' "$t" && continue
  if grep -qxF -- "$t" "$TMP/arq_legado"; then legado=$((legado+1)); else err "teste órfão: nenhum REQ/RULE/ACC referenciado   ($t:1)"; fi
done < "$TMP/testes"

[ $legado -gt 0 ] && echo "(legado: $legado item(ns) de antes do modelo sem vínculo; regularize ao mexer neles)"
if [ $fail -ne 0 ]; then echo "AUDITORIA FALHOU (exit 1)"; exit 1; fi
echo "AUDITORIA OK (exit 0)"
