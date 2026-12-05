# Tesla Fleet integration (cars + wallbox)

## What is used

- **Tesla Fleet** (official Home Assistant integration, HA 2024.8+): talks to your cars
  through Tesla's official Fleet API. It gives you entities such as battery level,
  charging state, a charge-limit number and a **charge-current number** (`number.<car>_charge_current`).
- **Tesla Wall Connector** (official, local): vehicle connected, contactor closed,
  status, power, grid voltage. Local, free, no cloud calls.
- An energy meter on the grid connection (e.g. a Shelly Pro EM) for real grid import.

## Setting up Tesla Fleet

Follow the official integration page in the Home Assistant docs for the current steps.
In outline:

1. Create an application on **developer.tesla.com** (personal use).
2. Host your **public key** at
   `https://<YOUR-DOMAIN>/.well-known/appspecific/com.tesla.3p.public-key.pem`.
   Use a domain you control; the private key never leaves your machine.
3. Add the integration in HA and authorise with your Tesla account (OAuth).
4. Pair the virtual key to each car from the car's own app/screen when asked.

Keep the application's client id/secret, tokens and private key out of Git
(`.gitignore` already blocks `*.pem`, `*.key` and `token*.txt`).

## Be kind to the API budget

Fleet API calls are metered by category: **commands** (e.g. `set_charging_amps`),
**data** requests, **wake-ups** and **streaming signals**. Personal accounts get a monthly
credit, and you can see usage in the Tesla Developer dashboard. Rules of thumb used in
`packages/ev_load_balancing.yaml`:

- Never re-send the same value (compare with the current state first).
- Use a hysteresis: lower quickly when over the limit, raise slowly (every 2 min) and
  only when there is clear headroom.
- Add a cool-down after each change.
- Do not wake sleeping cars just to read state.
- Prefer the local Wall Connector entities for "is a car charging?" logic.
- Keep an eye on the dashboard for a week after enabling new automations, then tune.
