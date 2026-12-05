# Energy setup (reference)

The example in this repo was built around:

| Piece | Used for |
|---|---|
| Solar array, about 4.2 kWp | generation |
| Hybrid inverter with a ~15 kWh home battery (GoodWe + SEMS+ portal) | self-consumption, depth-of-discharge control |
| Energy meter on the grid connection (Shelly Pro EM) | real grid import/export, used for load balancing |
| One Tesla Wall Connector shared by two cars | EV charging |
| Heat-pump water heater, heat-pump A/C | flexible loads |
| Hourly electricity price integration | shifting loads to cheap hours |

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
