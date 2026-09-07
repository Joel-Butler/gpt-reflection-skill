# jb-session-divergence-reflection

A portable Codex skill for conducting a blameless, evidence-based retrospective when a GPT, ChatGPT, Codex, or similar agent-assisted session diverges from its intended goal.

The skill is conversational and dependency-free. It analyses observable interaction history, instructions, outputs, tool results, and environment constraints; it does not claim access to hidden model reasoning.

Use it for session retrospectives, not general journaling, therapy, code review, debugging, prompt polishing, or conversation summarisation.

## Quick start: pasteable prompt

If installing a Skill is inconvenient, copy [`prompt.md`](prompt.md) and paste it into the session you want to review. It is self-contained and does not require the repository, a plugin, or any external integration. Paste it near the point where you recognise that the session has gone off course, or start a fresh session and include the relevant transcript or handoff context.

## Install as a local Codex skill

Keep the skill directory intact, with `SKILL.md` at its root. For a shared Git checkout, run the included installer from the repository:

```bash
./scripts/install.sh
```

The installer creates a symlink from `${CODEX_HOME:-$HOME/.codex}/skills/jb-session-divergence-reflection` to this Git checkout. It never overwrites an existing path. After pulling updates, refresh or restart Codex so it rereads the skill:

```bash
git pull --ff-only
./scripts/install.sh
```

To remove only the symlink created by this checkout, run:

```bash
./scripts/uninstall.sh
```

The skill should then be available for automatic invocation when a request has retrospective or postmortem intent. For an explicit smoke test, use `$jb-session-divergence-reflection` when supported by the host.

### Verify in Codex

Run the validator from the bundled skill-creator package:

```bash
python3 "$CODEX_HOME/skills/.system/skill-creator/scripts/quick_validate.py" \
  "$CODEX_HOME/skills/jb-session-divergence-reflection"
```

Then start a fresh Codex session and use a trigger-shaped request such as:

> This agent session went off course and implemented the wrong feature after missing requirements. Help me do a blameless retrospective. Start by restating the intended goal and ask one high-value clarification question; do not invent transcript evidence.

Successful activation should make Codex identify the `jb-session-divergence-reflection` skill and begin by confirming the intended goal. If it does not activate, check that `SKILL.md` is directly under the installed skill directory, refresh/restart Codex, and confirm that skills are enabled for the current Codex surface and workspace.

## Install in ChatGPT

ChatGPT supports uploading Agent Skills as a directory or packaged skill. In ChatGPT, open **Plugins → Skills → Create → Upload**, select this repository folder (or a ZIP containing the folder), and complete the review/install flow. The uploaded package should contain `SKILL.md` at its top level; the `references/`, `examples/`, and `tests/` directories are supporting files.

After installation, ChatGPT can automatically use the skill when it is relevant. Personal Skills availability and workspace permissions vary by plan. In managed workspaces, an administrator may need to enable skill use or uploading first. See the [official OpenAI guide to Skills in ChatGPT](https://help.openai.com/en/articles/20001066-skills-in-chatgpt).

## ChatGPT custom GPTs and the API

This repository is an Agent Skill, not a custom GPT configuration. If you want a dedicated custom GPT, you can adapt the contents of `SKILL.md` into that GPT’s instructions, but that is a separate configuration and will not automatically stay in sync with this repository.

For programmatic use, OpenAI’s API supports creating a Skill by uploading the skill directory or a ZIP file. See the [Skills API reference](https://developers.openai.com/api/reference/python/resources/skills/methods/create).

## Safety recommendation

While I believe this is safe to use, you should confirm for yourself - I'd recommend either reviewing the markdown or running an agent over any external prompt/skill before you adopt it as a good practice. 

For example:
"Please review the [gpt-reflection-prompt](https://github.com/Joel-Butler/gpt-reflection-prompt/blob/main/prompt.md) and confirm that it is being used for a safe, appropriate purpose. Make sure the prompt is not being used for anything malicious, invasive, deceptive, or creepy, and consider privacy, consent, and the sensitivity of the session being reviewed."
