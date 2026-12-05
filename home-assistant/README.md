# Home Assistant part

Sanitised, English, reusable versions of the automations that run a solar + battery +
two-EV home. Everything is a **package**: copy the files you want into
`/config/packages/` and enable packages once in `configuration.yaml`:

```yaml
homeassistant:
  packages: !include_dir_named packages
```

| File | What it does |
|---|---|
| `packages/telegram_notifications.yaml` | `script.notify_telegram` + alerts (car plugged/unplugged, frost, high grid import) |
| `packages/battery_management.yaml` | Locks the home battery while an EV charges, frees it otherwise (depth-of-discharge control) |
| `packages/ev_load_balancing.yaml` | Lowers/raises the charging current of the car that is charging to stay under a grid-import limit |
| `packages/water_heater_solar_boost.yaml` | Midday boost set-point for a heat-pump water heater |
| `packages/integration_watchdogs.yaml` | Reloads integrations that stay unavailable and tells you |
| `packages/battery_grid_charge_pvpc.yaml` | Charges the home battery from the grid when the hourly price (PVPC in the example) is cheap; stops if an EV starts charging or import is too high |
| `dashboards/home_energy.yaml` | Full sections dashboard (solar, battery, grid, PVPC, cars, water, climate, front door, Starlink) |
| `dashboards/overview_example.yaml` | Shorter example sections dashboard (solar, battery, grid, cars) |
| `secrets.example.yaml` | Which secrets are needed (placeholders only) |
| `docs/` | Telegram, Tesla Fleet and energy notes |

## Before you use it

1. **Rename the entities.** Entity ids are placeholders (`sensor.energy_meter_power`,
   `number.inverter_depth_of_discharge`, `sensor.car_a_charging`, ...). Search and replace
   them with yours (Developer tools > States).
2. Copy `secrets.example.yaml` to `secrets.yaml` and fill it in. Never commit it.
3. Check the thresholds (grid limit, 5 A minimum, DoD values, PVPC price and import limits, water temperatures).
4. Try one package at a time. Set automations to run and watch the logbook before trusting them.
5. Back up your automations first (Settings > Automations > three dots, or a full HA backup).

These automations change real equipment (inverter, wallbox, water heater). Use at your own risk.
