Jade for Marrow 0.0.18 — community release candidate

## v0.0.18 — First server-data provider and release preparation

- Published Marrow 0.3.8 SDK target. BeehiveProvider: localized honey level from the client state and bee occupant count from a matching server. Count absent on vanilla or incompatible servers. Original 250 ms request interval, 50 ms server rate limit, one bounded request in flight, 1 second cache expiry, target/world invalidation. Actual server range, permission, loaded chunk, outline ray and type checks; deliberately more restrictive than the original default deviation (not exact parity).
- Separate client/server state domains; v2 private handshake is intentionally incompatible with v0.0.16/17 and Java Jade.
- Public mod ID is now jade-marrow; Blood package/namespace and channel strings remain jade_marrow. Back up old config; host may assign a fresh scoped config file. Do not load both IDs/clots simultaneously.
- Exact upstream license and attribution preserved in repository and .marrow source layer. Scripts generate a real code and asset layer and a hash-pinned registry draft after successful local compilation. GitHub release can be created as a draft prerelease; no upload performed here.
- Registry license resolved (registry#91). Community CI disables content export, so native keybindings remain a registry blocker until a safe declarative method is available. Do not submit the registry draft as-is. See RELEASE-GUIDE.md, VALIDATION.md, NETWORKING.md.

## v0.0.17 — Provider fidelity and timing

- Four original health/armor options now affect mirrored player rendering: 40 health threshold, 20 armor threshold, 10 icons per line, fractions off. Original icon wrapping and numeric row joining. Five-client-tick damage/absorption history using vanilla blinking heart sprite IDs (host rendering unverified).
- Original display delay (0–2 seconds, step 0.1, default 0), with block-position/entity-UUID focus and return-to-last-target behavior during a pending delay. Sampled in the HUD hook rather than the upstream client tick; lingering animation not ported.
- CropProgressProvider: crop-specific maximum age, eligible bonemealable/nether wart age cases, maintains_farmland plus actual farmland maturity fallback; wheat/beet icon override remains conditional on provider enablement.
- Optional fluid registry IDs, using the actual SDK block metadata and original translated label. This is not fluid raycast mode, and other special registry IDs remain missing.
- Accessibility: a named non-player entity displays custom name plus localized type via the upstream two-argument translation pattern.
- Existing network wire format and provider catalogs unchanged; no private world data is transmitted. Shared local focus/health state resets with world/dimension changes.
- See VALIDATION.md for checks actually performed, known deviations, and suggested live comparisons. No compiler or Minecraft test run here.

## v0.0.16 — Networking foundation

- Side changed to Both; Net capability added; SDK target ^0.3.7. Client HUD remains independent of the network.
- Private Marrow-to-Marrow handshake, version validation, negotiated peer discovery, bounded messages, retries and disconnect/world/dimension invalidation. No Java Jade protocol interoperability.
- No server-side information providers are advertised or served yet. See NETWORKING.md for the exact wire format, limitations and live test plan.
- Three new Blood test declarations, 39 total; compiler and runtime remain unverified.

## v0.0.11 — Lite and In-line icon modes

- Original `WailaTickHandler` Lite rule: absolute priority greater than 5000 stays visible. Existing title, block-face, registry name, mod name and player health/armor remain; body information, block-state debugging, coordinates/distance, armor-stand equipment and item tooltip lines collapse. Left Shift (original default Show Details key) reveals them. The block breaking progress provider is a separate callback and is not collapsed.
- Added original 7x5 `details_arrow.png` and `SneakyDetails.Simple` breath envelope for suppressed nonempty provider rows. Clock phase uses SDK wall time at nominal 20 TPS, not the original GUI partial-tick clock; pause behavior/phase and exact theme rendering are unverified.
- `In-line` icon mode replaces the root icon with the original small item geometry (8px item; allocated font line height + 1; original -1 vertical offset). Only the title moves; other rows do not inherit the icon indent. Applies to existing block, item and armor-stand renderers. The grass-block fallback position preview has no inline item, matching the original fallback that calls Theme.modifyIcon directly rather than ObjectNameProvider. Other unported icon types are not invented. Existing Top/Centered/Hide and default Toggle remain unchanged.
- The Minimalism preset now consumes its saved Lite and In-line settings. Full Minimalism parity still depends on remaining providers, exact layout, animations and GUI behavior. Accessibility-specific settings and rebindable keys remain pending.
- Three new pure Blood test declarations, 26 total; no Blood compilation or Minecraft test was performed here.

Current target: Minecraft 26.4.1 / Marrow SDK 0.3.8 (install the matching Blood toolchain).

Build: powershell -ExecutionPolicy Bypass -File .\Build-Jade.ps1
Output: build\Jade-Marrow-0.0.18-MC26.4.1.clot
No instance modifications are performed by the build. Do not overwrite a working clot until the new build passes test, fuse, and inspect.

Changes from v0.0.9:
- Four configuration profiles and original preset values; #0 uses existing settings, #1–3 use separate keys. Enable/disable, rename, Use, overwrite confirmation and Ctrl+Save. Current setting changes affect only the selected profile.
- Accessibility and Minimalism presets are partial; no exact accessibility/Lite/Inline behavior or profile hotkeys yet. Menu styling and navigation remain partial. See CONFIGURATION.md.
- Three new test declarations, 23 total. Not compiled or run.

Changes from v0.0.8:
- Display Scale slider (0.2x–2x, two decimal places), staged with the other Mod Settings. Scale applies to all existing overlay paths including text, sprites, nested boxes, progress bar, item/equipment icons, health and armor. Position preview respects the staged scale; menu widgets stay at normal GUI size.
- Original BoxElementImpl height-based automatic scale formula, threshold 40% of viewport height and floor at half configured scale. Anchors use truncated scaled dimensions before drawing. Auto-scale threshold is configurable in the file.
- No exact fade or morph animations yet. SDK Ui.item has no alpha argument in the supplied SDK; retaining a complete tooltip snapshot for lingering is also pending. No invented substitute animation.
- Three additional pure test declarations (20 total); no Blood compiler or host runtime available here. See CONFIGURATION.md and PARITY.md for test guidance.

Changes from v0.0.7:
- Mod Settings > Overlay Position > Adjust... opens a staged interactive position editor. Drag the original grass-block fallback tooltip, click one of the eight outer screen thirds, use arrow keys (2 px, Shift 20 px), or hold Ctrl while dragging to disable center snapping.
- Original PreviewOptionsScreen anchor selection and snapping arithmetic, center guide lines and current draft theme/opacity. Click center outside tooltip to exit, then Save & Quit; Cancel discards edits. Escape still closes the screen, not the original parent navigation. Live target preview, exact widgets, audio/cursor feedback, RTL, and repeat-key behavior are pending.
- Existing HUD, license, assets and capabilities unchanged. Three new pure positioning tests, 17 declarations total; compiler and host not run here.

Changes from v0.0.6:
- Numpad 0 opens a client-only Jade configuration home screen with Mod Settings, Plugin Settings, Done, upstream labels and source-derived layout.
- Supported settings and provider switches are editable in scrollable lists with case-insensitive English label search, theme family/style and background opacity slider.
- Save & Quit commits the current page; Cancel and closing with Escape discard unsaved edits. Esc behavior differs from Java's parent screen navigation. No extra capabilities or server data requests.
- Original widget rendering, configuration profiles, previews/position editing, key rebinding, and full localization remain pending. Push-down boss bar mode remains unimplemented.
- Test: Numpad 0, switch theme and save, confirm HUD changes, reopen and change opacity then cancel (should not persist), search for a provider and toggle it, test restart persistence and Escape, then compare normal HUD with v0.0.6.

Previous v0.0.6 changes:

- All seven original built-in theme sprites (regular/slim Dark, Waila, Create, plus TOP), source-derived padding, position and anchor settings, configurable background alpha. Default dark theme remains unchanged for ordinary centered panels.
- Original smaller mod-name scale (0.75), centered and hidden main icons, optional nested block-state debug view. Inline mode and custom themes are not implemented.
- Boss bar hide mode using SDK suppression, cleared at HUD entry. Exact push-down mode and animation remain pending. See CONFIGURATION.md.
- Includes local registry-preparation script. No publication or relicensing; registry license approval and build verification still required.
- No new Net capability or server protocol; this milestone is client-side and uses the supplied v0.3.7 SDK.

v0.0.6 test: build first, compare default HUD vs previous build, try each theme and custom anchors, alpha 0/0.7/1, mod name smaller, centered/hidden icons, block_states with lever/stairs, and boss bar suppression/restoration. All existing tests still apply.

Prior changes from v0.0.4:
- Persistent mod-scoped configuration (.Save) and original Numpad 1 toggle default; raw key input until registered keybind support is ported.
- Optional block-face title, registry IDs, absolute and Ctrl-relative XYZ, and hit-point distance. Defaults off, as in Jade. Distance uses mirrored eye and target snapshots, not partial-tick interpolation.
- Mod name on/off and separate switches for previously ported providers. Hold-key mode and boss-bar hide-tooltip mode. Full configuration UI, push-down boss geometry, animations, localization and advanced-tooltip registry mode remain pending.
- See CONFIGURATION.md and jade_marrow.example.bcfg for opt-in settings.

Prior v0.0.4 changes (carried forward, not live-tested):
- Vanilla block icons: use the SDK's actual clone/pick-block item hash, then Block.asItem, with upstream wheat/beetroot overrides. Exact hit-dependent pick stack/components are not exposed.
- Survival/adventure camouflage: infested blocks resolve to their actual host block; trapped chests become normal chests with matching properties. Creative/spectator retain the real block. Powder snow timing and brushable blocks still pending.
- Crop progress: correct source age-property filtering and maturity condition. Other BonemealableBlocks not represented by the SDK and the farmland fallback still pending.
- Bookshelf enchantment power (1) and vanilla enchanting-table bookshelf ring calculation with transmitter tag, actual world blocks, and no arbitrary cap at 15. Unknown custom power providers fail closed rather than guessing. Tag data and live behavior need testing.
- Player armor sprites and half icons; numeric mode above 20 armor; combined health/armor numeric row when both exceed default thresholds. Frozen heart variant and corrected compressed absorption-heart selection. Health animation is still missing. Ordinary mob vitals still require client SDK support or server data.
- Armor stand: actual equipment rows in slot order, upstream small-item sizing; actual stack metadata and names. Dropped items: actual stack icon/count/name/namespace and vanilla tooltip line queries, strip colors and duplicate mod name, 250px truncation. SDK flattens styled components; exact rich formatting, tooltip flags and count-overlay rules need validation.
- Hide when HUD is hidden (F1) or a full-screen overlay is present. Retain current screen-center anchor, original texture, baseline sizing, original provider text/colors.
- Existing display/camouflage switches now use scoped persistent settings. No GUI yet.

TEST CHECKLIST: toggle Numpad 1, restart game, confirm saved visibility; enable optional providers and inspect block faces, negative coordinates, Ctrl-relative values and registry IDs. Compare distance to original Jade, including sneaking. Then run the prior regression checks (compare with original Jade at the same resolution and GUI scale):
1. Regression: stone, wheat, redstone dust, lever, repeater, comparator, note block, unstable TNT and entity name.
2. Survival vs creative: normal stone, infested stone, trapped chest. In survival infested stone and trapped chest should show the normal block names/icons; creative should identify the real blocks. Test both halves of a double trapped chest.
3. Pick icons: wall torch, wall sign, redstone dust, carrots, wheat and beetroot. Compare names as well as icons; title translations remain incomplete.
4. Bookshelf: Ench Power: 1. Enchanting table with no valid shelves: no Ench Power row. Add shelves with an empty gap: the count should appear. Block the gap: shelf no longer counts. Verify both heights and diagonal positions.
5. Dropped stack of named/enchanted items: correct item title and stack icon/count; item tooltip details below, duplicate title/mod removed. Compare against Java Jade.
6. Armor stand with helmet, chestplate, boots, held item and empty slots: inspect names/icons and order. Empty stand should have no equipment rows.
7. Multiplayer player wearing armor, including an odd armor value, damaged player and absorption. Test freezing if possible. Values depend on what the remote-player mirror actually publishes; absent data is not guessed.
8. F1, open/close inventory, normal target switching. Compare FPS/overlay responsiveness, particularly when targeting an enchanting table or dropped item.

Verification: audited original Java sources and supplied SDK declarations; checked all referenced SDK service names/methods and balanced braces. Twenty Blood test declarations included. The Blood and Marrow executables are not present in the authoring environment: compilation, tests, and live rendering have NOT been executed here. Send full build output for any compiler error.

This is not a completed 1:1 port. See PARITY.md for remaining work and SDK-REQUESTS.md for the revised API audit. Original upstream attribution/license retained in NOTICE.txt and LICENSE.md.


v0.0.12: Original language files and selected provider/GUI translation lookup.
Build remains for Marrow 0.3.7 / MC 26.4.1. Added read-only .Assets capability.
Compilation and runtime tests are pending; see PARITY.md and CONFIGURATION.md.


v0.0.13: Native Controls key bindings for the three implemented actions and four profile hotkeys. Normal fuse content export is required. No extra runtime capability; added content package dependency for pure build-time registration.
Tests: open Minecraft Controls and verify category Jade, rebind Numpad 0/1 and Left Shift, check that old bindings stop activating Jade, unbind and reset, restart and verify persistence, enable profiles and bind Use Profile #1/2, then disable profiles and confirm selection is ignored. Compare all defaults to upstream. Two extra Blood test declarations; no compiler or live host test executed.

Changes from v0.0.13: optional Accessibility Plugin and Block Details; source-based vanilla block title and count rows. See PARITY.md. Blood compilation and runtime not verified.


## v0.0.15 — Accessibility body and held-item providers (partial)

- Ported `BlockDetailsBodyProvider`: vanilla redstone dot/connected directions, rail shape and facing labels. Uses original Jade localization and the SDK's block class name for exclusions; unknown class or invalid property is omitted. Redstone multi-direction ordering and class inheritance remain to be compared against 26.4.1; the implementation uses the vanilla Direction enum order for an EnumMap. This required provider is active whenever the accessibility plugin is enabled, even if the Block Details switch is off.
- Ported `HeldItemProvider`: actual mirrored main/off-hand stacks and hover names, under the original `jade_access:held_item` switch. The 0.3.7 mirror lacks an explicit LivingEntity flag; positive health is used conservatively to avoid displaying nonliving entities' stacks. Missing names/stacks are omitted. Rich hover-name styling and exact eligibility for dead/zero-health living entities remain pending.
- Ported the passenger-count portion of `EntityDetailsBodyProvider`: actual mirrored passengers, with `jade_access:entity` switch. Omit count if it fills the bounded 64-entry buffer (cannot prove complete). Entity pose, leash holder and leashed entities remain unsupported, and client-side passenger mirror completeness needs live verification. The new settings are saved, staged, profile-scoped and copied when overwriting a profile.
- Expanded the existing body row array from four to six, preserving default profile sizing. Provider ordering/spacing and translated list formatting require side-by-side testing. No new runtime capabilities or changed upstream assets. Three new test declarations (36 total); compile and Minecraft runtime not tested here.
