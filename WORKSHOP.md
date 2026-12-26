# Steam Workshop upload guide

This repository root is also the extension folder. It contains the source files, `content.xml`, and a prebuilt `ext_01.cat` / `ext_01.dat` for uploading.

## Prerequisites

- X4: Foundations is installed and owned on Steam.
- The Steam client is running and logged in.
- X Tools is installed. In this setup: `D:\SteamLibrary\steamapps\common\X Tools\WorkshopTool.exe`.
- Run the commands below from Windows PowerShell or Command Prompt.

## What gets uploaded

`WorkshopTool.exe` uploads the extension catalog, `content.xml`, the preview image given with `-preview`, and only a few other allowed file types (`.cat`, `.dat`, `.cur`, `.mkv`, `.txt`, `.pdf`). The README files, license, and images in this repository are not uploaded as mod content. The Workshop page description is read from the extension's `content.xml`.

## First upload

The repository already includes a prebuilt `ext_01.cat` / `ext_01.dat`. Run:

```powershell
cd "D:\SteamLibrary\steamapps\common\X Tools"
.\WorkshopTool.exe publishx4 -path "E:\Documents\GitHub\X4-claim-in-range" -preview "E:\Documents\GitHub\X4-claim-in-range\x4-claim-in-range_cover.jpg"
```

Notes:

- `-buildcat` is not needed while `ext_01.cat` and `ext_01.dat` exist. The tool only builds a catalog when none is present.
- The preview image must be JPG or PNG. The prepared `x4-claim-in-range_cover.jpg` is the intended cover.
- The tool modifies `content.xml` with the new Workshop ID and synchronization fields. Commit that change after the upload.
- New Workshop items are private by default. Open the item page after publishing, set visibility to Public, and add tags or extra screenshots there if wanted.
- The tool's full switch list is available with `WorkshopTool.exe help`.

## Rebuilding the catalog

If any extension source file changes, rebuild the catalog before uploading. The following command was tested and packages the same files as the included catalog:

```powershell
cd "D:\SteamLibrary\steamapps\common\X Tools"
.\XRCatTool.exe -in "E:\Documents\GitHub\X4-claim-in-range" -out "E:\Documents\GitHub\X4-claim-in-range\ext_01.cat" -include "^(aiscripts/|libraries/|md/|t/|ui/|ui\.xml$)"
```

This includes `aiscripts/`, `libraries/`, `md/`, `t/`, `ui/`, and `ui.xml`; it excludes `content.xml`, README files, the license, images, the upload guide, and the catalogs themselves.

## Updating an existing item

After changing the version and rebuilding `ext_01.cat` / `ext_01.dat`:

```powershell
cd "D:\SteamLibrary\steamapps\common\X Tools"
.\WorkshopTool.exe update -path "E:\Documents\GitHub\X4-claim-in-range" -changenote "Short description of the change" -namedesc up
```

Use `-namedesc up` when the title or description changed; it updates the text on the Workshop page from `content.xml`. Use `-minor` if the version number did not change. Remove `-namedesc up` for a normal update that only changes the package.

## Prepared Workshop description (English only)

The same English text is the root description in `content.xml`. It is repeated here for copy/paste or review:

```text
[b]Claim in Range[/b] adds a right-click map order that lets one ship automatically claim unmanned ships inside a selected area.

[b]Original idea[/b]
I grew tired of issuing claim orders one by one for the many ownerless Xenon ships left behind after battles. This mod lets a ship sweep an area and claim those ships for me.

[b]Features[/b]
[list]
[*][b]Claim in Range order[/b] - select one ship with a pilot and at least one marine, right-click empty space on the map and choose Claim in Range. The ship flies to the selected area, searches for claimable ownerless ships inside the radius and claims them one by one. Only one ship can be selected for the order.
[*][b]Move closer when needed[/b] - if a target is outside the ship's claim range (its radar range), the ship moves closer before launching the claim pod.
[*][b]Normal mode[/b] - waits for the current claim to finish before starting the next target. This is the default.
[*][b]Fast Claim mode[/b] - enable it in Extension Options. The ship sends claim pods to all targets without waiting for each claim to finish, and retries a failed pod after 1 minute. A pod counts as failed if it is lost, or if the target is still unowned after 10 minutes.
[*][b]Range[/b] - defaults to the ship's radar range and can be adjusted up to 350 km.
[*][b]Map marker[/b] - the area center can be dragged on the map like the vanilla Attack targets in range order.
[/list]
Each claim consumes one marine. The order ends when no claimable unmanned ships remain in the area.

[b]Requirements[/b]
[list]
[*]X4: Foundations 8.00 or newer (tested on 9.00; not tested on 8.00)
[*]SirNukes Mod Support APIs 1.95 or newer (workshop id 2042901274)
[/list]

[b]Compatibility[/b]
Tested on X4 9.00. A static review found no 9.00-only script commands or attributes; the 8.00 UI already uses the same claimability data and MapMenu internals used by this mod. 8.00 compatibility is expected, but it has not been runtime-tested because the author mainly plays 9.00. If a problem appears on 8.00, check the map-position drag hook first.

[b]Safe removal[/b]
This mod defines the custom order type ClaimInRange, which can be stored in saves. Before disabling or uninstalling the mod:
[list=1]
[*]Remove every current and queued Claim in Range order from every ship that used the mod.
[*]Make a backup save, save the game and reload once to confirm that no ship still references the mod. Wait for claim pods already in flight to finish if you want them to complete.
[*]Disable or unsubscribe from the mod.
[/list]

[b]Languages[/b]
English, German, French, Spanish, Italian, Portuguese (Brazil), Polish, Czech, Russian, Simplified Chinese, Traditional Chinese, Japanese, Korean. Simplified and Traditional Chinese are translated; all other supported languages use the English text so that no language shows missing-text markers. [i]Other languages fall back to English.[/i]

[b]License[/b]
MIT License. Author: EterTaIn9_. Created with the assistance of DeepSeek.
```
