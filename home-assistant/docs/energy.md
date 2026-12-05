# Energy setup (reference)

The example in this repo was built around:

| Piece | Used for |
|---|---|
| Solar array, about 4.2 kWp | generation |
| Hybrid inverter with a ~15 kWh home battery (GoodWe + SEMS+ portal) | self-consumption, depth-of-discharge control |
| Energy meter on the grid connection (Shelly Pro EM) | real grid import/export, used for load balancing |
| One Tesla Wall Connector shared by two cars | EV charging |
| Heat-pump water heater, heat-pump A/C | flexible loads |
| Hourly electricity price integration (PVPC, Spain's regulated hourly tariff, via the ESIOS/PVPC integration in this example) | shifting the home battery — and, as a proposal, EV charging — to cheap hours |

## Lessons learned

1. **One boss only.** If the inverter vendor app has its own time-of-use schedule and
   Home Assistant also changes the battery mode, they fight. Disable one of them.
   Here Home Assistant is the only controller: one automation (`battery_management.yaml`)
   replaced six overlapping schedules (old ones were disabled, not deleted, to allow rollback).
2. **Write only on change.** Compare the target with the current value before calling a
   setter; it saves inverter writes, API calls and notification noise.
3. **Say what happened.** Notifications read like "Battery locked at 99 % (car charging)",
   not like entity dumps.
4. **Check the clock.** An inverter whose clock drifted for a year made its own
   statistics misleading.
5. **Name the sign convention.** Meters report import as negative or positive depending
   on the clamp direction; hide that in one template sensor (`sensor.grid_import_power`).
6. **Daily totals from some inverters are unreliable**: prefer HA's own integration of power
   (`sensor.pv_power`) when computing energy.

## Daily charging plan (agent routine, optional)

The Energy Manager agent (see `x-bot-team/agents/energy-manager.md`) can build tomorrow's
cheapest charging window from the published hourly prices. It only suggests; it never
changes a setting without an explicit yes.

## Cheap-hour home-battery grid charging (PVPC)

`packages/battery_grid_charge_pvpc.yaml` is a pair of automations plus input helpers
that charge the **home battery** from the grid when the hourly price is cheap. It is
not an EV charging scheduler: if a car starts charging on the wallbox, grid charging
of the battery stops so the two loads do not fight. EV current is handled by
`ev_load_balancing.yaml`. The Energy Manager agent can still *propose* an EV
charging window from the same prices; it never changes a setting without an explicit yes.

The example is built around **PVPC** (Spain's regulated hourly tariff) published by
the ESIOS / PVPC integration as `sensor.electricity_price` (EUR/kWh). Any other hourly
price sensor in the same unit can be used; only the entity id has to change.

Default helper values (change them to match your tariff and contracted power):

| Helper | Default | Role |
|---|---|---|
| `input_number.pvpc_grid_charge_price_limit` | 0.10 EUR/kWh | Start only while the price stays below this |
| `input_number.pvpc_grid_charge_max_import_start_w` | 1700 W | Do not start if the house is already importing more than this |
| `input_number.pvpc_grid_charge_max_import_stop_w` | 4400 W | Stop at once if import exceeds this |
| `input_number.pvpc_grid_charge_start_soc` | 90 % | Start only if the battery is below this |
| `input_number.pvpc_grid_charge_target_soc` | 95 % | Eco-charge target; also the stop-when-full threshold |
| `input_number.pvpc_grid_charge_cooldown_s` | 300 s | Wait after a stop before starting again (protects the inverter) |

The start automation waits 2 minutes with every condition true, sets
`number.inverter_eco_charge_soc` only when it is not already the target, and
selects `eco_charge` on `select.inverter_operating_mode` only when the inverter
is in `general`. The stop automation (restart mode, with a 1-minute safety poll)
returns the inverter to `general` if the price rises or goes unavailable, an EV
starts charging, import is too high, or the target SoC is reached. Option strings
(`general`, `eco_charge`) are those of the GoodWe integration used in the example;
rename them if yours differ.

It depends on `sensor.grid_import_power` from `ev_load_balancing.yaml` (positive
watts = importing).

## Dashboard

`dashboards/home_energy.yaml` is a full sections dashboard with views for overview,
solar and battery, grid and PVPC, two cars, water and climate, the front door, and
Starlink (link status, latency, throughput, power, diagnostics). Install the optional
Mushroom, ApexCharts, Power Flow Card Plus and card-mod cards, create a **new**
dashboard whose URL path is `home-energy`, and paste the file into the raw editor.
A shorter example without the Starlink / water / front-door views is in
`dashboards/overview_example.yaml`.

The dashboard does not include vehicle location trackers. Starlink cards show
connectivity and diagnostics only; they do not include GPS coordinates, account
ids or dish serials. `sensor.grid_power` is signed (negative = importing); see
lesson 5 above.
