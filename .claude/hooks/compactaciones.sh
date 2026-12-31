#!/bin/bash
# Cuenta las compactaciones de cada sesión; en la 3ª pide el relevo a una sesión nueva.
id=$(grep -o '"session_id" *: *"[^"]*"' | sed 's/.*"\([^"]*\)"$/\1/')
f="$HOME/.claude/compactaciones-${id:-sesion}"
n=$(( $(cat "$f" 2>/dev/null || echo 0) + 1 ))
echo "$n" > "$f"
echo "Compactación nº $n de esta sesión."
if [ "$n" -ge 3 ]; then
  cat <<'TXT'
RELEVO (regla de Adrià, 2026-12-19; ver «Relevo de sesión» en AGENTS.md). Hazlo ya, en este orden, antes de seguir con nada más:
1. Escribe datos/relevos/AAAA-MM-DD-HHMM.md con todo lo útil de esta sesión que aún no esté en el repo: tareas a medias, preguntas pendientes a Adrià, pesos dados, notas sin responder. Nada privado (el repo es público). Pasa también a AGENTS.md o rutina.json lo que deba durar.
2. Lanza las pruebas, commit y push a main y a tu rama.
3. Crea la sesión nueva con mcp__claude-code-remote__create_session: source_url https://github.com/adriarg/gym-adria, mismo entorno, título «GYM AAAA-MM-DD» (fecha de inicio de la sesión nueva) y prompt: «Relevo de la sesión anterior. Haz git pull, lee AGENTS.md y datos/relevos/<archivo>.md y sigue donde se quedó. Saluda a Adrià en una línea diciendo que eres la sesión nueva.»
4. Dile a Adrià en una línea que la conversación sigue en la sesión nueva (con su título).
5. Por último, archiva ESTA sesión con mcp__claude-code-remote__archive_session (su id sale de mcp__claude-code-remote__get_session sin argumentos). Nunca la borres: solo archivar.
Si falla el paso 3, no archives: díselo a Adrià.
TXT
fi
exit 0
