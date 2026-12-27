# v0.0.51 parity status — private protocol v20

Standalone implementation estimate is about 83% (66.25 of 80 points, previously 65). Keep the prior weights, exclude testing and other-mod dependencies, and count independent extension work. This is a planning estimate. Provider coverage remains 56/63 including partials.

| Settings work | Credit added | Open differences |
| --- | ---: | --- |
| Responsive plugin grid, list override, option icons and toggles | 0.75 | Exact vanilla widgets, styled titles, focus paths, client item metadata verification |
| Secondary popup, single-result expansion and timing | 0.50 | Keyboard control, sounds, exact clipping and live transitions |

Settings and accessibility now have 12.25/15 estimated points. Providers 34/40, HUD 11/15 and infrastructure 9/10 are unchanged.

# v0.0.50 parity status — private protocol v20

Current standalone implementation estimate is about 81% (65/80). Exclude testing, live acceptance and features requiring another mod. Retain independent integration interfaces in the implementation scope. Provider coverage remains 56/63 including partials.

| Area | Estimated points |
| --- | ---: |
| Providers and data fidelity | 34/40 |
| HUD and targeting | 11/15 |
| Settings, controls, localization and accessibility | 11/15 |
| Networking, infrastructure and independent extension support | 9/10 |

These are approximate judgments, not measured parity. The earlier scoring model below is historical. Search hierarchy and screen layout improved without closing a whole category.

# v0.0.49 parity status — private protocol v20

Estimated overall progress is about 65/100. This is a planning estimate using judgment for partial work. The weights are not upstream metrics.

| Area | Estimated points | Remaining work |
| --- | ---: | --- |
| Providers and data fidelity | 34/40 | 56 of 63 have some code. Seven absent, others partial including item components and inventory grouping. |
| HUD and targeting | 11/15 | Frame timing, fade, liquid picking and layout comparisons. |
| Settings, controls, localization and accessibility | 11/15 | Card groups, secondary popups, focus traversal, styled text, native reset and narration. |
| Networking, build and automated checks | 9/10 | Additional permission and invalidation regression cases as providers land. |
| External integrations | 0/5 | Marrow JEI and provider interoperability. |
| Live acceptance | 0/15 | Full upstream comparison in-world and multiplayer, including server fallback and permission changes. Startup alone receives no credit. |

The first four scores are estimates of implementation maturity. Revisit them against the source audit and recorded comparisons before claiming completion.

# v0.0.48 parity status — private protocol v20

Filtered category navigation and search field rendering added. Provider coverage remains 56/63 including partials. Card layout, focus traversal, native key reset and in-world comparisons remain open.

# v0.0.47 parity status — private protocol v20

56/63 providers including partials. Worn gear supports two or three enchantments in addition to one. Undamaged single items support four. Pet armor speaks remaining durability. Search includes localized descriptions. HUD content is clipped to the resizing box. No live parity percentage is established. Reset Settings remains absent because resetting native bindings requires a broader permission.

# v0.0.46 parity status — private protocol v19

56/63 providers including partials. Inventories can now carry damage and one vanilla enchantment together. Mixed stacks with more changes still suppress previews. Pickup pop is disabled and damaged models request native item decorations. Native decorations may include cooldowns beyond Jade's item bar. In-world comparison is still pending.

# v0.0.45 parity status — private protocol v18

56/63 including partials. Configuration help uses localized text, rebound key labels and plain host tooltips. The reference aqua styling inside key descriptions, card layouts, input navigation, full preview behavior and in-world checks remain open. The accessibility opacity option is saved without adding rendering absent from the reference.

# v0.0.44 parity status — private protocol v18

56/63 providers including partials. Single-component inventory stacks support up to three vanilla enchantments. Four or more, mixed components and custom registries remain open. Manual comparison remains pending.

# v0.0.43 parity status — private protocol v17

56/63 providers including partials. Inventory and selected shelf stacks accept a single vanilla direct or stored enchantment. Mixed changes and multiple enchantments still fail closed. Camera normalization now follows the vanilla short-vector cutoff. Fade math has tests but still needs live delta timing.

# v0.0.42 parity status — private protocol v16

Added sender-only Ender Chest previews and the localized first-close overlay hint. Vehicle inventories await the pending loot check in Marrow #1222.

56/63 addon providers have code, including partial implementations. No gameplay parity percentage is established.

- Paired chest previews use the combined vanilla slot order, title and cross-half grouping. Both halves must pass the checks in NETWORKING.md. Single-component damage and dyed color now participate in rendering and grouping. Mixed components, potions, stored enchantments and styled names remain open. In-world access denial, timing and layout comparisons are pending.
- Added NPC descriptions, debug block properties, trial spawner cooldown, wax state and zombie villager conversion. Extended comparator output, entity poses, Adventure tool restrictions and the final mining tick.
- Test sign and golem icons in each theme. Inline honeycomb composition, styled NPC text, full Java float formatting, animated breaking opacity and sub-tick interpolation remain open. Verify timing, translation, priority, narration and layout with the original client.
- Remaining work includes the seven providers listed in SOURCE-AUDIT.md, patched stacks, full entity ray selection and third-person fluid misses, animations, configuration controls, narration, recipe integration and external provider support. Client shape clips and Toggle Fluid are implemented. A moving eye can differ from the camera snapshot. The shipped SDK discards vanilla MISS endpoints. See Marrow #1221. The fluid icon uses SDK still texture frame 0 and default fluid tint. Animated and biome-specific rendering remain open.

## Remaining providers

- BlockLootTable, EntityLootTable and CommandBlock need server-enforced permissions and bounded fields. ItemBER needs a component-aware picked render stack. See SDK-REQUESTS.md.
- FluidStorage and EnergyStorage require real sided tank and energy data. Fluid registry metadata alone cannot provide current amount or capacity. Progress has no default data source in UniversalPlugin. It needs a registered provider. A native extension contract, server authorization, client rendering, settings and integration tests remain implementation work.
- JEI 0.0.6 has no lookup service. Its two local request keys are mod-scoped. No key injection or config cross-writes are used.

## Historical v0.0.37 notes

Mod Name on Item Tooltip now defaults on in Mod Settings. Ordinary item tooltips use Jade's blue italic label even when the target overlay is hidden. The HUD resolves runtime namespace display names for blocks, entities and dropped items. Item displays and falling blocks use the represented item or block. Registry lookup hashes the original bytes before decoding a match.

Creative-flagged tooltips are skipped because the SDK lacks the tab names and insertion index Jade uses for duplicate detection. Custom stack identity overrides, external mod callbacks, word-aware shortening, custom formatting, oversized registries and in-world comparisons remain open. Private protocol v12 is unchanged.

# v0.0.36 parity status — protocol v12 development preview

Hoppers, brewing stands, crafters and decorated pots now support plain item previews with the existing Item Storage settings. A hopper can show its redstone lock alongside the inventory. Brewing fuel and time appear above the item rows. Component patches still suppress the whole inventory, including most potion stacks. The separate machine value can still appear.

A camouflaged single trapped chest keeps its real inventory identity. Active Toggle narration disables built-in camouflage as in Jade. Detection of external accessibility mods remains open.

Use matching private protocol v12 peers for server features. Vanilla and older peers retain the local overlay. All 145 automated tests passed. Startup passed on Windows. In-world comparisons are pending.

# v0.0.35 parity status — protocol v11 development preview

Show Details now requests the grouped plain inventory of a chiseled bookshelf or any of the 13 shelf materials. Release it to return to the selected front slot. Item Storage also supports 17 shulker box variants and eight single copper chest variants. The server verifies its own aim and the exact material before reading the bounded inventory. Matching private v11 peers are required.

Narration now covers visible inventory and furnace stacks, campfire items, storage notices, lectern titles, brewing fuel and time, dropped item lines and armor stand equipment. Named storage rows and lecterns use Jade's text height. Brewing icons use the small item inset.

Patched stacks suppress the entire group. Double containers, stored enchantments, custom item styling and exact speech for oversized tooltips remain open. No in-world results are claimed.

# v0.0.34 parity status — protocol v10 development build

Numpad 5 now triggers Narrate Target. Choose Toggle or Press in Accessibility. Narrate Key Binds optionally announces overlay changes and profile selection. Speech uses the visible title, ordinary detail rows, health, armor, effects, coordinates, distance and mod name. Enable Minecraft system narration to hear it.

Marrow 0.3.14 limits speech to one message per second and 256 UTF-8 bytes. Oversized tooltips are skipped. Icon-only content, durability and specialized components remain incomplete. Press uses the next rendered frame with the same focus during the current tick. Audio, rebinding and in-world comparisons remain unverified.

# v0.0.33 parity status — protocol v10 development build

Aiming at an occupied front slot on any of the 13 vanilla shelf materials or a chiseled bookshelf can now show the plain item's name and icon. The server checks its own view ray and reads only the matching slot. Holding Show Details suppresses the focused preview. Stacks with component patches, including stored enchantments, are omitted. Distance and relative coordinates now use the local player pose and eye height. Tooltip labels, highlighted timers, horse stats, block faces and equipment names use the original palette and formatting where available.

ShelfProvider remains partial. Full inventory on Show Details, stored enchantment lines, rich stack components and gameplay verification are outstanding. The server additionally requires an unobstructed center ray and matching current aim. Fast camera motion and edge hits may therefore produce no preview. Distance still uses snapshots without partial-tick interpolation.

## Previous v0.0.32 changes

Display Bosses now filters the wither, ender dragon and live c:bosses members from both the overlay and outgoing mob requests. Push Down Tooltip checks for overlap before resizing. Search combines translated titles and keyword lists. Slider units use the original translations. Accessibility recognizes both rooted creaking heart states and preserves ordinary apostrophes in French titles.

The boss bar rectangle assumes vanilla spacing and uses tracked bars. Suppression or repositioning by another mod may change the actual rectangle. Search case folding remains ASCII-only and ICU quoting and grammar support remain partial. Provider count unchanged.

Marrow 0.3.8 passed 53/53 tests on the extracted baseline. After the accessibility title changes, 55/55 passed with zero refusals. Both standalone builds passed fuse and inspect. Prism launched Minecraft 26.4.1 using the baseline path. In-world checks and the revised build remain unverified in game.

**Provider coverage is 51/63 (81.0%).** Count each *Provider.java file under the pinned Jade addon directory once. Code present includes partial implementations. No entry earns a parity check until verified. This count excludes UI, integrations outside addon, networking and rendering infrastructure.

[Source checklist](SOURCE-AUDIT.md) | [Registry keybind issue](https://github.com/MarrowMC/marrow/issues/1001)

| Provider | Current status |
|---|---|
| Overlay geometry | The tooltip now follows Jade’s 75 ms box resize, including changes mid-transition. Flip Position with Main Hand mirrors horizontal position and anchor in the HUD and position editor. Appearance and disappearance fades remain pending. Live comparison pending. |
| HarvestToolProvider | Six vanilla tool families, first correct tier, speed-only sword and shears, tripwire and negative hardness. No Adventure guesses, custom handlers, dynamic per-position destroy progress or server-supplied shearable list. Verify glyphs, offsets and performance in world. |
| ItemDisplayProvider, BlockDisplayProvider, FallingBlockProvider | Typed 0.3.14 item or block reads. Mirrored metadata and blank states tested. Requires a target from the host. Display hit testing, rich titles and live fallback remain unverified. |
| VillagerProfessionProvider | Villager and zombie villager work sound and level checks. Translation fallback uses the SDK plain name. |
| VillagerRestockProvider | Disabled by default. Only used offers, no trade generation. Invalid future timestamps omitted. |
| NextEntityDropProvider | Nonbaby chickens and armadillos, positive sniff cooldowns. Values checked before narrowing. |
| CampfireProvider | Standard and soul campfires, four ordered plain slots, remaining time as item amount. Nonempty metadata patches omitted as a group. |
| StatusEffectsProvider | Visible effects for validated non-player targets. 41 vanilla types, elapsed-time order, vanilla tie rules, nested box and fade. Other players, foreign effects, custom hide rules, latency and visual comparison pending. |
| Beehive | Prior hive occupancy and local honey; v10 protocol extended, re-test required. |
| PaintingProvider | 51 vanilla titles, 46 authors, independent special registry ID. Custom painting metadata and visual comparisons pending. |
| ItemFrameProvider | Mirrored normal and glow frames, displayed stack name, legacy color removal. Rich component styling pending. |
| EntityVariantProvider | Vanilla variant keys and serialized enums from mirrored metadata, localized fallback and Special IDs. Missing horse markings and arbitrary data pack variants. |
| SulfurCubeProvider | Sulfur cubes show a small item icon and color-stripped name from the mirrored BODY slot. This works independently of the pet armor setting and requires no new server data. Rich styles and live sync pending. |
| PetArmorProvider | Three modes, mirrored BODY slot, small icon and plain hover name. Durability narration, modded species, exact styling and live equipment sync remain unverified or pending. |
| Jukebox | Plain vanilla records only. Verify song translations and playback changes in game. |
| Lectern | Plain display name and base icon only. Styled names and component icons remain pending. |
| Player head | Profile names on standing and wall heads. Custom name precedence and UUID fallback remain pending. |
| SignProvider | Front and back, four lines, Shift labels. Plain mirrored text only. Exact boundary angles and filtered messages need live comparison. |
| HopperLockProvider | Server actual enabled state -> required title replacement when redstone or accessibility setting enabled. |
| BrewingStandProvider | Server fuel / remaining ticks and original small blaze-powder and clock row; level tick rate with 20 TPS fallback, vanilla limits, style/layout comparison pending. |
| MobSpawnerProvider | Ordinary spawner entity-type title from server typed inspection; custom display names, trial spawner, minecart and cooldown absent. |
| EntityHealthAndArmorProvider | Server living non-player vitals -> existing renderer, UUID/type validation; client-only arbitrary mob maxima and frozen-heart status absent, exact eligibility/timing pending. |
| ItemStorageProvider | Initial plain-stack grouping, sorting and display limits. Includes shelf groups, shulker boxes and single copper chests. Metadata, double containers and extensions remain pending. |
| FurnaceProvider | Furnace, smoker and blast furnace input, fuel, progress and output. SimHost tests pass for plain stacks. Verify original sprites in game. |
| RedstoneProvider | Calibrated input with orientation-specific keys. Comparator stored output pending. |
| EntityDetailsProvider | Baby and charged creeper titles, localized size choices for slimes, magma cubes and sulfur cubes. Accessibility titles now cover nectar and anger for bees, powered withers, shearable copper golems and sheared sheep, mooshrooms, snow golems and bogged. Plain vanilla saddles use the mirrored slot and live eligibility tag. Dropped items distinguish custom, stack and type names. Armor stands strip legacy item colors. Goat horns, curing, copper weathering, colors and custom saddle eligibility pending. |
| Other server providers | Comparator output, trial spawners and other gaps remain. See SOURCE-AUDIT.md. |
| All other original Jade features | See historical inventory below; not all implemented, no full 1:1 claim. |
| Native registry distribution | 0.0.34 listed after [#194](https://github.com/MarrowMC/registry/pull/194). 0.0.35 listed after [#196](https://github.com/MarrowMC/registry/pull/196) with eight declarative bindings. |

Previous v0.0.18 tests and reported working hotfix are the baseline, not a test of v0.0.19.

---

# Current v0.0.18 status — development preview

Maintainer-reported evidence: 49/49 tests and a successful pre-hotfix build; rebound controls appear to work after the hotfix. Remaining parity and multiplayer checks are not claimed complete. Historical notes below describe earlier snapshots.

Target published SDK v0.3.8, MC 26.4.1. All historical milestones below are source descriptions, not verified parity claims.

| Area | v0.0.18 status |
|---|---|
| Beehive honey level | Implemented from actual `honey_level` state, translated fraction and full-honey success color; styling and runtime comparison pending. |
| Beehive occupancy | First server-provider implementation; exact vanilla type, 0–3 occupants, matching transport, cache and rate/target checks. Custom capacity and exact upstream reach deviation not supported. |
| Block request validation | Conservative live reach, outline ray to center, loaded chunk, mayInteract and current type. Not a general server validation API; may deny some otherwise valid Jade requests. |
| Other server providers | Pending: mob vitals, effects, ownership/age, inventories, furnace, brewing, spawner, comparator/calibrated input and more. Published SDK inspection exists but is not full provider parity. |
| Native keybinds | Local content exporter preserved. Registry CI disables exporter for unofficial mods; do not submit until resolved. |
| License | CC-BY-NC-SA-4.0 approved for community-hosted entries; root and code-layer notices preserved. |
| GitHub release | Prepared source and scripts; nothing uploaded. Build and live tests required. |

# Jade parity inventory — v0.0.15 (historical baseline and incremental notes)

Reference: original Jade 26.4-fabric commit `c89c81074bc55a41ee8d31644d1f901c320d2f91`, supplied SDK 0.3.7. Source implementations are not runtime-verified. No claim that all cases of any provider match until tested against Jade.

| Source provider / subsystem | Current status |
|---|---|
| ObjectNameProvider / ModNameProvider | Partial: real item names where matching, entity names, namespace, vanilla clone item icons; translation keys, custom block names, mod metadata, styled components pending |
| CropProgressProvider | Partial: reported crops/aged plants; exact supported-age logic and maturity; farmland/unknown plants pending |
| RedstoneProvider | Client block state details implemented; authoritative comparator output/calibrated input pending |
| NoteBlockProvider / TNTStabilityProvider | English dark-theme implementation in previous milestone, still requires live testing |
| BreakingProgressProvider | Partial: matching block and harvest color, no exact animation |
| EnchantmentPowerProvider / TotalEnchantmentPowerProvider | Vanilla bookshelf and ring supported in source; other/custom provided-power values missing |
| EntityHealthAndArmorProvider | Player snapshot only, armor/health defaults; missing arbitrary-mob max/armor/freeze on client and server absorption bridge |
| HealthElement / ArmorElement | Static icon layout and defaults; no health tracking/blink/animations or configurable thresholds |
| ArmorStandProvider | Source adaptation of equipment list and small item icons; rich text and layout need comparison |
| ItemTooltipProvider / dropped item icon/name | Source adaptation with real metadata and vanilla tooltip line query; flattened styles and tooltip flag behavior pending |
| JadeClient.builtInOverrides | Infested block and vanilla trapped chest camouflage; powder snow timer, brushable blocks, other mod chests pending |
| DistanceProvider, BlockFaceProvider, RegistryNameProvider | Optional block-face and registry rows; absolute and Ctrl-relative XYZ, snapshot hit-point distance. Defaults off; live/formatting/partial-tick interpolation and advanced/special registry modes pending. Optional BlockStatesProvider now implemented in source using the original nested-box sprite and actual canonical state properties. BlockProperties and other debug providers missing. |
| HarvestToolProvider | Actual held tool check for breaking progress only. Arbitrary candidate ItemStack mining rules and default tier selection needed. Do not substitute inventory-dependent guesses. |
| MobGrowth, MobBreeding | Validated ageable and tadpole growth, age lock, animal love state and animal or villager cooldown. Uses level tick rate when available. Allay duplication remains pending. |
| HorseStats | Client base speed and jump, Show Details maxima, truncation to hundredths. Llama strength and locale-specific decimal separators pending. |
| AnimalOwner and container names | Matching v10 servers can show the inspecting player's name or a nearby visible player's name as an animal owner. Offline owners and rich text remain unsupported. Supported furnaces and single containers show plain custom titles only after access checks. Growth, breeding and brewing timers use the reported level tick rate and fall back to 20 TPS. |
| StatusEffects | Need server transport and newer inspection API; some specialized fields still missing |
| VillagerProfession/Restock, ZombieVillager, NextEntityDrop, Painting, MobSpawner, SulfurCube, Waxed, ItemFrame, FallingBlock, BlockDisplay, ItemDisplay | Not implemented; audit client/server fields and pick result support |
| Shelf, CommandBlock, Campfire, ItemBER | Need server providers / typed data and associated UI; some main APIs exist |
| Universal ItemStorage/Progress/FluidStorage/EnergyStorage | Not implemented; needs transport and extension semantics |
| Layout engine, themes, animation, overlay scaling/position settings, boss bar, keybinds, config, accessibility, localization | Partial: persistent settings and raw Numpad 1 toggle/hold; hide-tooltip boss mode; optional provider rows. Seven built-in theme sprites, original anchor/position config, root opacity, top/centered/hidden icons, smaller mod-name text, and boss-bar suppression in source. Partial GUI (home/general/plugin screens, search, scoped drafts, Save & Quit/Cancel), registered keys, exact push-down bounds, global scale, inline icons, custom theme discovery, animations and localization pending. |
| Third-party Jade integration API | Not implemented; must design Blood equivalents and test integrations |

## Next architecture work

1. Validate this build and fix compiler/host differences.
2. Split provider gathering from drawing into ordered elements/rows, including nested boxes, progress and inventory grids. Preserve visual defaults.
3. Add side-safe server request/response protocol with capability detection, target validation (dimension, distance, identity and permission), bounded payloads, cache and expiration. No server-private data on unsupported servers; no forced chunk loads.
4. Once the released SDK includes the already-landed entity/block inspection methods, implement the original server-dependent providers. Avoid requiring a different SDK ABI in the 0.3.7 build.
5. Add settings and themes using original defaults and keybinds, then source-driven localization and accessibility.

## v0.0.6 verification

Original theme JSON and sprite metadata were compared to the supplied upstream checkout. All copied asset bytes are unchanged. Added three Blood test declarations (11 total in v0.0.6); tests and compile are not executed in this environment. The existing server protocol remains pending; no new network or world-write capabilities have been added.

## v0.0.7 verification

Partial configuration UI adapted from `HomeConfigScreen`, `BaseOptionsScreen`, `WailaConfigScreen` and `PluginsConfigScreen`; original English labels. Numpad 0 opens the local screen. Page-level edits are staged via session-only Save keys. New pure tests cover search, option cycles and theme families (14 test declarations total). No Blood compiler or Minecraft host available here; compile and live behavior remain unverified. No network protocol, profile editor, exact preview/adjustment screen, or native widget parity claimed. All existing HUD providers and assets carried forward unchanged.

## v0.0.8 verification

Interactive position editor adapted from `PreviewOptionsScreen`: automatic anchor selection, center snapping, screen-third presets, drag offset, 2/20-pixel arrow moves, and center guides. Preview always uses the grass-block fallback from `OverlayRenderer`; staged theme/opacity and position settings are honored. Exact live-target preview, escape handling, native cursor/audio, RTL and full configuration parity remain pending. Three new pure Blood test declarations (17 total); independently checked anchor arithmetic in Python and confirmed service names against supplied SDK. No Blood compile or Minecraft host test. No new capabilities, no server protocol, no changed assets.


## v0.0.9 verification

Display Scale and automatic height scaling translated from upstream `WailaConfig.Overlay`, `WailaConfigScreen`, `SliderOptionValue`, and `BoxElementImpl.updateExpectedRect`. Single scale propagated to all existing HUD draw paths and position-preview hit testing. The scale slider is staged and committed with the Mod Settings page. Three new pure tests (20 total). Scale formula independently checked; no Blood compilation, test execution, or host rendering validation. Actual font rasterization, item renderer scaling/clamping, animated resize, full fade and lingering, and live preview remain pending. No changes to original assets or capabilities. The prior parity inventory describes historical states; global/auto-scale now have a source implementation.

## v0.0.10 verification

Profile storage/selection, four named slots, default root slot, source preset values, overwrite confirmation and Ctrl bypass implemented in source from Jade.java, WailaConfig.Root and ProfileConfigScreen. All supported config reads/writes are profile-scoped; existing root data retained. Profiles are partial: original accessibility/Lite/Inline render behavior, rebindable profile keys, native widget styling, live preview and original screen-navigation timing are not implemented. Three new pure Blood test declarations (23 total). No compiler or game runtime available; not executed. No new capabilities or changed upstream assets.

## v0.0.11 — Lite and In-line icon modes

- Original `WailaTickHandler` Lite rule: absolute priority greater than 5000 stays visible. Existing title, block-face, registry name, mod name and player health/armor remain; body information, block-state debugging, coordinates/distance, armor-stand equipment and item tooltip lines collapse. Left Shift (original default Show Details key) reveals them. The block breaking progress provider is a separate callback and is not collapsed.
- Added original 7x5 `details_arrow.png` and `SneakyDetails.Simple` breath envelope for suppressed nonempty provider rows. Clock phase uses SDK wall time at nominal 20 TPS, not the original GUI partial-tick clock; pause behavior/phase and exact theme rendering are unverified.
- `In-line` icon mode replaces the root icon with the original small item geometry (8px item; allocated font line height + 1; original -1 vertical offset). Only the title moves; other rows do not inherit the icon indent. Applies to existing block, item and armor-stand renderers. The grass-block fallback position preview has no inline item, matching the original fallback that calls Theme.modifyIcon directly rather than ObjectNameProvider. Other unported icon types are not invented. Existing Top/Centered/Hide and default Toggle remain unchanged.
- The Minimalism preset now consumes its saved Lite and In-line settings. Full Minimalism parity still depends on remaining providers, exact layout, animations and GUI behavior. Accessibility-specific settings and rebindable keys remain pending.
- Three new pure Blood test declarations, 26 total; no Blood compilation or Minecraft test was performed here.

## v0.0.12 — Localization (partial)

- All 16 upstream Jade language JSON files are included byte-for-byte. SDK `Assets.localize` uses the selected language and fallback tables; actual game loading and non-English rendering remain to be tested. `.Assets` is newly declared (read-only asset/localization capability).
- Existing crop, lever, repeater, comparator, redstone, note-block, TNT and enchantment-power labels now resolve their original Jade keys. One-argument translations preserve prefix/value/suffix ordering and value color; block face and distance use the original localized templates.
- Block/entity titles attempt the standard vanilla translation keys, retaining existing fallback and custom entity names. Host coverage of vanilla locale keys is not verified.
- Existing configuration section/option labels, theme labels, buttons, description, search placeholder and credit use original translation keys where available. Search also matches translated labels, retaining English aliases. Unicode case folding, locale-specific numbers, native styled text, three-argument coordinate formatting, complete profile-confirmation text layout, narration and accessibility remain pending.
- Added two pure test declarations (28 total). No Blood compiler or Minecraft host available; no test execution or compile guarantee. No network/world-write permission or registry publication.


## Native key mappings through v0.0.34

Eight native mappings cover Open Config, Show Overlay, Show Details, Narrate Target and four unbound profiles. Profile hotkeys are ignored when profiles are disabled. Toggle events run in the client tick independently of HUD visibility. Native rebinding, reset and unbind come from Minecraft Controls. Inline key editing, inactive profile-entry visibility, exact liquid targeting and recipe lookup remain open.


## v0.0.14 — Accessibility block details (partial)

- `BlockDetailsProvider`: vanilla closed/open (barrel excluded), waterlogged, lit, inverted, eye, ominous, hydrated, locked, extended, summonable, hatch and active trial-spawner/vault cases. Only simple original MessageFormat `{0}` strings are processed; grammatical/choice and styled text cases are pending. Modded property identity, stairs, powered rails/shelves, creaking-heart state and exact provider ordering still need audit. No invented status data.
- `BlockAmountProvider`: original precedence of pickles/candles/eggs, bites, layers, and cauldron level (water and powder snow only). Optional body rows participate in width/height/auto scaling and Lite visibility. No changes to the default profile's overlay.
- Original `accessibility.enableAccessibilityPlugin` and `jade_access:block` controls are profile-scoped and included in staged menu/save/overwrite paths. Existing profile #1 enables accessibility. `BlockDetailsBodyProvider`, entity details/held items, narration, styled sign text, always-list, grammar support and full accessibility UI remain pending.
- Three new Blood test declarations; no compiler or live Minecraft host available. Static checks only. No changed upstream assets, new SDK method calls or capabilities.


## v0.0.15 — Accessibility body and held-item providers (partial)

- Ported `BlockDetailsBodyProvider`: vanilla redstone dot/connected directions, rail shape and facing labels. Uses original Jade localization and the SDK's block class name for exclusions; unknown class or invalid property is omitted. Redstone multi-direction ordering and class inheritance remain to be compared against 26.4.1; the implementation uses the vanilla Direction enum order for an EnumMap. This required provider is active whenever the accessibility plugin is enabled, even if the Block Details switch is off.
- Ported `HeldItemProvider`: actual mirrored main/off-hand stacks and hover names, under the original `jade_access:held_item` switch. The 0.3.7 mirror lacks an explicit LivingEntity flag; positive health is used conservatively to avoid displaying nonliving entities' stacks. Missing names/stacks are omitted. Rich hover-name styling and exact eligibility for dead/zero-health living entities remain pending.
- Ported the passenger-count portion of `EntityDetailsBodyProvider`: actual mirrored passengers, with `jade_access:entity` switch. Omit count if it fills the bounded 64-entry buffer (cannot prove complete). Entity pose, leash holder and leashed entities remain unsupported, and client-side passenger mirror completeness needs live verification. The new settings are saved, staged, profile-scoped and copied when overwriting a profile.
- Expanded the existing body row array from four to six, preserving default profile sizing. Provider ordering/spacing and translated list formatting require side-by-side testing. No new runtime capabilities or changed upstream assets. Three new test declarations (36 total); compile and Minecraft runtime not tested here.


## v0.0.16 — Client/server handshake foundation (partial)

- Adapted ClientHandshakePacket / ServerHandshakePacket / ObjectDataCenter connection lifecycle to Marrow 0.3.7. New private 32-byte handshake envelope (not Java Jade wire-compatible), upstream protocol reference 9, private wire version 1, explicit empty provider catalogs. Peer capability gate, bounded per-tick receive loops, nonce matching, expiry, and reset on world/dimension changes.
- Manifest is now Both with .Net and SDK ^0.3.7. Client-only HUD continues independently; server performs no target lookup, world mutation or private data transfer. No raw network or PC access.
- Actual server provider requests remain blocked by exact authoritative target/reach/visibility checks and the newer inspection SDK. Do not imply working mob health, container previews or configuration synchronization. Original Java protocol mismatch chat behavior and config/provider mapping are not yet ported.
- Three new test declarations (39 total); static reference/asset checks and independent Python envelope checks only. No Blood compile or live networking tests.


## v0.0.17 — larger provider audit

- `HealthElement`, `ArmorElement`, `EntityHealthAndArmorProvider`: original numeric thresholds/fraction switch and shared icon wrapping, numeric row joining, five-tick damage tracking. Source changes apply to actual mirrored player vitals; arbitrary living entities, exact theme-specific text colors, and locale number formatting are still missing. Vanilla sprite availability, remote-player snapshot coverage, and pixel parity need live checks.
- `CropProgressProvider`: ordered eligible age ranges and mature-farmland fallback translated; unknown SDK plant/class metadata is omitted rather than guessed. Exact property identity for modded plants still needs API support.
- `RegistryNameProvider`: actual fluid ID when enabled; client advanced-tooltip option, block entity/POI/painting identifiers and fluid-targeting behavior are still incomplete.
- `ObjectNameProvider` / accessibility: two-argument custom-name/type formatting uses original translation keys for ordinary named non-player entities. Specialized variants, rich text components, and narrator remain pending.
- `WailaTickHandler`: display delay and returning from a pending target are adapted. HUD sampling rather than original tick phase; no pinned/lingering tooltip or exact GUI suppression parity. Timing during hold mode and rendering need comparison.
- `HealthTrackInfo`: state transitions use client ticks and reset on target identity changes or unused tick. Upstream tag-based tracker and exact GUI render phase are not reproduced fully.
- Networking: same private handshake and empty catalogs as 0.0.16. No server data or new capabilities. The installed stable SDK remains 0.3.7; server inspection additions in main are not used.
- Seven additional Blood test declarations; total 46. Static checks are listed in VALIDATION.md. Compilation, live tests, and original side-by-side parity are not verified.
