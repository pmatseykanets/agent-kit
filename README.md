# agent-kit

Skills and plugins for coding agents. Every plugin here has manifests for Claude Code, GitHub Copilot CLI and Codex.

## Plugins

| Plugin | Purpose |
|---|---|
| `clear-writing` | Sentence rules, AI tells and prose checks for text another person reads |
| `draft` | Skills that draft the texts of everyday engineering work, starting with commit messages |

## Install

Claude Code:

```
/plugin marketplace add pmatseykanets/agent-kit
/plugin install clear-writing@agent-kit
/plugin install draft@agent-kit
```

`draft` needs `clear-writing`, and Claude Code installs it with `draft` when it is missing.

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

`prose-check` needs `bash` and Python 3.9 or later, with no third-party packages. In Claude Code the plugin puts it on the PATH of the Bash tool, so a skill from any plugin can run `prose-check <file>`. `prose-check --commit -` checks a commit message from standard input.

### Names file

`prose-check` reports text that uses two names for one thing. It reads the name pairs from `.agents/prose-names` at the top of the repo you run it in. A linked worktree uses the file in its main checkout when it has none of its own. Each project keeps its own file. Without one, `prose-check` skips the name check.

Put one pair on each line: the names to use, then a tab, then the names to avoid. Separate several names on one side with `|`. Lines starting with `#` are comments. See [`examples/prose-names`](examples/prose-names).

### Reply rules

In Claude Code the plugin also adds four short rules to each session. They are for the replies the agent writes to you in chat: say what a label stands for, use no made-up names, say which file or check is meant, and do not write that data "names" something. The text is in [`plugins/clear-writing/hooks/reply-rules.md`](plugins/clear-writing/hooks/reply-rules.md).

A hook prints the rules when a session starts, after `/clear`, and after the context is compacted. Subagents do not get them. Set `CLEAR_WRITING_REPLY_RULES=0` in the environment to turn the rules off. The hook is tested in Claude Code only.

## draft

`/draft:commit` writes a commit message for the staged change and prints it. It does not commit unless you ask. The body says what the code did before, what it does now and, when it applies, how the change was checked. It leaves out lists of files and names that only the code has. The skill then runs `prose-check --commit` on the message.

The skill is tested in Claude Code only.

### Subject format

The subject is a plain sentence by default: `Retry a failed upload three times`. A repository that needs Conventional Commits gets them (`fix(upload): retry a failed upload three times`). The first of these decides:

1. `.agents/commit-style` at the top of the repository. It holds one word, `prose` or `conventional`. A linked worktree uses the file in its main checkout when it has none of its own.
2. A config file of a tool that parses commit subjects: commitlint, commitizen, semantic-release or release-please. The format is then Conventional Commits.
3. An instruction for the project that states a format, for example in `CLAUDE.md` or `AGENTS.md`.
4. Otherwise a plain sentence.

Earlier commits do not decide. `bash plugins/draft/skills/commit/scripts/commit-style` prints the result of steps 1 and 2 with its source.

## Layout

```
.claude-plugin/marketplace.json     Claude Code and Copilot CLI marketplace
.agents/plugins/marketplace.json    Codex marketplace
plugins/<plugin>/
  .claude-plugin/plugin.json        Claude Code and Copilot CLI manifest
  .codex-plugin/plugin.json         Codex manifest
  skills/<skill>/SKILL.md           Agent Skills format, shared by all three
  hooks/hooks.json                  Claude Code hooks, where a plugin has them
  bin/                              Commands for the Bash tool of Claude Code, where a plugin has them
```

## Releasing a plugin

Each plugin has its own version, in semver form, in its two manifests. Claude Code users receive a change only when that version goes up.

1. Change the files under `plugins/<plugin>/`.
2. Raise `version` in `.claude-plugin/plugin.json` and `.codex-plugin/plugin.json` to the same new value. Changes to test scripts alone (files whose name ends in `-test`) need no new version.
3. Push to `main`. CI fails when the two manifests disagree, or when plugin files changed and the version did not go up.
4. Tag the release: `claude plugin tag plugins/<plugin> --push`. It creates and pushes the tag `<plugin>--v<version>`.

Run `bash scripts/check-versions <commit>` to make the same check locally against an earlier commit.

## Tests

```
make test
```

## Measuring what the checks miss

The scripts in `bench/` measure clear-writing on sentences a person already objected to. They belong to no plugin and need the same `bash` and Python as `prose-check`.

The sentences come from your own work, so every file the scripts write is private. They write to `~/.local/share/agent-kit/bench` (or under `$XDG_DATA_HOME`) and refuse a directory inside this repository. Never commit their output.

1. Collect candidates. `bash bench/harvest chat ~/.claude/projects/<project>` reads Claude Code session files and keeps each message you typed that quotes the agent's own text. `bash bench/harvest tables <file>...` reads Markdown review tables that have a column for the text before and the text after.
2. Sort the candidates. Ask an agent: "Read `bench/classify-prompt.md` and follow it. Directory: `<the directory>`." It marks the quotes you could not follow or whose wording you objected to. Read its verdicts once and correct them.
3. `bash bench/escapes draft` writes `draft.md`: the confirmed catches mixed with before and after sentences from the tables.
4. Run the spoken check of clear-writing on `draft.md`. `draft` prints the line range of the catches and of the table sentences; launch each range with the profile its text was written for. Put the outputs of one run in one file. Three runs show how much two runs disagree.
5. `bash bench/escapes score <output>...` prints how many sentences of each kind `prose-check` and each spoken run flagged, and writes `report.md` with the catches no run flagged.

A check is useful when it flags the catches and the before sentences, and leaves the after sentences alone. Run the same steps after a change to the skill and compare the numbers.

## License

MIT. See [LICENSE](LICENSE) and each plugin's `THIRD_PARTY_NOTICES.md`.
