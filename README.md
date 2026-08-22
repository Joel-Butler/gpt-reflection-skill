# session-divergence-reflection

A portable Codex skill for conducting a blameless, evidence-based retrospective when a GPT, ChatGPT, Codex, or similar agent-assisted session diverges from its intended goal.

The skill is conversational and dependency-free. It analyses observable interaction history, instructions, outputs, tool results, and environment constraints; it does not claim access to hidden model reasoning.

Use it for session retrospectives, not general journaling, therapy, code review, debugging, prompt polishing, or conversation summarisation.

## Quick start: pasteable prompt

If installing a Skill is inconvenient, copy [`prompt.md`](prompt.md) and paste it into the session you want to review. It is self-contained and does not require the repository, a plugin, or any external integration. Paste it near the point where you recognise that the session has gone off course, or start a fresh session and include the relevant transcript or handoff context.

## Install as a local Codex skill

Keep the skill directory intact, with `SKILL.md` at its root. Copy or clone it into the Codex skills directory:

```bash
mkdir -p "${CODEX_HOME:-$HOME/.codex}/skills"
cp -R /path/to/gpt-reflection-skill "${CODEX_HOME:-$HOME/.codex}/skills/session-divergence-reflection"
```

If you cloned this repository, replace `/path/to/gpt-reflection-skill` with the local checkout path. Restart or refresh Codex if the skill does not appear immediately. The skill should then be available for automatic invocation when a request has retrospective intent. It can also be invoked explicitly as `session-divergence-reflection` when supported by the host.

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
