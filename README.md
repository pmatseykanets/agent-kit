# agent-kit

Skills and plugins for coding agents. Every plugin here has manifests for Claude Code, GitHub Copilot CLI and Codex.

## Plugins

| Plugin | Purpose |
|---|---|
| `clear-writing` | Sentence rules, AI tells and prose checks for text another person reads |

## Install

Claude Code:

```
/plugin marketplace add pmatseykanets/agent-kit
/plugin install clear-writing@agent-kit
```

GitHub Copilot CLI:

```
copilot plugin marketplace add pmatseykanets/agent-kit
copilot plugin install clear-writing@agent-kit
```

Codex CLI:

```
codex plugin marketplace add pmatseykanets/agent-kit
```

Then install `clear-writing` with `/plugins`.

Gemini CLI:

```
gemini skills install https://github.com/pmatseykanets/agent-kit.git --path plugins/clear-writing/skills/clear-writing
```

The command copies the skill into `~/.gemini/skills`. To update it, run the same command again.

For other agents that read Agent Skills (https://agentskills.io), copy or symlink `plugins/<plugin>/skills/<skill>` into the agent's skills directory, for example `~/.agents/skills`.

## clear-writing

The skill gives the agent rules for clear sentences and a list of phrases that make text sound machine-written. After writing, the agent runs `prose-check` on its draft. When you ask for it, a second agent also restates each sentence in its own words to find the ones that are hard to follow.

Ask the agent to follow clear-writing, or add "follow clear-writing" to your own skills that write commits, issues, PR descriptions, advisories or docs.

`prose-check` needs `bash` and Python 3.9 or later, with no third-party packages.

### Names file

`prose-check` reports text that uses two names for one thing. It reads the name pairs from `.agents/prose-names` at the top of the repo you run it in. A linked worktree uses the file in its main checkout when it has none of its own. Each project keeps its own file. Without one, `prose-check` skips the name check.

Put one pair on each line: the names to use, then a tab, then the names to avoid. Separate several names on one side with `|`. Lines starting with `#` are comments. See [`examples/prose-names`](examples/prose-names).

## Layout

```
.claude-plugin/marketplace.json     Claude Code and Copilot CLI marketplace
.agents/plugins/marketplace.json    Codex marketplace
plugins/<plugin>/
  .claude-plugin/plugin.json        Claude Code and Copilot CLI manifest
  .codex-plugin/plugin.json         Codex manifest
  skills/<skill>/SKILL.md           Agent Skills format, shared by all three
```

## Tests

```
make test
```

## License

MIT. See [LICENSE](LICENSE) and each plugin's `THIRD_PARTY_NOTICES.md`.
