#!/usr/bin/env bash
# Helper for the founding-team "assemble" skill. Read-only: it never writes, moves or deletes anything.
#
#   team-files.sh preflight <project-root> <path> [<path> ...]
#       For each path (relative to the project root) print NEW or EXISTS.
#       NEW means only that the path is free. It does not mean the file is wanted.
#
#   team-files.sh check <project-root> [<extra-path> ...]
#       After generation: report unfilled template markers, problems in agent headers (name does
#       not match the file, missing description, unknown model, a wrapped or unquoted description),
#       and agent names that are mentioned but have no file in .claude/agents/.
#       Extra paths (relative to the root) are scanned as well, for example a PRD kept elsewhere.
#       It scans every file in the standard locations, including ones that were there before
#       the skill ran. Only fix what it reports in files you created.
set -u

cmd="${1:-}"
root="${2:-}"
if [ -z "$cmd" ] || [ -z "$root" ] || [ ! -d "$root" ]; then
  echo "usage: team-files.sh preflight|check <project-root> [paths...]" >&2
  exit 2
fi
shift 2

case "$cmd" in
  preflight)
    for p in "$@"; do
      if [ -e "$root/$p" ]; then
        echo "EXISTS  $p"
      else
        echo "NEW     $p"
      fi
    done
    ;;

  check)
    status=0
    targets=()
    for t in CLAUDE.md TEAM.md .claude/agents .claude/skills/plan-feature .claude/skills/run-experiment \
             .claude/rules/team-and-process.md requirements/main_prd.md requirements/roadmap.md \
             requirements/plans/README.md \
             experiments/README.md research "$@"; do
      [ -e "$root/$t" ] && targets+=("$root/$t")
    done
    if [ "${#targets[@]}" -eq 0 ]; then
      echo "nothing to check under $root"
      exit 1
    fi

    echo "== Unfilled template markers =="
    if grep -rnE '\{\{[A-Z_]+\}\}|\[WRITE:|\[IF( |$)' "${targets[@]}"; then
      status=1
    else
      echo "none"
    fi

    echo "== Agents on disk =="
    agents=" "
    if [ -d "$root/.claude/agents" ]; then
      for f in "$root"/.claude/agents/*.md; do
        [ -e "$f" ] || continue
        n="$(basename "$f" .md)"
        agents="$agents$n "
        fm_name="$(awk '/^---[[:space:]]*$/{c++; next} c==1 && /^name:/{sub(/^name:[[:space:]]*/,""); sub(/[[:space:]]+$/,""); print; exit}' "$f")"
        if [ "$fm_name" != "$n" ]; then
          echo "MISMATCH  $n.md has name: '$fm_name' (file name and name: must match)"
          status=1
        else
          echo "ok        $n"
        fi
        if ! awk '/^---[[:space:]]*$/{c++; next} c==1 && /^description:/{found=1} END{exit found?0:1}' "$f"; then
          echo "MISSING   $n.md has no description:"
          status=1
        fi
        # Every header line must be "key: value" (catches a description wrapped onto a second line).
        bad="$(awk '/^---[[:space:]]*$/{c++; next} c==1 && !/^[A-Za-z][A-Za-z-]*:/{print NR": "$0}' "$f")"
        if [ -n "$bad" ]; then
          echo "HEADER    $n.md has a header line that is not 'key: value' (is the description wrapped?): $bad"
          status=1
        fi
        # An unquoted description containing ": " is invalid YAML.
        if awk '/^---[[:space:]]*$/{c++; next} c==1 && /^description:/{v=$0; sub(/^description:[[:space:]]*/,"",v); if (v !~ /^["\047]/ && v ~ /: /) bad=1} END{exit bad?0:1}' "$f"; then
          echo "QUOTE     $n.md description contains ': ' and must be wrapped in double quotes"
          status=1
        fi
        model="$(awk '/^---[[:space:]]*$/{c++; next} c==1 && /^model:/{sub(/^model:[[:space:]]*/,""); sub(/[[:space:]]+$/,""); print; exit}' "$f")"
        case "$model" in
          ""|sonnet|opus|haiku|inherit) ;;
          *) echo "MODEL     $n.md has model: '$model' (use sonnet, opus, haiku or inherit)"; status=1 ;;
        esac
      done
    fi

    echo "== Agent names mentioned but not on disk =="
    missing=0
    while IFS= read -r m; do
      [ -n "$m" ] || continue
      case "$agents" in
        *" $m "*) ;;
        *)
          echo "UNKNOWN   $m   (mentioned in: $(grep -rlF "\`$m\`" "${targets[@]}" | sed "s|^$root/||" | tr '\n' ' '))"
          missing=1
          ;;
      esac
    done <<LIST
$(grep -rhoE '`[a-z][a-z0-9-]*-(engineer|architect|expert|manager|designer|strategist|advisor|writer|reviewer)`' "${targets[@]}" | tr -d '`' | sort -u)
LIST
    if [ "$missing" -eq 0 ]; then echo "none"; else status=1; fi

    exit $status
    ;;

  *)
    echo "unknown command: $cmd" >&2
    exit 2
    ;;
esac
