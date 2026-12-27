# v0.0.51 settings

Plugin Settings uses cards at GUI widths of 472 pixels or more and three columns from 640 pixels. Mod Settings → Accessibility → Always Use List Mode overrides this per profile. Select the body of an expandable card to open its secondary settings. The switch changes the primary option. A search matching just one expandable group opens its secondary settings automatically. Save & Quit commits the draft. Cancel discards it.

# v0.0.50 settings

Searching Item Storage includes its five child settings. Searching Detailed Amount shows the parent and that child. Category matches reveal all visible entries in the category. The home screen measures both translated settings buttons and keeps the profile icon beside them.

# v0.0.49 settings

Ctrl+F focuses search. Typing letters, digits and keypad digits on the mod and plugin pages also focuses search. Use Ctrl+F on the profiles page to avoid taking input from a name field. Hold Shift over a plugin label to see its identifier.

# v0.0.48 settings

Click a visible category to scroll to its heading. Matching a settings heading reveals its rows. Search accepts 32 UTF-16 units and profile names accept 100. Use × to clear. Reset does not change native Controls bindings.

# v0.0.47 settings

Search matches all whitespace-separated words across localized titles, extra keywords and descriptions. Formatting codes are stripped. Case conversion covers the cased characters in bundled setting strings. Custom languages may need additional mappings. Reset Settings is not exposed. Existing permissions and Minecraft Controls are unchanged.

# v0.0.45 settings

Hover the setting name for its description or the value for choice-specific help. Show Overlay and Show Details follow the current Controls bindings. Shift-click cycles in reverse. Display Mode follows Hold, Toggle, Lite. Boss Bar Overlap follows No Operation, Hide Boss Bar, Hide Tooltip, Push Down Tooltip.

Text Background Opacity defaults to 0% and is staged, saved and copied with each profile. In the pinned Jade revision its only renderer reference is commented out in SimpleProgressStyle. It does not alter the overall tooltip background.

# v0.0.39 settings

Display Fluids (general.fluidMode) defaults to any. The three choices are none, any and fallback. Fallback retries only after a clean miss without fluids. Numpad 2 turns either enabled mode off and switches None to Any. This native control works while the overlay is hidden, follows the active profile and supports Narrate Keys.

# v0.0.38 settings

Block Properties (plugin.jade.block_properties) defaults off. Waxed State (plugin.minecraft.waxed), Zombie Villager Conversion (plugin.minecraft.zombie_villager) and NPC Description (plugin.jade_access.npc_description) default on. NPC descriptions and posture require accessibility. Trial cooldown follows Mob Spawner and comparator output follows Redstone. All four new switches participate in profiles and configuration editing.

# v0.0.37 settings

`general.itemModNameTooltip` defaults to true and follows the active profile. It is independent of Display Tooltip and the Mod Name overlay provider. The native tooltip hook skips hidden and creative-flagged contexts. Mod Settings stages the change until Save & Quit.

Item Storage controls all four new inventories. Redstone and Brewing Stand retain independent controls. Normal Amount or Detailed Amount of zero suppresses just the inventory for that mode. Active Toggle narration bypasses built-in camouflage. Press mode leaves camouflage unchanged.

`plugin.minecraft.shelf` defaults to true. The Shelf switch is profile-specific and independent of Item Storage. It requires matching private v12 peers. Show Details temporarily hides the selected slot and uses Item Storage with its Detailed Amount, sorting, name threshold and column settings. Set Detailed Amount to zero to suppress this request. The Shelf setting controls only the focused preview. A stack with component patches prevents the group from being sent.

# v0.0.32 settings

`general.displayBosses` defaults to true and follows the active profile. Turning it off hides the dragon, wither and members of the synced `c:bosses` entity type tag. Display Entities remains the master switch. Search accepts multiple words in any order, including localized keywords such as "chest" for Item Storage in English.

# v0.0.31 settings

All keys below are under `plugin.minecraft.` and follow the selected profile.

- `harvest_tool` and `harvest_tool.effective_tool` default on. `harvest_tool.new_line`, `harvest_tool.show_unbreakable` and `harvest_tool.creative` default off. The existing preset override still applies.
- `villager_profession`, `next_entity_drop` and `potion_effects` default on. `villager_restock` defaults off. `potion_effects.limit` defaults to 7 and accepts 1–99. Only the 41 vanilla types can be shown.
- Campfires follow Item Storage limits. Display and falling block icons follow the existing icon mode.

# v0.0.30 behavior

Enable `accessibility.enableAccessibilityPlugin` and `plugin.jade_access.entity` for the additional titles. Accessibility titles now cover nectar and anger for bees, powered withers, shearable copper golems and sheared sheep, mooshrooms, snow golems and bogged. Plain vanilla saddles use the mirrored slot and live eligibility tag. Dropped items distinguish custom, stack and type names. Armor stands strip legacy item colors. Server states require protocol v8.

# v0.0.29 additions

`plugin.minecraft.sulfur_cube` defaults to true per profile. Sulfur cubes show a small item icon and color-stripped name from the mirrored BODY slot. This works independently of the pet armor setting and requires no new server data.

# v0.0.28 additions

`overlay.animation` controls resize interpolation and defaults to true, except for the accessibility preset. `accessibility.flipMainHand` defaults to false and operates independently of accessibility detail rows. The tooltip now follows Jade’s 75 ms box resize, including changes mid-transition. Flip Position with Main Hand mirrors horizontal position and anchor in the HUD and position editor. Appearance and disappearance fades remain pending.

# v0.0.27 additions

`plugin.minecraft.animal_owner` defaults to true per profile. Matching v7 servers can show the inspecting player's name or a nearby visible player's name as an animal owner. Offline owners and rich text remain unsupported. Supported furnaces and single containers show plain custom titles only after access checks. Growth, breeding and brewing timers use the reported level tick rate and fall back to 20 TPS.

# v0.0.26 additions

`plugin.minecraft.mob_growth`, `plugin.minecraft.mob_breeding` and `plugin.minecraft.horse_stats` default to true per profile. Requires Marrow 0.3.13. Horse jump height and speed use base attributes. Hold Show Details for maxima. Matching protocol v6 servers provide growth, paused growth, breeding cooldowns and In Love status. Older servers retain the local HUD. Timers assume the standard 20 ticks per second. Llama strength and Allay duplication remain pending.

# v0.0.25 additions

`plugin.minecraft.painting` defaults to true per profile. The separate painting ID requires Registry Name and Special IDs. Cube sizes follow the existing accessibility plugin and entity details toggles.

# v0.0.24 additions

`plugin.minecraft.item_frame` and `plugin.jade_access.entity_variant` default to true per profile. Variants require accessibility. For missing translations, Special IDs displays the translation key until Show Details is held. Otherwise the serialized name appears with spaces.

# v0.0.23 additions

Pet Armor shows the body slot icon and display name on eligible vanilla pets with a matching protocol v5 server. Show Damageable is the default. Choose Show All to include non-damageable equipment, or Off to hide the row. The profile key `plugin.minecraft.pet_armor` accepts `show_damageable`, `show_all` or `off`.

# v0.0.22 additions

`plugin.minecraft.jukebox`, `plugin.minecraft.lectern` and `plugin.minecraft.player_head` default to true per profile. Vanilla jukebox tracks, lectern book names and player head owners require matching v5 peers.

# v0.0.21 additions

Sign Content (plugin.jade_access.sign) defaults to true inside the optional accessibility plugin. It is profile-scoped. Hold Show Details to label all four lines. If the selected side is unavailable the provider omits its rows.

# v0.0.20 additions

Furnace Contents and Item Storage default on. Normal Amount defaults to 9 and Detailed Amount to 54 (both 0–54). Holding Show Details selects Detailed Amount. Zero skips storage requests. The default Show Name Threshold of 5 switches to a grid at five distinct groups. Zero always shows names. Items per Line defaults to 9 (3–27). Sort by Count defaults off and uses stable descending counts when enabled. Each option is profile-scoped. Calibrated input uses Redstone Info. Baby and charged titles use Accessibility and Entity Details.

# v0.0.19 additions

Plugin Settings → Minecraft - Block: Brewing Stand (`plugin.minecraft.brewing_stand`, default true), Mob Spawner (`plugin.minecraft.mob_spawner`, default true). Locked hopper follows upstream Redstone Info or enabled Accessibility / Block Details setting; no invented separate switch. Mob vitals use existing Entity Health and Entity Armor settings and numeric thresholds. All new settings use the existing profile/draft/save paths. New server data requires private protocol v3 on both endpoints.

---

# Configuration — v0.0.11

Press **Numpad 0** in-game to open the configuration home screen. No setup is required: all defaults are embedded in the source. Numpad 1 toggles the overlay and saves the setting using the SDK's scoped `.Save` capability. As of v0.0.13 these controls use native registered Minecraft key mappings. Hold mode uses the same mapping. No commands or world writes are performed.

To enable optional providers, close Minecraft, open `.minecraft/config/jade_marrow.bcfg`, and edit or add the corresponding keys. If the file does not exist, copy `jade_marrow.example.bcfg` there first. Do not overwrite an existing config. The example uses flat keys; Marrow may rewrite these into equivalent grouped sections on save. Preserve existing entries and avoid duplicate keys.

- `plugin.jade.block_face = true`: append `(North)`, etc., to a block name.
- `plugin.jade.coordinates = true`: display X/Y/Z in Jade's three original dark-theme colors, for blocks and entities.
- `plugin.jade.coordinates.rel = true`: while holding Ctrl, subtract the block position containing the player's eye. Requires coordinates enabled.
- `plugin.jade.distance = true`: distance to the actual hit point, one optional decimal. When coordinates are enabled, append `[distance]`. Requires a mirrored player entity and eye height; the row is omitted when missing. Exact partial-tick interpolation and localized number formatting remain pending.
- `plugin.jade.registry_name = on`: registry ID after the title in gray. `off` is default. Advanced-tooltip mode and special IDs are not yet supported.
- `plugin.jade.mod_name = off`: hide mod name; `on` is default. `smaller` uses the original 0.75 text scale.
- `general.displayMode = hold_key`: hold Numpad 1 to show Jade. Default is `toggle`; Lite mode is not implemented.
- `general.displayTooltip = true`: master enable. If false, Numpad 1 in toggle mode restores the HUD.
- `general.bossBarOverlapMode = hide_tooltip`: suppress HUD while a boss bar exists. Default `push_down` moves overlapping tooltips below the visible vanilla boss bar rows before resize interpolation. `hide_boss_bar` uses the SDK suppression bit when an actual tooltip is drawn; restoration and timing need live testing.
- Existing provider switches are listed in the example. Turning off an armor-stand or crop provider may also affect icon treatment; this needs parity testing.

The configuration GUI is partially ported (see below). Profile handling, rebindable keys, all translations, and full overlay themes are still missing. Config file keys reflect original names where possible; this is a Marrow-specific file rather than a byte-compatible Jade Java config.

## v0.0.6: theme and position options

These keys keep the existing default dark appearance. Add only the keys you want to change to the existing configuration; do not reset earlier settings.

| Key | Default | Behavior |
|---|---|---|
| `overlay.activeTheme` | `jade:dark` | Built-in original theme ID: `jade:dark`, `jade:waila`, `jade:create`, `jade:top`, `jade:dark/slim`, `jade:waila/slim`, `jade:create/slim`. Use quotes for values containing colons. |
| `overlay.overlayPosX` | `0.5` | Horizontal screen fraction, left=0, right=1. |
| `overlay.overlayPosY` | `1.0` | Vertical position, top=1, bottom=0 (original Jade convention). |
| `overlay.overlayAnchorX` | `0.5` | Tooltip horizontal anchor, left=0, right=1. |
| `overlay.overlayAnchorY` | `0.0` | Tooltip vertical anchor, top=0, bottom=1. |
| `overlay.alpha` | `0.7` | Root background opacity only, 0–1. Nested debug box and text are not controlled by this value. |
| `overlay.iconMode` | `top` | `top`, `centered`, `hide`. Inline icons are not implemented. |
| `plugin.jade.block_states` | `false` | Optional nested debug box; actual block state properties and green/red boolean values. |
| `plugin.jade.mod_name` | `on` | `on`, `off`, `smaller` (75% scale). |

Example: place at bottom right with a slim Waila theme:

```bcfg
overlay.activeTheme = "jade:waila/slim"
overlay.overlayPosX = 1.0
overlay.overlayPosY = 0.0
overlay.overlayAnchorX = 1.0
overlay.overlayAnchorY = 1.0
```

The built-in themes use upstream unchanged PNGs and metadata. The saved format remains Marrow-specific; v0.0.7 adds a partial in-game GUI. Global overlay scale, auto-scale, smooth animations, exact boss-bar push-down geometry, inline mode, and custom resource-pack theme discovery remain pending. The optional debug state box is a source-level adaptation; compare nested margins and property order in-game.

## v0.0.7: in-game configuration

Press Numpad 0 (the upstream config default) in the world. Mod Settings and Plugin Settings use the upstream labels and basic home/options bounds, with scrollable lists and case-insensitive English label search. The supported general switches, display mode, built-in theme family/style, opacity slider, icon position and implemented provider switches can now be changed in-game. Save & Quit commits changes for the active page and returns to the home screen; Cancel discards them. Escape closes the local screen and abandons uncommitted drafts; unlike original Jade, it may not return to the parent screen because the host handles Escape. Done closes the home screen. The next opening starts a fresh draft from the persisted settings.

The GUI uses SDK `Ui.open_local_screen`, `sense`, `text_edit`, `scroll_offset`, `drag_axis` and scoped `Save` session keys. No new capabilities were added. Native Minecraft button textures, keyboard navigation parity, credit animations, profiles, preview/drag positioning, advanced search, nested options, translations and key rebinds are pending. Push-down mode is marked pending; no-op remains the actual behavior until rendered boss-bar bounds are available. Position/anchor options remain accessible through the file. GUI rendering, mouse capture and persistence still need live tests.

## v0.0.8: interactive position adjustment

Numpad 0 > Mod Settings > Overlay Position > Adjust... . Drag the grass-block preview, click one of the eight outer thirds of the screen to select its corresponding edge/corner, or move with the arrow keys (2 logical pixels; Shift = 20). Ctrl while dragging disables center snapping. Click the central third outside the preview to return, then Save & Quit to commit. Cancel or host Escape discards unsaved changes. Position and anchor are derived from the original Jade algorithm and stored with the other draft settings. The preview always uses the original grass-block fallback, not a live tooltip. Native cursor, click sounds, keyboard repeat, RTL and exact Escape navigation are not yet reproduced.


## v0.0.9: display scale

Numpad 0 > Mod Settings > Appearance > Display Scale. Select a value between 0.2x and 2x, then Save & Quit. The existing Overlay Position > Adjust... preview uses the staged scale before saving. Cancel discards the staged scale. Text, icons, background, debug box, armor/hearts, and breaking bar use the same transform. Menu controls retain ordinary GUI sizing.

| Key | Default | Meaning |
|---|---|---|
| `overlay.overlayScale` | `1.0` | Original Jade range 0.2–2.0. |
| `overlay.autoScaleThreshold` | `0.4` | Original viewport-height fraction, 0–1. Config-file only; original automatic scale calculation limits shrinking to half the configured scale. |

Test at 0.2x, 0.5x, 1x, 1.25x, 2x. Compare at equal GUI scale with upstream Jade. Use long dropped-item tooltips and the nested block-state panel to exercise automatic shrinking. Try all four corners and center anchors, drag in the preview, and verify persistence after restart. Small scales depend on the actual host glyph/item rendering behavior; this is not yet tested. Smooth show/hide and size morphing remain pending; no animation control is exposed until it actually works.

## v0.0.10 configuration profiles

Numpad 0 > paper icon (Configuration Profile Settings). Enable Profiles, rename any of the four slots, click Use and Save & Quit. #0 uses the existing unprefixed configuration; #1–3 use `profiles.<index>.<key>` in the same mod-scoped BCFG. Disabled profiles revert to #0. Name/selection changes are staged until Save & Quit; Cancel/Escape discard them. Save on an inactive slot copies the selected profile's settings to that slot after confirmation; Ctrl+Save skips confirmation, as upstream. This explicit copy persists even if the screen is subsequently canceled. Names are staged separately. Keybinds are not copied.

Original preset values are preserved, but #1 Accessibility Mode is partial (accessibility/list rendering, animation not yet implemented); #2 Minimalism is partial (Lite, Inline and harvest indicators not yet implemented). No invented substitutes for those render modes. #3 starts with normal defaults. The menu is not yet visually identical, and profile hotkeys are not implemented. Do not infer completed profile parity.

Test: set an obvious theme in #0; enable profiles, select #3, save, change theme and opacity, save, return to #0 and confirm original values; select #3 again and confirm its values. Rename a slot and cancel; verify name did not persist. Save into a different slot with confirmation, then verify settings after selecting it. Test Ctrl+Save, disabling profiles, restart persistence, and profile #1/#2 supported preset settings.

## v0.0.11 — Lite and In-line icon modes

- Original `WailaTickHandler` Lite rule: absolute priority greater than 5000 stays visible. Existing title, block-face, registry name, mod name and player health/armor remain; body information, block-state debugging, coordinates/distance, armor-stand equipment and item tooltip lines collapse. Left Shift (original default Show Details key) reveals them. The block breaking progress provider is a separate callback and is not collapsed.
- Added original 7x5 `details_arrow.png` and `SneakyDetails.Simple` breath envelope for suppressed nonempty provider rows. Clock phase uses SDK wall time at nominal 20 TPS, not the original GUI partial-tick clock; pause behavior/phase and exact theme rendering are unverified.
- `In-line` icon mode replaces the root icon with the original small item geometry (8px item; allocated font line height + 1; original -1 vertical offset). Only the title moves; other rows do not inherit the icon indent. Applies to existing block, item and armor-stand renderers. The grass-block fallback position preview has no inline item, matching the original fallback that calls Theme.modifyIcon directly rather than ObjectNameProvider. Other unported icon types are not invented. Existing Top/Centered/Hide and default Toggle remain unchanged.
- The Minimalism preset now consumes its saved Lite and In-line settings. Full Minimalism parity still depends on remaining providers, exact layout, animations and GUI behavior. Accessibility-specific settings and rebindable keys remain pending.
- Three new pure Blood test declarations, 26 total; no Blood compilation or Minecraft test was performed here.

## v0.0.12: Language

The existing HUD provider labels and supported configuration labels now follow Minecraft's selected language through `Assets.localize`; no new Jade-specific language setting is introduced. Missing translations use existing English fallbacks. Try German, Japanese or Simplified Chinese in Minecraft's Language menu, then check crop growth, lever state, note blocks and Numpad 0 settings. Return to English and compare the same HUD. Not all strings, formatting, text direction or narration are ported yet.


## v0.0.13: Native Controls bindings

Open Minecraft Options > Controls > Key Binds > Jade. The three functional original bindings are Open Config (Numpad 0), Show Overlay (Numpad 1), and Show Details (Left Shift). The four Use Profile bindings start unbound; set one in Controls and enable profiles from the Jade configuration home screen. A profile hotkey is ignored when profiles are disabled. Bindings are global rather than copied between profiles. Rebind/reset/unbind through Minecraft's normal UI; there is no raw-key fallback that would override an unbound mapping.

Current limitations: the native Controls category always contains the four profile entries, even while profiles are disabled; original Jade dynamically hides inactive mappings. Jade's own inline keybind editors and recipe/uses lookup are still pending. The manifest and local exporter now supply identical native Controls tables.

Numpad 5 now triggers Narrate Target. Choose Toggle or Press in Accessibility. Narrate Key Binds optionally announces overlay changes and profile selection. Speech uses the visible title, ordinary detail rows, health, armor, effects, coordinates, distance and mod name. Enable Minecraft system narration to hear it.

Marrow 0.3.14 limits speech to one message per second and 256 UTF-8 bytes. Oversized tooltips are skipped. Icon-only content, durability and specialized components remain incomplete. Press uses the next rendered frame with the same focus during the current tick. Audio, rebinding and in-world comparisons remain unverified.

The profile defaults are `accessibility.ttsMode = toggle`, `accessibility.enableTextToSpeech = false` and `accessibility.narrateKeys = false`. The first-use hint is shared across profiles.


## v0.0.14 — Accessibility block details

Numpad 0 > Mod Settings > Accessibility > Accessibility Plugin. Save & Quit. In Plugin Settings, Accessibility > Block Details controls these source-level providers. The default profile leaves the plugin disabled. Profile #1 enables it by default. Supported vanilla states decorate the existing title; amounts for sea pickles, candles, turtle eggs, cake bites, snow layers and water/powder-snow cauldron levels appear as original localized rows. With the plugin off, the old HUD path and layout are preserved. Lite mode collapses these body rows with other low-priority providers. Unsupported complex grammatical MessageFormat patterns are not substituted; exact provider ordering and appearance need live comparison. Sign contents, entity details, always-list and narration are not implemented.


## v0.0.15 — Accessibility body and held-item providers (partial)

- Ported `BlockDetailsBodyProvider`: vanilla redstone dot/connected directions, rail shape and facing labels. Uses original Jade localization and the SDK's block class name for exclusions; unknown class or invalid property is omitted. Redstone multi-direction ordering and class inheritance remain to be compared against 26.4.1; the implementation uses the vanilla Direction enum order for an EnumMap. This required provider is active whenever the accessibility plugin is enabled, even if the Block Details switch is off.
- Ported `HeldItemProvider`: actual mirrored main/off-hand stacks and hover names, under the original `jade_access:held_item` switch. The 0.3.7 mirror lacks an explicit LivingEntity flag; positive health is used conservatively to avoid displaying nonliving entities' stacks. Missing names/stacks are omitted. Rich hover-name styling and exact eligibility for dead/zero-health living entities remain pending.
- Ported the passenger-count portion of `EntityDetailsBodyProvider`: actual mirrored passengers, with `jade_access:entity` switch. Omit count if it fills the bounded 64-entry buffer (cannot prove complete). Entity pose, leash holder and leashed entities remain unsupported, and client-side passenger mirror completeness needs live verification. The new settings are saved, staged, profile-scoped and copied when overwriting a profile.
- Expanded the existing body row array from four to six, preserving default profile sizing. Provider ordering/spacing and translated list formatting require side-by-side testing. No new runtime capabilities or changed upstream assets. Three new test declarations (36 total); compile and Minecraft runtime not tested here.


## v0.0.17 — Focus delay, vital rendering, and special IDs

| Setting | Default | Allowed values / behavior |
|---|---|---|
| `general.displayDelay` | `0.0` | 0–2 seconds; GUI increments 0.1. Zero preserves immediate display. Positive delay requires continuous block/entity focus. |
| `plugin.minecraft.entity_health.max_for_render` | `40` | Integer 0–200; above threshold use numeric current/max health. |
| `plugin.minecraft.entity_armor.max_for_render` | `20` | Integer 0–200; above threshold use numeric armor. |
| `plugin.minecraft.entity_health.icons_per_line` | `10` | Integer 5–40; applies to both health and armor. |
| `plugin.minecraft.entity_health.show_fractions` | `false` | Show fractions in numeric health instead of rounding upwards. Locale-specific number formatting is still missing. |
| `plugin.jade.registry_name.special` | `false` | With Registry Name On, show the fluid registry ID for a block carrying fluid. Other special IDs remain pending. |

These settings participate in the existing GUI draft and profile copy/save system. Find Display Delay in Mod Settings and the provider options in Plugin Settings. Changes remain staged until saved. The existing default theme and zero-delay behavior are retained. Damage tracking currently applies only to supported mirrored player vitals; regular mob vitals and server absorption still require more SDK support. Focus timing uses HUD samples instead of Java Jade's exact tick collector and does not implement lingering overlays.


## v0.0.18 — Beehive provider

`plugin.minecraft.beehive = true` (original default). Numpad 0 → Plugin Settings → Minecraft - Block → Beehive. Persists independently in each profile. Honey level is available from the client on vanilla servers. Bee count requires matching v0.0.18 or compatible protocol v2 on the server; absent data is omitted rather than displayed as zero. Lite mode collapses both body rows. The public mod ID changed to `jade-marrow`; back up the old `jade_marrow` config and check the new host-generated config location before migrating settings.
