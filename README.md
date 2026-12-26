# Claim in Range

**Language:** English | [中文](README_ZH.md)

![Claim in Range cover](x4-claim-in-range_cover.jpg)

An X4: Foundations mod by **EterTaIn9_** that adds a Claim in Range order to automatically claim unmanned ships in a selected area. Created with the assistance of **DeepSeek**.

## Original idea

I grew tired of issuing claim orders one by one for the many ownerless Xenon ships left behind after battles. This mod lets a ship sweep a chosen area and claim those ships for me.

## Features

- **Claim in Range order** — select one ship with a pilot and at least one marine, right-click empty space on the map, and choose **Claim in Range**. The ship flies to the selected area, searches for claimable ownerless ships inside the radius, and claims them in turn. Only one ship can be selected for this order.
- **Moves closer when needed** — if a target is outside the ship's claim range (its radar range), the ship moves closer before launching the claim pod.
- **Normal mode** — waits for the current claim to finish before starting the next target. This is the default.
- **Fast Claim mode** — the ship launches claim pods at all eligible targets without waiting for earlier claims to finish. A pod that is lost, or that still has not claimed its target after 10 minutes, is retried after 1 minute.
- **Adjustable range** — the radius defaults to the ship's radar range and can be set up to 350 km.
- **Draggable map marker** — the area centre can be moved on the map like the vanilla Attack targets in range order.
- **Clean finish** — the order ends when no claimable unmanned ships remain in the area.

Each claim consumes one marine. There is no way to claim without a marine: if none is available, the order fails with a "No marine" message. Fast mode obeys the same rule, so keep enough marines on the ship if you want retries.

![Claim in Range result](x4-claim-in-range_result.jpg)

## Requirements

- **X4: Foundations 8.00 or newer** — tested on **9.00**; not runtime-tested on 8.00 (see Compatibility).
- [SirNukes Mod Support APIs](https://steamcommunity.com/sharedfiles/filedetails/?id=2042901274) 1.95 or newer. The Extension Options toggle uses its `Simple_Menu_Options` API.

## Compatibility

- **X4 9.00:** tested in game and working.
- **X4 8.00:** expected to be compatible. A static review against the 8.00/9.00 script command data found no 9.00-only action, condition, or attribute in the mod. The 8.00 UI already uses the claimability data (`canbeclaimed`) and the MapMenu functions used by the drag hook. However, the author mainly plays 9.00, so **8.00 has not been runtime-tested**. If a problem appears on 8.00, inspect the map-position drag hook first.
- The mod depends on SirNukes Mod Support APIs 1.95, which itself declares compatibility back to X4 3.00.

## Installation

1. Install and enable [SirNukes Mod Support APIs](https://steamcommunity.com/sharedfiles/filedetails/?id=2042901274).
2. Copy this repository folder into `X4 Foundations/extensions/`.
3. Enable **Claim in Range** in the game's Extensions menu and restart if prompted.

## Usage

1. Select **one** ship that has a pilot and at least one marine.
2. Right-click empty space on the map and choose **Claim in Range**.
3. The order is queued. The ship flies to the area and starts claiming.
4. To change the radius, select the order and edit its radius parameter (1 km to 350 km).

The right-click action only appears when exactly one player ship is selected.

### Claim modes

Open **Settings → Extension Options → Claim in Range → Fast Claim mode**:

- **Off (default):** wait for the current claim to finish before starting the next target.
- **On:** launch claim pods at all targets without waiting for each claim to finish. If a pod is lost, or the target is still ownerless after 10 minutes, the target is retried after 1 minute.

Changing the option affects running Claim in Range orders on their next scan. Retries still consume marines.

## Safe removal

This mod defines the custom order type `ClaimInRange`, which can be stored in save games. Before disabling or uninstalling the mod:

1. Remove every current and queued **Claim in Range** order from every ship that used the mod.
2. Make a backup save, save the game, and reload once to confirm no ship still references the mod. If you want claim pods already in flight to finish, wait for them before saving.
3. Disable or unsubscribe from the mod.

## Languages

The mod ships with language files for every X4 language code present in the game files: English, German, French, Spanish, Italian, Portuguese (Brazil), Polish, Czech, Russian, Simplified Chinese, Traditional Chinese, Japanese, Korean, plus the additional language codes found in the game catalogs. Simplified and Traditional Chinese are translated; all other languages use the English text so that no language shows missing-text markers (for example `readtext...`). Unsupported or future languages fall back to English via `t/0001.xml`.

## License

MIT License — see [LICENSE](LICENSE).

## Development note

This mod was created with the assistance of **DeepSeek**. The original in-game design, testing, and release are by **EterTaIn9_**.

## Publishing to Steam Workshop (maintainer notes)

The repository root is also the extension folder. A prebuilt `ext_01.cat` / `ext_01.dat` is included for Workshop upload because `WorkshopTool.exe` only uploads `.cat`/`.dat` files, `content.xml`, and certain other allowed file types; README, images, and the license stay in the repository. See [WORKSHOP.md](WORKSHOP.md) for the upload guide and the English-only Workshop description.
