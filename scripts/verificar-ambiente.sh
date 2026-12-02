#!/usr/bin/env bash
# Confere o ambiente do curso, uma linha por item. Rode na pasta do projeto:
#   bash scripts/verificar-ambiente.sh
# OK: tudo certo. ATENÇÃO: falta algo ou não deu para conferir (a linha diz o que fazer).
cd "$(git rev-parse --show-toplevel 2>/dev/null || pwd)" || exit 1
falhas=0
ok()      { printf '\033[32mOK\033[0m        %s\n' "$1"; }
atencao() { printf '\033[33mATENÇÃO\033[0m   %s: %s\n' "$1" "$2"; falhas=$((falhas + 1)); }
item()    { if eval "$2" >/dev/null 2>&1; then ok "$1"; else atencao "$1" "$3"; fi; }

item "WSL2"                        "grep -qi microsoft /proc/version"                     "rode no Ubuntu do WSL2 (aula 1.1)"
item "Projeto fora de /mnt/c"      "[[ \$PWD != /mnt/* ]]"                                "clone o projeto em ~/projetos (aula 1.2)"
item "Identidade do Git"           "git config user.name && git config user.email"        "git config --global user.name e user.email (aula 2.1)"
item "gh logado"                   "gh auth status"                                       "gh auth login (aula 2.1)"
item "Git usa o gh para o login"   "git config --get-regexp 'credential.*helper' | grep -q gh" "gh auth setup-git (aula 2.1)"
item "Node igual ao mise.toml"     "[ \"\$(node -v | cut -d. -f1)\" = \"v\$(grep -oE '[0-9]+' mise.toml | head -1)\" ]" "mise install (aula 2.2)"
item "Node fora do terminal"       "bash -c 'node -v'"                                    "ative o mise com --shims no ~/.bashrc (aula 2.2)"
item "claude doctor"               "claude doctor 2>&1 | grep -q 'No installation issues'" "rode claude doctor e siga a correção (aula 3.1)"
item "Sandbox disponível"          "command -v bwrap && command -v socat"                 "sudo apt-get install bubblewrap socat (aula 3.4)"
item "Deny para o .env"            "grep -q 'Read(./.env)' .claude/settings.json"        "regra de deny no .claude/settings.json (aula 3.4)"
item "Hook registrado"             "grep -q PreToolUse .claude/settings.json"             "hook no .claude/settings.json (aula 5.1)"
item "Skill do projeto"            "ls .claude/skills/*/SKILL.md"                         "skill em .claude/skills (aula 4.2)"
item "Servidor MCP do projeto"     "grep -q mcpServers .mcp.json"                         "claude mcp add --scope project (aula 5.2)"
item "npm test verde"              "npm test"                                             "rode npm test e veja o erro (aula 2.3)"
item "concurrency no CI"           "grep -q concurrency .github/workflows/*.yml"          "concurrency no workflow (aula 6.3)"

echo
if [ "$falhas" -eq 0 ]; then echo "Tudo em ordem."; else echo "$falhas item(ns) pedem atenção."; fi
