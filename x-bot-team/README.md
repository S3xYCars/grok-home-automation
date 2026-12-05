# X bot team (content automation with Grok Bot agents)

A small team of Grok Bot agents that helps one person run an X (Twitter) account about
EVs, solar and home automation, **without ever posting on its own**. Agents research,
draft and schedule *proposals*; the account owner reads them and publishes by hand
(for example through `https://x.com/intent/post?text=...` links).

```
            ┌──────────────┐   relays the owner's literal words
  owner ◄──►│  Team lead   │──────────────────────────────┐
            └──────┬───────┘                              │
        asks / hands over                                 ▼
   ┌───────────────┼────────────────┬──────────────────────────┐
   ▼               ▼                ▼                          ▼
Social Media    Radar X       Content Researcher        Energy Manager
Manager         (replies)     (hooks & references)      (home data -> posts)
(original posts)
        └──────────── shared registry: x_shared/*.jsonl, style guide ────────────┘
```

| Folder | Contents |
|---|---|
| `agents/` | Role descriptions / prompt templates for each agent (reusable) |
| `skills/home-energy-getting-started/` | Onboarding skill for an energy-manager bot |
| `style-guide/x_style_guide.md` | The style guide all agents follow (language-agnostic version) |
| `hooks/hook_templates.md` | 20 reusable post-opening patterns with blanks to fill |
| `shared-registry/` | JSONL formats the agents use to avoid repeating topics and replies |
| `schedule/schedule_template.md` | How slots, batches and minimum gaps are defined |

## Principles

1. **Draft only.** No agent publishes. The owner publishes after approving the exact text.
2. **Approvals are literal.** When an agent needs a yes, the team lead relays the owner's
   exact words to it. "He said it was fine" from another agent is not an approval.
3. **Real facts only.** Agents may only state personal facts the owner confirmed
   (a short list in the team lead's memory). No invented anecdotes.
4. **Spacing and quiet hours.** At least 45 minutes between any two posts; nothing is
   scheduled in the owner's night hours.
5. **No repeats.** Shared logs stop two agents from proposing the same topic or replying
   to the same post.
6. **Secrets stay in the vault**, never in prompts, files or chat.

## Setting it up in Grok Bot

1. Create one agent per file in `agents/` and paste the "Prompt template" section as
   its instructions (replace everything in `<ANGLE_BRACKETS>`).
2. Give the agents a shared folder (e.g. `/workspace/x_shared/`) and copy
   `style-guide/`, `hooks/` and `shared-registry/` there.
3. Create the routines (schedules) described in each agent file. Start with them paused
   and run one by hand to check the output.
4. Connect the X integration (read-only is enough for research; posting stays manual).
