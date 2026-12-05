# Mac mini maintenance

Small, reversible scripts used to tidy a Mac mini that acts as a home server (it runs the
tools that talk to Home Assistant). The idea: **never delete, always move to a dated backup**.

| Script | What it does |
|---|---|
| `audit-launch-items.sh` | Read-only list of non-Apple launch agents/daemons |
| `disable-launch-items.sh` | Unloads the plists listed in a file and moves them to `~/.disabled_launch_items_<date>/` (dry run by default) |
| `restore-launch-items.sh` | Moves them back |
| `items.example.txt` | Format of the list file |

## Typical flow

```bash
./audit-launch-items.sh                          # 1. see what is there
cp items.example.txt items.txt && nano items.txt # 2. list ONLY what you reviewed
./disable-launch-items.sh items.txt              # 3. dry run
./disable-launch-items.sh items.txt --apply      # 4. do it (sudo)
./restore-launch-items.sh ~/.disabled_launch_items_YYYYMMDD --apply   # undo
```

## Safety

- Dry run is the default; `--apply` is explicit.
- Refuses anything outside the launch agent/daemon folders and anything named `com.apple.*`.
- Never overwrites an existing backup or an existing original.
- Review every item first: some helpers are needed by apps you still use.
- Reboot after changes and check that everything you rely on still starts.
