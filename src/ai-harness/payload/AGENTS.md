# Agent instructions

**AI agents/models are not allowed to edit content of this part ('Agent instructions' and all its content and sub-headers)**

These rules apply to every AI/coding agent working in this workspace, including its nested repos.

This file is the only place to edit the rules. `CLAUDE.md`, `GEMINI.md`, `.github/copilot-instructions.md`, and similar tool-specific files only point here.

## Repos

In case of multi-repo repository commit hashes are only meaningful with the repo name.

## Conversation context file (mandatory)

Each conversation, chat or agentic, has exactly one context file: `.ai_context/<conversation title>.md` in the workspace root (the directory containing this file), even if you were started inside a nested repo or only work there. All context files go directly in that one folder: no subfolders, no other location. Create the folder if it is missing. Its purpose: a user attaches it to a new empty chat, and an agent with no history or memory can continue the work from it alone.

### Create or resume

Do this in your first turn, before other work:

1. If the user attached or named a context file, resume it: read it, check it against the current code and `git log`, and keep updating that same file. Do not create a second one.
2. Otherwise create a new file. Do not read or reuse other conversations' files unless the user asks.

**Name:** use the conversation's title exactly as the user sees it, replacing only characters illegal in filenames (`/ \ : * ? " < > |`) with `-`. In Claude Code, the title is the last `aiTitle` or `customTitle` in the session's `~/.claude/projects/<project>/<session-id>.jsonl`. If you cannot determine the title, generate a specific 3-7 word one yourself from the context available (request, attached files, code involved). Do not ask the user for it; just mention the filename you chose.

If the real title becomes known or changes later, rename the file; never leave a copy under the old name. If the name is already taken by a different conversation, append ` (2)`, ` (3)`, etc.

Subagents do not create context files; they report to the parent agent, which records the results.

### Update

Update the file before ending any turn that changed what a new agent would need to know, and during long agentic work after each milestone:

- research or debugging reached a conclusion, including a negative one
- code was added or changed, or a commit was made
- a build or test gave a meaningful result
- the user or the agent made a decision, or the requirements changed

Do not wait for the end of the session, which may be cut off at any time. If you are in a read-only mode, update as soon as writing is allowed.

### Content

Use this template, omitting empty sections:

```markdown
# <conversation title>
Updated: <YYYY-MM-DD>

## Goal
<what the user wants, plus constraints and acceptance criteria>

## State
<what works, what is in progress, what is broken or untested>

## Decisions
- <decision> (user|AI): <reason; rejected alternative if it might be retried>

## Findings
- <non-obvious fact, with file/symbol reference>

## Milestones
- <YYYY-MM-DD> <outcome>. Files: `<path>` (`<symbol>`). Commit: <repo>@<short hash> | uncommitted. Why: <brief reasoning>

## Next
- <next step, open question or blocker>
```

In case of multiple goals introduced within session - combine them within the same template.

### Keep it compact

- Rewrite in place; this is a snapshot, not a chat log. Remove or correct anything outdated, and merge old milestones once their details stop mattering.
- Aim for under 1000 words. Never drop goals, constraints, active decisions or open problems to meet that.
- Never paste code changes, diffs, full logs or file contents. Reference changed code by path and symbol (file, module, function, or whatever is usual for the language), with the commit's short hash. Quote only a decisive fragment, such as an error line, register value or command.
- Record brief reasons for decisions, not step-by-step reasoning.
- Skip what the code, git history or this file already makes obvious.
- Write for a reader who never saw the chat: no "as discussed above", no undefined shorthand.
- Never record secrets, credentials or personal data.

These rules do not change commits authorization that you may received before. When a commit is made, replace `uncommitted` in context file with commit's hash.
