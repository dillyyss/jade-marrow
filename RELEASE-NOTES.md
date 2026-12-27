# Jade for Marrow v0.0.51 development preview

Adds responsive plugin cards, original toggle and panel textures, expandable secondary options, grouped search and Always Use List Mode. Marrow 0.3.15 and private protocol v20 remain unchanged. In-world comparison is pending.

# Jade for Marrow v0.0.50 development preview

Adds hierarchical list search, upstream option ordering, translated slider labels, home button sizing and author credit styling. Requires Marrow 0.3.15. Private protocol v20 unchanged. In-world comparison pending.

# Jade for Marrow v0.0.49 development preview

Adds Ctrl+F search, typing to focus on mod and plugin pages, capped list widths, clipped title tooltips and plugin IDs on Shift. Requires Marrow 0.3.15 and matching protocol v20 peers for server features. Live comparison pending.

# Jade for Marrow v0.0.48 development preview

Adds filtered category navigation, original settings textures, localized profile prompts and Unicode-aware edit limits. Requires Marrow 0.3.15 and matching protocol v20 peers for server providers. In-world checks pending.

# Jade for Marrow v0.0.47 development preview

Adds four-enchantment previews, worn gear with up to three enchantments, pet armor durability narration, localized description search and clipping during tooltip resize. Matching private v20 peers are needed for server-dependent providers. Marrow 0.3.15 remains the minimum. In-world comparison pending.

# Jade for Marrow v0.0.46 development preview

Adds previews for damaged items with one vanilla enchantment. Restores durability indicators, avoids pickup pop on HUD icons, uses Jade's amount placement for target icons and preserves inventory name styling. Requires Marrow 0.3.15 and matching private v19 endpoints for server providers. Older peers retain local HUD information. In-world comparison pending.

# Jade for Marrow v0.0.45 development preview

Adds localized configuration help with current key labels, Shift-click reverse cycling, corrected mode order, Jade's on/off colors and localized theme styles. Text Background Opacity is saved per profile. Marrow 0.3.15 and private protocol v18 remain unchanged. Gameplay and screen comparison pending.

# Jade for Marrow v0.0.44 development preview

Inventory and shelf previews now support up to three vanilla enchantments per stack. Selected books follow vanilla tooltip order. Mixed components and larger enchantment sets remain unsupported. Requires Marrow 0.3.15 and matching private v18 endpoints for server features. Local HUD fallback remains available. In-world comparison pending.

# Jade for Marrow v0.0.43 development preview

Adds single vanilla enchantment previews and localized stored enchantment details for selected shelf books. Corrects the short camera ray cutoff. Requires Marrow 0.3.15 and matching v17 endpoints for server features. Vanilla servers retain the local HUD. Mixed component changes and multiple enchantments remain unsupported. In-world comparison is pending.

# Jade for Marrow v0.0.42 development preview

Adds personal Ender Chest previews and a one-time hint using the rebound overlay key. Requires Marrow 0.3.15 and matching private v16 peers for server features. Older and vanilla servers retain the local HUD. 170 automated tests passed. Startup checked. In-world verification remains pending.

# Jade for Marrow v0.0.41 development preview

Inventory and shelf previews now support stacks with a single damage or dyed color component. Grouping distinguishes different component values. Other patches still suppress the preview. Only typed scalar values cross the wire.

Requires Marrow 0.3.15 and matching private protocol v15 peers for server data. Vanilla and older servers retain local HUD functionality. 167 automated tests passed. Both builds retained nine controls. Windows startup checked. In-world verification remains open.

# Jade for Marrow v0.0.40 development preview

Adds paired chest inventory previews for normal, trapped and copper chests, including grouping across all 54 slots. The server checks both halves before returning data. Inventories with patched stacks remain unsupported.

Use Marrow 0.3.15 and matching private v14 peers. Older peers retain the local HUD. 163 tests passed and nine native controls survived both build paths. Windows startup checked. In-world comparisons remain pending.

# Jade for Marrow v0.0.39 development preview

Adds Display Fluids settings and the native Toggle Fluid control on Numpad 2. The Render capability reads camera pose and perspective. Water and lava use the SDK still texture and tint. Private v13 is unchanged. Requires Marrow 0.3.15.

160 automated tests passed. Direct and no-export builds retained nine native bindings. Windows startup checked. In-world tests, displaced-camera misses, full entity ray selection, biome tint and animated fluid icons remain open.

# Jade for Marrow v0.0.38 development preview

Requires Marrow 0.3.15. Install matching private protocol v13 builds for server data. Vanilla and older servers retain local HUD features.

Adds comparator output, trial cooldowns, zombie villager curing, waxed signs and copper golems, mannequin descriptions, pose labels and optional block properties. Updates Adventure tool restrictions and final mining progress.

158 automated tests passed. Both builds retained eight native bindings. Windows startup checked. In-world comparisons are pending. This is an unofficial development preview.

# Jade for Marrow v0.0.37 development preview

Mod Name on Item Tooltip now defaults on in Mod Settings. Ordinary item tooltips use Jade's blue italic label even when the target overlay is hidden. The HUD resolves runtime namespace display names for blocks, entities and dropped items. Item displays and falling blocks use the represented item or block. Registry lookup hashes the original bytes before decoding a match.

Creative-flagged tooltips are skipped because the SDK lacks the tab names and insertion index Jade uses for duplicate detection. Custom stack identity overrides, external mod callbacks, word-aware shortening, custom formatting, oversized registries and in-world comparisons remain open. Private protocol v12 is unchanged.

All 151 automated tests passed on Marrow 0.3.14 and Blood 0.0.23. Both builds retained eight native bindings. Startup passed on Windows.

# Jade for Marrow v0.0.36 development preview

Hoppers, brewing stands, crafters and decorated pots now support plain item previews with the existing Item Storage settings. A hopper can show its redstone lock alongside the inventory. Brewing fuel and time appear above the item rows. Component patches still suppress the whole inventory, including most potion stacks. The separate machine value can still appear.

A camouflaged single trapped chest keeps its real inventory identity. Active Toggle narration disables built-in camouflage as in Jade. Detection of external accessibility mods remains open.

Use matching private protocol v12 peers for server features. Vanilla and older peers retain the local overlay. All 145 automated tests passed. Startup passed on Windows. In-world comparisons are pending.

# Jade for Marrow v0.0.35 development preview

Show Details now requests the grouped plain inventory of a chiseled bookshelf or any of the 13 shelf materials. Release it to return to the selected front slot. Item Storage also supports 17 shulker box variants and eight single copper chest variants. The server verifies its own aim and the exact material before reading the bounded inventory. Matching private v11 peers are required.

Narration now covers visible inventory and furnace stacks, campfire items, storage notices, lectern titles, brewing fuel and time, dropped item lines and armor stand equipment. Named storage rows and lecterns use Jade's text height. Brewing icons use the small item inset.

Patched stacks suppress the entire group. Double containers, stored enchantments, custom item styling and exact speech for oversized tooltips remain open. No in-world results are claimed.

# Jade for Marrow v0.0.34 development preview

Numpad 5 now triggers Narrate Target. Choose Toggle or Press in Accessibility. Narrate Key Binds optionally announces overlay changes and profile selection. Speech uses the visible title, ordinary detail rows, health, armor, effects, coordinates, distance and mod name. Enable Minecraft system narration to hear it.

Marrow 0.3.14 limits speech to one message per second and 256 UTF-8 bytes. Oversized tooltips are skipped. Icon-only content, durability and specialized components remain incomplete. Press uses the next rendered frame with the same focus during the current tick. Audio, rebinding and in-world comparisons remain unverified.

All 132 tests passed on Marrow 0.3.14 and Blood 0.0.23. Both builds retained eight native bindings and the registry validator accepted both source layers. The installed standalone file matched the build. Prism reached atlas loading and closed normally. Private protocol v10 is unchanged.

# Jade for Marrow v0.0.33 development preview

Aiming at an occupied front slot on any of the 13 vanilla shelf materials or a chiseled bookshelf can now show the plain item's name and icon. The server checks its own view ray and reads only the matching slot. Holding Show Details suppresses the focused preview. Stacks with component patches, including stored enchantments, are omitted. Distance and relative coordinates now use the local player pose and eye height. Tooltip labels, highlighted timers, horse stats, block faces and equipment names use the original palette and formatting where available.

Use Marrow 0.3.14 and matching Jade private protocol v10 builds on both endpoints. Older and vanilla peers retain the local overlay. All 130 automated tests passed. Both build paths retained seven native bindings. Prism startup passed. In-world and multiplayer comparisons are pending.

# Jade for Marrow v0.0.32 development preview

Display Bosses now filters the wither, ender dragon and live c:bosses members from both the overlay and outgoing mob requests. Push Down Tooltip checks for overlap before resizing. Search combines translated titles and keyword lists. Slider units use the original translations. Accessibility recognizes both rooted creaking heart states and preserves ordinary apostrophes in French titles.

Tested with Minecraft 26.4.1, Marrow 0.3.14 and Blood 0.0.23. All 122 automated tests passed. Seven native bindings survived both build paths. Private protocol v9 is unchanged. Prism startup passed. In-world layout and custom HUD compatibility remain unverified.

# Jade for Marrow v0.0.31 development preview

Adds harvest tool icons, item and block display icons, falling block icons, villager professions, optional restock times, campfire cooking times, egg, scute and sniff timers, and visible vanilla mob effects. Requires Marrow 0.3.14. Use matching private protocol v9 builds for server features. Older and vanilla peers retain the local HUD. 115 automated tests passed. Adventure tool eligibility, component-bearing campfire items, nonvanilla effects and player effects remain unsupported. Live gameplay comparisons are pending.

# Jade for Marrow v0.0.30 development preview

Accessibility titles now cover nectar and anger for bees, powered withers, shearable copper golems and sheared sheep, mooshrooms, snow golems and bogged. Plain vanilla saddles use the mirrored slot and live eligibility tag. Dropped items distinguish custom, stack and type names. Armor stands strip legacy item colors. Long lines use the styled width before truncation. Install protocol v8 on both sides for server features. v7 and vanilla peers retain local HUD behavior. 105 automated tests passed on Marrow 0.3.13. Manual comparison pending.

# Jade for Marrow v0.0.29 development preview

Sulfur cubes show a small item icon and color-stripped name from the mirrored BODY slot. This works independently of the pet armor setting and requires no new server data. Requires Marrow 0.3.13. Protocol v7 is unchanged. 97 automated tests passed. In-world checks pending.

# Jade for Marrow v0.0.28 development preview

The tooltip now follows Jade’s 75 ms box resize, including changes mid-transition. Flip Position with Main Hand mirrors horizontal position and anchor in the HUD and position editor. Appearance and disappearance fades remain pending. Requires Marrow 0.3.13. Compatible with 0.0.27 on protocol v7. 96 tests passed. In-world checks are pending.

# Jade for Marrow v0.0.27 development preview

Requires Marrow 0.3.13. Matching v7 servers can show the inspecting player's name or a nearby visible player's name as an animal owner. Offline owners and rich text remain unsupported. Supported furnaces and single containers show plain custom titles only after access checks. Growth, breeding and brewing timers use the reported level tick rate and fall back to 20 TPS. Older peers retain the local HUD. All 93 automated tests passed. In-world comparisons remain pending.

# Jade for Marrow v0.0.26 development preview

Requires Marrow 0.3.13. Horse jump height and speed use base attributes. Hold Show Details for maxima. Matching protocol v6 servers provide growth, paused growth, breeding cooldowns and In Love status. Older servers retain the local HUD. Timers assume the standard 20 ticks per second. Llama strength and Allay duplication remain pending. 89 automated tests passed. In-world comparisons are pending.

# Jade for Marrow v0.0.25 development preview

See localized titles for the 51 vanilla paintings and artist names for the 46 that have authors. Registry Name and Special IDs can show the painting ID independently. Accessibility adds localized size labels for slimes, magma cubes and sulfur cubes. Custom painting metadata and in-world comparisons are pending. 84 automated tests passed.

# Jade for Marrow v0.0.24 development preview

Normal and glow item frames show the displayed item’s name. With accessibility enabled, supported vanilla mobs show their variant. Both features work from client data without server packets. Horse markings, custom variant IDs and rich text styling remain pending. 80 tests passed. In-world comparisons are pending.

# Jade for Marrow v0.0.23 development preview

Pet Armor shows the body slot icon and display name on eligible vanilla pets with a matching protocol v5 server. Show Damageable is the default. Choose Show All to include non-damageable equipment, or Off to hide the row. This preview uses mirrored equipment and plain names. Durability narration and live comparisons remain pending. 76 automated tests passed.

# Jade for Marrow v0.0.22 development preview

Vanilla jukebox tracks, lectern book names and player head owners require matching v5 peers. Older peers retain the local HUD. 73 automated tests passed. Visual checks remain pending.

# Jade for Marrow v0.0.21 development preview

Unofficial port of Jade by Snownee and contributors. Requires Marrow 0.3.12 on Minecraft 26.4.1.

- Enable Sign Content in the accessibility plugin to read the side of a sign facing you. Hold Show Details for line labels. The SDK supplies plain text.
- Keep HUD and position-preview items at their intended size when scaling the overlay.
- Save committed settings, overlay toggles and profile shortcuts immediately when the host permits it. Regular autosave remains available.
- Register all seven native bindings in the manifest. Standalone and community builds produce matching Controls definitions.

Protocol v4 is unchanged. 68 automated tests passed. In-world and multiplayer comparisons are pending.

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
