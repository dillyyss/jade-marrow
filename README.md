<img src="docs/jade.png" width="88" align="right" alt="Jade">

# Jade for Marrow

Look at a block or mob to see its name, where it comes from and what it is doing. Check crop growth, inspect a brewing stand or watch items move through a furnace without opening its screen.

**Unofficial native Blood port of [Jade 26.4.3](https://github.com/Snownee/Jade/tree/c89c81074bc55a41ee8d31644d1f901c320d2f91) by Snownee and contributors.** Maintained by [dillyyss](https://github.com/dillyyss). Neither Snownee nor MarrowMC endorses this port.

| Minecraft | Marrow used for testing | Development build | License |
|---|---|---|---|
| 26.4.1 | 0.3.15 | 0.0.49 | [CC-BY-NC-SA-4.0](LICENSE) |

## What you can see

Aiming at an occupied front slot on any of the 13 vanilla shelf materials or a chiseled bookshelf can now show the selected item's name and icon. The server checks its own view ray and reads only the matching slot. Holding Show Details switches to the grouped inventory when Item Storage is enabled. Damage-only and dye-only stacks are supported. Stored enchantments follow vanilla tooltip order. Distance and relative coordinates now use the local player pose and eye height. Tooltip labels, highlighted timers, horse stats, block faces and equipment names use the original palette and formatting where available.

Display Fluids supports Any, None and Fallback using client shape clips. The Render permission reads camera position and perspective. Third-person misses and independent entity selection remain open. New inspection features include comparator output, trial spawner cooldown, zombie villager conversion time, waxed signs and copper golems, NPC descriptions, entity posture and optional block properties. Other features include harvest tool icons, item and block display icons, falling block icons, villager professions, optional restock times, campfire cooking times, egg, scute and sniff timers, and visible vanilla mob effects. Requires Marrow 0.3.15. Use matching private protocol v20 builds for server features. Older and vanilla peers retain the local HUD.

- **Blocks** · Crop maturity, honey, redstone states, note blocks and breaking progress.
- **Entities** · Player health and armor, item tooltips, armor stand equipment, horse jump height and speed, framed item names, sulfur cube contents, painting titles and artists, and accessibility labels for mob variants and cube sizes. Enable Sign Content to read the side of a sign facing you. Hold Show Details for numbered lines.
- **With a matching server** · Mob health, growth and breeding timers, pet armor, hive occupants, hopper locks, brewing timers, ordinary spawners, calibrated sculk input, furnace progress, basic storage previews, vanilla jukebox tracks, lectern book names and player head owners.
- **Inventory** · Mod Name on Item Tooltip adds the blue italic owner label to ordinary item tooltips.
- **Customization** · Seven bundled themes, four profiles, scale, position, Lite mode and localized settings.

This is a development preview. Storage previews support plain, enchantment-only (up to four), damage-only, damage plus up to three direct enchantments, and dye-only stacks in your own Ender Chest, single and double chests (including trapped and copper variants), shulker boxes, shelves, barrels, dispensers, droppers, hoppers, brewing stands, crafters and decorated pots. Furnace previews also support smokers and blast furnaces. A preview is omitted when any stack has unsupported components. [Provider checklist](SOURCE-AUDIT.md) · [Known differences](PARITY.md)

## Controls

| Default | Action |
|---|---|
| Numpad 5 | Narrate Target with Minecraft system narration enabled |
| Numpad 0 | Open settings |
| Numpad 1 | Toggle the overlay in Toggle mode. The first close shows the current shortcut in local chat. |
| Numpad 2 | Toggle Fluid between None and Any |
| Left Shift | Show details |
| Unbound | Select one of four profiles |

Rebind these in Minecraft Controls. See [configuration](CONFIGURATION.md) for profile settings and storage limits.

## Install

Check [GitHub Releases](https://github.com/dillyyss/jade-marrow/releases) for published builds. The [community registry entry](https://github.com/MarrowMC/registry/blob/main/mods/jade-marrow.json) includes [0.0.32](https://github.com/MarrowMC/registry/pull/190). The [live registry feed](https://marrowmc.com/registry/v1/mods/jade-marrow.json) shows which versions the launcher can see. If a Windows x86-64 release includes a standalone `.clot`, close Minecraft, verify the supplied SHA-256 checksum and mount that file once in your Marrow instance. The `.marrow` and assets ZIP are distribution layers.

The tooltip now follows Jade’s 75 ms box resize, including changes mid-transition. Flip Position with Main Hand mirrors horizontal position and anchor in the HUD and position editor. Appearance and disappearance fades remain pending.

Accessibility titles now cover nectar and anger for bees, powered withers, shearable copper golems and sheared sheep, mooshrooms, snow golems and bogged. Plain vanilla saddles use the mirrored slot and live eligibility tag. Dropped items distinguish custom, stack and type names. Armor stands strip legacy item colors.

Inventory and shelf previews now support up to four vanilla enchantments with no additional component changes. Stored books show the localized enchantment on the selected shelf slot. Damaged gear supports one, two or three direct enchantments with wear limits of 16383, 8191 and 2047 respectively. Four enchantments or multiple enchantments with wear require a single item per slot. Larger enchantment sets and other mixed patches remain unsupported.

Matching v20 servers can show the inspecting player's name or a nearby visible player's name as an animal owner. Offline owners and rich text remain unsupported. Supported furnaces and containers show plain custom titles only after access checks. Growth, breeding and brewing timers use the reported level tick rate and fall back to 20 TPS.

Install matching protocol v20 builds on both endpoints to enable server providers. Other servers get the local HUD only. Java Jade uses a different protocol. [Networking and privacy](NETWORKING.md)

## Build from source

With Marrow 0.3.15, its SDK and Blood 0.0.23 installed on Windows, run the following from this repository.

```powershell
powershell -ExecutionPolicy Bypass -File .\Build-Jade.ps1
```

The script tests, compiles and inspects `build/Jade-Marrow-0.0.49-MC26.4.1.clot`. The current build passed 197 automated tests, including Marrow simulations. In-world and multiplayer comparisons are pending. [Validation](VALIDATION.md) · [Registry and release process](RELEASE-GUIDE.md)

## Credits and licensing

Original Jade, logo, themes, sprites and translations by Snownee and contributors. This unofficial adaptation is non-commercial and ShareAlike under [CC-BY-NC-SA-4.0](LICENSE). See [attribution](NOTICE), [changes](RELEASE-NOTES.md) and [third-party notices](THIRD_PARTY_NOTICES.txt).
