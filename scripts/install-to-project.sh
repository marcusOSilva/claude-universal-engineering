#!/usr/bin/env bash
set -euo pipefail
SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TARGET="${1:-}"
if [[ -z "$TARGET" || ! -d "$TARGET" ]]; then
  echo 'Uso: bash scripts/install-to-project.sh /caminho/projeto-autorizado' >&2
  exit 2
fi
TARGET="$(cd "$TARGET" && pwd)"
if [[ "$TARGET" == "$SRC" ]]; then echo 'Origem e destino iguais' >&2; exit 2; fi
if [[ ! -d "$TARGET/.git" && ! -f "$TARGET/.git" ]]; then
  echo 'AVISO: destino não parece ser um repositório Git. Confirme o local antes de versionar.' >&2
fi
mkdir -p "$TARGET/.claude/agents" "$TARGET/.claude/skills"
for file in "$SRC"/.claude/agents/*.md; do
  name="$(basename "$file")"
  if [[ -e "$TARGET/.claude/agents/$name" ]]; then echo "Mantido existente: agents/$name"; continue; fi
  cp "$file" "$TARGET/.claude/agents/$name"
done
for folder in "$SRC"/.claude/skills/*; do
  name="$(basename "$folder")"
  if [[ -e "$TARGET/.claude/skills/$name" ]]; then echo "Mantida existente: skills/$name"; continue; fi
  cp -R "$folder" "$TARGET/.claude/skills/$name"
done
if [[ -f "$TARGET/CLAUDE.md" ]]; then
  echo 'CLAUDE.md existente preservado. Consulte arquivo de sugestão, se necessário.'
  [[ -e "$TARGET/CLAUDE.md.universal-suggestion.md" ]] || cp "$SRC/CLAUDE.md" "$TARGET/CLAUDE.md.universal-suggestion.md"
else
  cp "$SRC/CLAUDE.md" "$TARGET/CLAUDE.md"
fi
if [[ -e "$TARGET/.claude/settings.json" ]]; then
  echo 'settings.json existente preservado; faça merge manual das permissões caso apropriado.'
else
  cp "$SRC/.claude/settings.json" "$TARGET/.claude/settings.json"
fi
echo 'Instalação dos templates concluída. Revise git diff, contexto e autorizações antes do commit.'
