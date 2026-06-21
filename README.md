# caveman-grok 🪨

Caveman mode for [Grok Build](https://x.ai/news/grok-build-cli) (xAI's coding CLI): same technical quality, **~60–65% fewer output tokens** in full mode. Smart caveman speak prose, code stay normal — plus terse commits, code review, file shrinking, and persistent memory in your Obsidian vault.

Ported from [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman), enhanced with BANNED patterns + pre-response filter and an Obsidian memory skill.

> **User:** Why is my React component re-rendering?
>
> **Caveman:** New object ref each render. Inline object prop = new ref = re-render. Use `useMemo`.

## What you get

| Piece | Path | What it does |
|-------|------|--------------|
| Skill | `skills/caveman-compress/SKILL.md` | Compression rules, 3 intensities (lite / full / ultra). Shows as `/caveman-compress` |
| Skill | `skills/caveman-commit/SKILL.md` | Terse Conventional Commits from staged diff. `/caveman-commit` |
| Skill | `skills/caveman-review/SKILL.md` | One-line-per-finding code review. `/caveman-review` |
| Skill | `skills/caveman-shrink/SKILL.md` | Compress a memory file on disk to save **input** tokens. `/caveman-shrink <file>` |
| Skill | `skills/caveman-memory/SKILL.md` | Persistent project memory in your Obsidian vault. `/caveman-memory save\|recall\|forget` |
| Agent | `agents/caveman.md` | Subagent that reports in caveman prose |
| Agent | `agents/caveman-reviewer.md` | Read-only review subagent (never edits) |
| Instructions | `AGENTS.md` | Global caveman + memory instruction Grok loads automatically |

In Grok, every user-invocable skill also appears as a slash command `/<skill-name>`.

## Install

Manual copy into `~/.grok` (idempotent — re-run anytime):

```bash
git clone https://github.com/liusc45/caveman-grok-.git /tmp/caveman-grok && bash /tmp/caveman-grok/install.sh
```

Or as a plugin — Grok reads the Claude/Grok plugin format natively. In Grok run `/plugins` and add this repo as a marketplace source.

Grok also auto-discovers skills from `~/.claude/` and `~/.agents/`, so a Claude Code or AGENTS.md install works too.

## Use

```
/caveman-compress ultra      # maximum grunt, this session
/caveman-compress lite       # professional, no fluff
/caveman-compress off        # normal mode
/caveman-commit              # commit message from staged changes
/caveman-review              # review uncommitted diff (bugs + over-engineering)
/caveman-shrink AGENTS.md    # compress a memory file in place (saves input tokens)
/caveman-memory recall       # what caveman remembers about this project
```

You can also just say *"caveman mode"*, *"less tokens"*, or *"modo cavernícola"* — the skill triggers on those.

## Intensities

| Level | Target | What changes |
|-------|--------|-------------|
| **lite** | ~25% | No filler/hedging. Keep articles + full sentences. Professional but tight |
| **full** (default) | ~60–65% | Drop articles, fragments OK, short synonyms. Answer first, 1-line bullets, zero padding |
| **ultra** | ~80% | All full rules + prose abbreviations, strip conjunctions, arrows `X → Y`, one word when enough |

## Memory (Obsidian)

Caveman saves decisions, gotchas, file locations and working commands as markdown notes in your Obsidian vault, and recalls them at the start of new work.

- Vault: `$CAVEMAN_VAULT`, fallback `~/Documents/Obsidian Vault`
- Notes: `caveman-memory/projects/<repo-name>.md`, written in caveman-speak so recall is cheap
- Writes only inside `caveman-memory/` — never touches your other notes

Override the vault path:

```bash
export CAVEMAN_VAULT="$HOME/path/to/vault"
```

## Boundaries

Caveman applies to prose only. Code, git commits, PR descriptions and file contents stay normal. Error messages quoted exact. Auto-clarity: normal prose for security warnings, architecture decisions, onboarding.

## See also

- [caveman-opencode](https://github.com/liusc45/caveman-opencode) — same thing for opencode
- [caveman-claude](https://github.com/liusc45/caveman-claude) — same thing for Claude Code
- [caveman](https://github.com/JuliusBrussee/caveman) — the original standalone CLI

## License

MIT. Compression rules from [caveman](https://github.com/JuliusBrussee/caveman) by Julius Brussee (MIT).
