#!/usr/bin/env bash
# Loads the project's domain brief into a new session. Prints nothing when the
# project has no glossary.md, so the hook is silent everywhere else.

dir="${CLAUDE_PROJECT_DIR:-$PWD}"

for file in "$dir/docs/glossary.md" "$dir/glossary.md"; do
  [ -f "$file" ] || continue

  path="${file#"$dir"/}"
  brief=$(sed -n '/<!-- brief:start -->/,/<!-- brief:end -->/p' "$file" | sed '1d;$d' | head -n 60)

  cat <<EOF
This project has a domain map at $path, written by the glossary plugin. The project
owner is new to this domain and relies on the map to supply what they don't know to ask
for.

- Read the relevant section of $path before working in one of its areas.
- Follow the standards and default practices it lists without waiting to be asked, and
  say so when a request goes against one.
- When the owner describes something in everyday words that has a proper term, use the
  proper term and tell them once what it is.
- When you brief a subagent, give it the terms and standards that apply, or the path to
  the map.
- If the work moves into an area the map doesn't cover, say so and suggest running
  /glossary:glossary <topic> to research it.
EOF

  if [ -n "$brief" ]; then
    printf '\nDomain brief from %s:\n\n%s\n' "$path" "$brief"
  fi
  exit 0
done

exit 0
