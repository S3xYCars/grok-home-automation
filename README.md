# grok-home-automation

A home + content automation setup built with **[Grok Bot](https://grok.com)** agents and
**Home Assistant**: a solar + battery + two-EV house that looks after itself, and a small team
of AI agents that drafts (never posts) content about it.

> Everything here is sanitised: entity ids, names, secrets and ids are placeholders.
> Replace the `<ANGLE_BRACKETS>` and entity names with your own.

## What's inside

| Part | Folder | What you get |
|---|---|---|
| 1. Home automation | [`home-assistant/`](home-assistant/) | Telegram notifications, Tesla Fleet integration notes, battery depth-of-discharge manager, EV load balancing, cheap-hour home-battery grid charging (PVPC), water-heater boost, integration watchdogs, full energy dashboard (including Starlink) |
| 2. X bot team | [`x-bot-team/`](x-bot-team/) | Reusable agent prompts (team lead, social media manager, reply radar, content researcher, energy manager), style guide, hook templates, shared registry formats, schedule template |
| 3. Mac mini maintenance | [`mac-mini-maintenance/`](mac-mini-maintenance/) | Reversible scripts to audit and disable third-party launch items on a home-server Mac |

```
grok-home-automation/
├── README.md  LICENSE  .gitignore
├── home-assistant/
│   ├── packages/        # telegram, battery, ev_load_balancing, pvpc grid-charge, water_heater, watchdogs
│   ├── dashboards/      # home_energy.yaml (full) and overview_example.yaml
│   ├── docs/            # telegram.md, tesla-fleet.md, energy.md
│   └── secrets.example.yaml
├── x-bot-team/
│   ├── agents/          # one prompt template per agent
│   ├── skills/          # home-energy onboarding skill
│   ├── style-guide/  hooks/  shared-registry/  schedule/
└── mac-mini-maintenance/
```

## The idea

- **Home Assistant** is the single controller of the home battery and the EV charging
  current. Agents never touch it without an explicit yes; they propose, back up, then apply.
- **Grok Bot agents** each have one narrow job and talk through a shared folder.
  They research, draft and schedule *proposals*; **a human publishes**.
- **Telegram** is the alert channel: the house tells you what it did ("Battery locked at 99 %
  (car charging)").

## Setup guide

### Home Assistant
1. Install Home Assistant (any install type) and these integrations as needed: your inverter
   (e.g. GoodWe), Shelly (energy meter), Tesla Fleet, Tesla Wall Connector, Telegram bot,
   and an hourly price integration (in this example, PVPC via the ESIOS/PVPC integration).
2. Copy the files you want from `home-assistant/packages/` to `/config/packages/` and add
   `homeassistant: packages: !include_dir_named packages` to `configuration.yaml`.
3. Copy `secrets.example.yaml` → `secrets.yaml`, fill it in (never commit it).
4. Rename the placeholder entities to yours, reload, and test one package at a time.
5. Set up Telegram (`docs/telegram.md`) and the Tesla Fleet app (`docs/tesla-fleet.md`).

### Grok Bot agents
1. Create one agent per file in `x-bot-team/agents/` and paste its *Prompt template*.
2. Create a shared folder for the style guide, hook templates and registry files.
3. Create the routines described in each agent file, paused at first; run each once by hand.
4. Keep publishing manual: the agents only deliver drafts and intent links.

### Mac mini (optional)
Follow `mac-mini-maintenance/README.md` (audit → dry run → apply → restore if needed).

## Safety notes

- The automations change real equipment (inverter, wallbox, water heater). Test carefully.
- Keep tokens, API keys, private keys and chat ids out of Git. `.gitignore` blocks the usual files.
- Telegram bot tokens and chat ids are entered in the Home Assistant UI, not in YAML.
- Agents must only use facts the owner confirmed; do not let them invent personal details.

## License

MIT, see [LICENSE](LICENSE).
