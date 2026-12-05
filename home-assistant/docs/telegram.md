# Telegram notifications

Home Assistant talks to Telegram through the official **Telegram bot** integration.
All automations in `packages/` send messages through a single script,
`script.notify_telegram`, so swapping Telegram for another notifier later means
editing one file.

## 1. Create the bot

1. In Telegram, open a chat with **@BotFather** and send `/newbot`.
2. Pick a name and a username (it must end in `bot`).
3. BotFather gives you an **API token**. Treat it like a password: it goes only in the
   Home Assistant UI (step 3), never in YAML, Git, screenshots or chat.

## 2. Get your chat id

Send any message to your new bot, then open
`https://api.telegram.org/bot<YOUR_TOKEN>/getUpdates` in a browser and read
`message.chat.id`. Do this on a private machine and do not paste the URL anywhere.
Group chats have negative ids. Anyone whose id is *not* in the allow-list cannot
talk to your bot.

## 3. Add the integration

Settings > Devices & services > Add integration > **Telegram bot**:

- Platform: *polling* is the simplest (no public URL needed); *webhooks* needs HTTPS.
- Paste the API token.
- Add the **allowed chat ids** (one entry per person who should receive/send messages).
  Adding several ids makes `telegram_bot.send_message` deliver to all of them.

## 4. Reference the config entry in `secrets.yaml`

```yaml
telegram_config_entry_id: "<your entry id>"
```

The entry id is shown in the integration's diagnostics / system information.

## Message tips

- Short, one fact per message, with an emoji for quick scanning.
- Rate-limit noisy alerts (see the 15-minute `delay` in `grid_import_too_high`).
- Alert on *state changes* (locked / unlocked), not on every poll.
