# Shared registry

Plain JSONL files in a shared folder (for example `/workspace/x_shared/`) that all agents
read and append to, so they don't repeat topics or replies.

| File | One line per | Fields |
|---|---|---|
| `ideas.jsonl` | idea/trend | `{date, bot, key_topic, angle, source_url, expires, concept: bool}` |
| `proposals_log.jsonl` | proposed post | `{date, slot, bot, key_topic, type, status}` |
| `replies.jsonl` | candidate reply | `{post_id, bot, date, status, topic}` |
| `ranking.md` | - | Current ranking of post formats (human-readable) |

## Rules

- Do not repeat a `key_topic` from the last 72 hours (except with new data, marked as a follow-up).
- Do not propose a `post_id` that is already in `replies.jsonl`.
- At most 1 "concept" post per slot.
- Never store tokens, cookies or personal data in these files.

See `examples/` for sample lines.
