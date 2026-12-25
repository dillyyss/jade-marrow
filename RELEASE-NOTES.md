# Jade for Marrow v0.0.20 — development preview

Unofficial, non-commercial adaptation of Jade by Snownee and contributors. Minecraft 26.4.1, Marrow SDK ^0.3.9. Built with Marrow 0.3.11 and Blood 0.0.23. Not a completed 1:1 port.

## Changes

- Add furnace, smoker and blast furnace slots and the original cooking arrow. Add grouped item previews for single chests, trapped single chests, barrels, dispensers and droppers. Component-bearing inventories, double chests and other targets remain unsupported.
- Add calibrated sculk input and accessibility labels for baby living entities and charged creepers. Localize profile save confirmation and preset display names.
- Require matching v4 peers for server data. Older v3 builds retain local HUD behavior.

- Add real server-supplied non-player living-mob health, maximum health, absorption and armor using the existing heart/armor renderer and settings. UUID, type, dimension, range, visibility, live entity flags, finite values, nonce and expiry checked. Creaking and armor stands excluded from the health component as upstream; existing armor stand equipment path retained. Players retain the existing client vitals path. No fabricated mob maximums on unmodded servers.
- Expand the previous hive request path to support locked hopper title, brewing stand fuel and clock/time row, and ordinary spawner title with actual entity type. Retain hive occupancy and local honey. All use original upstream translation keys and are profile-scoped, including the upstream required hopper rule. Brewing uses vanilla 20 TPS and vanilla bounds; custom timers, original rich colors and exact layout remain unverified. Spawner title is based on the type, not a custom-named display entity. Trial spawner and spawner minecart remain unported.
- Private wire revision 4. Update both endpoints for new server data; v0.0.18 and Java Jade do not interoperate. No new runtime capabilities, no arbitrary NBT, item component patches, owner UUID or raw network access.
- Preserve v0.0.18 native keybind hotfix, original assets, license, attribution and release scripts. Correct the custom row origin after debug/detail rows.

## Testing and distribution

66 tests passed including SimHost scenarios. In-game testing is pending. Prior v0.0.18 results do not validate this release. Run Build-Jade.ps1, test both client and server using VALIDATION.md, then prepare and publish a separate GitHub draft prerelease. Do not submit the registry draft until native keybind registration is supported in community CI. Existing v0.0.18 release stays immutable.
