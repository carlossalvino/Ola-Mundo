#!/usr/bin/env bash
# verify.sh — comando único de verificação: lint -> testes -> auditor. Ajuste por stack.
set -e
cd "$(dirname "$0")/.."
if [ -f pyproject.toml ]; then
  command -v ruff >/dev/null && ruff check . || echo "(ruff não instalado, pulado)"
  python -m pytest
fi
[ -f package.json ] && npm test --if-present
bash scripts/auditar.sh
