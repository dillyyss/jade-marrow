# Stable SDK checkpoint for v0.0.44

[Marrow #1238](https://github.com/MarrowMC/marrow/pull/1238) closed #1222 for 0.3.16. Published 0.3.15 lacks player_debug_permissions, block_loot_table, entity_loot_table, command_block_preview and entity_has_pending_loot. Gate the first three debug providers on the authenticated server sender and test permission revocation. Keep vehicle contents disabled until pending loot is ruled out. The client permission hint cannot authorize reads.

# Next fluid targeting checkpoint

The 0.3.15 checkpoint passes 174 tests and compiles with nine native bindings. The Minecraft 26.4.1 Vec3.normalize cutoff is the float 1e-5 widened to double, tested at and below the boundary.

- [#1227](https://github.com/MarrowMC/marrow/pull/1227) merged for 0.3.16. Once shipped, check Ui.delta_tracker against the stable SDK. Move fade_step from its tested calculation into the overlay frame loop, using real-time delta once per frame. Retain a bounded draw snapshot, clear it on world or permission changes, respect immediate suppression and position adjustment, and invalidate the resize rectangle below 0.1 alpha. Mining uses game-time delta and the non-frozen partial tick separately. No runtime fade is enabled yet.
- [#1229](https://github.com/MarrowMC/marrow/pull/1229) merged for 0.3.16. Verify client_block_render_stack before wiring ItemBERProvider to decorated pots and skulls. Compare two distinct appearances sharing a block state and check stale target rejection.

[Marrow #1225](https://github.com/MarrowMC/marrow/pull/1225) merged for 0.3.16. The published 0.3.15 SDK lacks client_pick_info. Recheck the stable release, registry runtime and Blood pin before upgrading. Leave registry submissions on hold.

- In jade_marrow/lib.blood fluid_target, read WorldRead.client_pick_info once. Use eye_pos for the eye block and camera offset. Reuse camera_hit_ray(origin, pick.hit_pos) for a valid MISS or BLOCK. The stable block path already uses this tested helper. Keep eligible vanilla entity priority. Distinguish an unavailable snapshot from CLIENT_PICK_NONE. Compare RayTracing.java lines 110–183 before replacing the current miss guard.
- Exercise sim_set_client_pick_info with displaced third-person MISS, NONE after world change, unavailable snapshot, moving eye, submerged camera and entity hits. Keep loaded-state checks and the two-pass fallback regression. Independent entity selection remains separate work.

# Marrow 0.3.15 update

- [#1222](https://github.com/MarrowMC/marrow/issues/1222) covers distinct game-master permission predicates, targeted loot fields and bounded command previews. Neither game mode nor client assertions establish authorization.
- [#1223](https://github.com/MarrowMC/marrow/issues/1223) requests a client picked-stack render handle for decorated pot and skull appearance. A state-level item hash loses the visible components.
- [#1224](https://github.com/MarrowMC/marrow/issues/1224) requests real-time and game-time DeltaTracker values in HUD callbacks. Retaining the last tooltip, updating opacity and interpolation remain port work.
- [Marrow JEI 0.0.6](https://github.com/MarrowMC/jei/tree/63ba8eba9fd40143c64bfc1906915703cb716a8e) consumes jei.show_recipes and jei.show_uses via its own Save.cfg_get in hooks.blood. SDK Save.cfg_set prefixes keys per mod. JEI needs to expose its existing recipe and use actions to another mod through an opt-in client service. The SDK already supports service_call. This is an integration gap.

Shipped reads now cover block properties, block destroy progress and restrictions, comparator output, trial cooldown, zombie villager conversion, sign and copper wax state, copper weathering, mannequin description and entity posture. Client clip is integrated. [Marrow #1221](https://github.com/MarrowMC/marrow/issues/1221) tracks the missing vanilla MISS endpoint and interpolated eye snapshot. Client entity candidate selection remains separate implementation work. Earlier requests for these operations are historical.

# Marrow 0.3.14

- [#1207](https://github.com/MarrowMC/marrow/issues/1207) requests the stored ComparatorBlockEntity output. The existing analog and emitted signal operations represent different values.
- [#1208](https://github.com/MarrowMC/marrow/issues/1208) requests destroy time, explosion resistance, jump and speed factors and state-specific fire odds for BlockPropertiesProvider.
- [#1209](https://github.com/MarrowMC/marrow/issues/1209) requests the synced mannequin description and default handling for NpcDescriptionProvider.

- [Marrow #1168](https://github.com/MarrowMC/marrow/issues/1168) was resolved by [#1169](https://github.com/MarrowMC/marrow/pull/1169) on main. The synced zombie villager curing flag and server-only remaining conversion ticks are scheduled for 0.3.15. Neither operation is in stable 0.3.14. Check the published SDK and registry before using them.
- [Marrow #1170](https://github.com/MarrowMC/marrow/issues/1170) requests the loaded trial spawner's server cooldown gated by spawn eligibility. The block state alone does not indicate a remaining duration.
- [Marrow #1171](https://github.com/MarrowMC/marrow/issues/1171) requests sign wax, synced copper golem weathering and server wax state. The existing shearable bit cannot identify wax.
- [Marrow #1173](https://github.com/MarrowMC/marrow/issues/1173) requests the Adventure block restriction check and position-specific destroy progress. The available block_break_ticks API assumes dry, grounded mining and returns the same sentinel for unknown and unbreakable targets.
- [Marrow #1172](https://github.com/MarrowMC/marrow/issues/1172) requests visible entity posture. The 0.3.14 host test Mc264EntityInteractHookTest explicitly distinguishes ordered sitting from the pose used by EntityDetailsBodyProvider.

Stable release and registry both pin Blood 0.0.23. The project now uses the released campfire, villager, entity drop timer, extended effect, displayed item and carried block APIs. Prior requests #1152, #1154, #1159, #1160 and #1162 are covered for these reads. The remaining gaps include the client Adventure block-action restriction, exact position-specific break progress, arbitrary tool rule order, and custom effect visibility and colors.

# Marrow 0.3.13

Verified the published SDK and registry pin. Base attribute reads, age locks, tadpole ages and In Love flags from #1145 shipped and are used by Jade 0.0.26. Campfire timing and villager inspection remain separate gaps.

# Marrow 0.3.12

[Issue #1145](https://github.com/MarrowMC/marrow/issues/1145) requests base attributes, age locks, tadpole growth and breeding state. The released host uses effective values for horse speed and jump. Declarative keybindings are available in the released SDK.

# v0.0.19 outstanding SDK requests

Marrow 0.3.8 typed block/entity inspection enabled initial server-backed providers; 0.3.9 adds other APIs and fixes dedicated-server startup. Remaining high-priority gaps: exact vanilla client crosshair with fluid modes; authoritative client-visible max health/armor/frozen state for vanilla servers; exact server block/entity target and reach eligibility (including original deviation/spectator handling); true live tick rate; exact comparator stored output; trial-spawner cooldown and display entity/custom name; client/server component-aware inventory serialization and exact eligibility; typed age lock, breeding, ownership display, base horse attributes and special mob fields; native narrator and rich text; original animation snapshots and timing. Do not transmit arbitrary NBT merely because it is readable. Declarative keybinds merged upstream. Awaiting a released registry runtime. See ISSUE-registry-keybinds.md.

---

# Current v0.0.18 SDK / registry follow-up

Published v0.3.8 now provides the inspection methods listed below, plus live `entity_attr_value`, `player_may_interact`, `block_state_prop` and explicit client/server state domains. Do not file the old requests for APIs already shipped. `BeehiveInfo.occupant_count` is used; exact `isFull()` or custom capacity is not yet exposed. The port currently accepts only vanilla hives with 0–3 occupants. For exact reach parity and remaining entity providers, audit server-side pickability/multipart eligibility, visibility, authoritative actual target and singleplayer-owner semantics; do not claim full parity from the present conservative checks. Registry community content-export blocker: see `ISSUE-registry-keybinds.md`. No issue has been filed.

# Jade SDK audit (revised after checking Marrow main)

Do NOT submit the original v0.0.3 request file unchanged. The GitHub review found that newer main already has `entity_details`, `entity_effects`, `container_info`, `container_slot_get`, `container_slot_name`, `block_entity_info`, `beehive_info`, and `redstone_signal`. These were absent in the supplied 0.3.7 snapshot. Most are server-only. Their existence is confirmed in SDK source, not live-tested in this port.

References:
- https://github.com/MarrowMC/marrow/blob/main/packages/sdk/services_v2.blood
- https://github.com/MarrowMC/marrow/blob/main/packages/sdk/entity_inspect.blood
- https://github.com/MarrowMC/marrow/blob/main/packages/sdk/port_be_ops.blood

## Narrow requests to prepare (not submitted)

1. Client-visible arbitrary LivingEntity max health, armor and fully frozen state. The existing server-only entity_details/effects can support authorized server requests but cannot replace Jade's client health/armor display on an unmodified remote server. Add a read-only client snapshot of values actually synced by vanilla and indicate unknown fields explicitly.
2. Exact tool-rule evaluation for a hypothetical/default ItemStack rather than only a player's inventory slot. Jade's SimpleToolTier checks the first matching correctForDrops rule, then mining speed vs default, then isCorrectToolForDrops. Needed for true minimum-tier tool indicators including shears and swords, without equipping or granting items. Return known/unknown and applicable speed/correctness; support extra block rules and tags on the mod side. Verify main before submission.
3. Remaining specialized entity fields: villager profession/level/restock, tadpole age, exact love/breeding state, conversion and next-drop timers, as needed after testing existing EntityDetails age, ownership, horse attributes and effects. Audit main and each Jade source provider first.
4. Remaining block metadata: exact hit-dependent pick ItemStack, actual enchantment power for arbitrary custom providers, comparator output vs emitted redstone signal, calibrated sculk input, and trial-spawner/lectern/shelf/campfire data. Some may already be derivable from current SDK or newer host APIs; audit before filing individual requests.
5. Rich component rendering and live language translation; item_tooltip_lines exposes flattened line text and primary style. Exact Jade styling and translations need a way to measure/render native rich text and resolve active language keys. Confirm current capabilities before asking for a new API.

No issues have been opened. GitHub connector issue creation previously returned HTTP 403; use user-approved CLI or repository authorization when ready. No need to ask the developers to reimplement already-existing server-side inspection APIs.

6. Exact rendered boss-bar bounds or visible extent for Jade push-down mode. Current Ui.boss_bar enumerates active bars but does not return the final rendered rectangle. Ui.set_hud_suppress already supports hiding boss bars; do not request that again. Verify current main before filing.

7. For exact Jade tooltip animations: verify current main for an opacity-aware item drawing API or a scoped UI transform/alpha facility that affects items, text, and sprites together. Supplied 0.3.7 `Ui.item(id, stack, rect)` has no alpha parameter. Root/nested texture and text tint already exist; avoid asking for those again. A retained provider snapshot and exact timing are port-side architecture tasks. No new issue submitted.

8. Native keybind visibility: investigate whether a registered key can be dynamically excluded from the native Controls list and conflict detection while profiles are disabled, matching `JadeClient.updateProfileKeyActive`. Local port already uses the existing MCNT registration and Input APIs; do not request them again. Registry CI currently uses `--no-export-content`; ask maintainers for a safe declarative keybind export path before registry release.


9. Exact Jade ray tracing: the supplied `WorldRead.raycast_shapes` supports outline/collision and a water/lava flag, but uses voxel entry for fluid hits and default sampled shapes for context-dependent blocks. Jade `RayTracing` uses real camera/eye positions, current interaction ranges, native outline/collider and `ClipContext.Fluid` (NONE and ANY, including Jade’s FALLBACK second-pass mode), exact fluid heights and entity filtering. Request a native client clip API with those options and actual hit points, interaction-range queries and partial-tick camera/eye context if not already on main. Do not replace the vanilla crosshair with an approximate fluid-only DDA in the meantime.

10. Accessibility entity/body parity: expose the real client-known LivingEntity discriminator, entity pose including special sitting/sleeping states, leash relationships and variant fields. Existing `entity_item`, `entity_passengers`, block class and block state readers are used in v0.0.15; do not request duplicate versions of those APIs. Verify newer main before opening an issue.


11. Server-side target validation for Jade data requests: Jade's BlockAccessorImpl and EntityAccessorImpl validate authoritative player interaction range, loaded target identity and target eligibility (`Jade.canBeTarget`) before provider data is returned. The installed SDK lacks an exact equivalent for arbitrary C2S target validation; `player_vitals` target is not populated for non-local players and mirror pose/raycast alone is not a substitute. Audit main for native read-only player interaction ranges and equivalent `canBeTarget`/access validation, then request only remaining primitives. Container locks, unopened loot, operator-only provider settings and no forced chunk loading must also be respected. No private world data is transmitted in v0.0.16.


## v0.0.17: narrower remaining provider gaps

After using the existing `block_meta.fluid_hash` and plant metadata, no request is needed for these specific reads. Remaining client-side parity gaps to verify against latest source before filing:

- Read the user's actual Minecraft advanced-tooltip setting (not just the context of a hovered item) for Jade's Advanced mode registry labels.
- Read block-entity type and POI registry IDs on eligible targets and actual painting variant IDs, with absent/unloaded semantics. Fluid ID already exists.
- Localized numeric formatting matching Minecraft/Jade decimal formatting; exact formatted component rendering and narration remain separate.
- Original animation clock/partial ticks, retained-tooltip layout, opacity-aware item/entity rendering and exact GUI visibility predicates. Focus delay is implemented locally, not as a replacement for these APIs.

Do not file requests for APIs already present on main. No issues were posted for this release.

## Follow-up after Jade 0.0.23

- [Animal and horse reads #1145](https://github.com/MarrowMC/marrow/issues/1145) landed in [#1150](https://github.com/MarrowMC/marrow/pull/1150). The maintainers target Marrow 0.3.13. The published 0.3.12 lacks entity_attr_base_value, ED_FLAG_AGE_LOCKED, ED_FLAG_IN_LOVE and the new tadpole age semantics. Verify release declarations and SimHost before enabling the corresponding provider paths. Allay duplication and villager restock are separate operations.
- [Campfire slots and timers #1152](https://github.com/MarrowMC/marrow/issues/1152) requests four typed stacks plus progress and total ticks. Neither the published 0.3.12 nor main f374275 exposes these through WorldRead. Recipe matching alone cannot supply elapsed cooking time.

- [Villager data #1154](https://github.com/MarrowMC/marrow/issues/1154) requests client-visible profession, work sound presence and merchant level, plus server-only restock timing and a used-offer flag. The biome variant and open merchant menu cannot provide these values for a targeted entity.

## 0.0.27 review

Campfire #1152 and villager #1154 changes are merged upstream but absent from stable 0.3.13. [Marrow #1159](https://github.com/MarrowMC/marrow/issues/1159) tracks effect categories and timing needed for sorting and fading.

## 0.0.29 review

[Marrow #1160](https://github.com/MarrowMC/marrow/issues/1160) requests server-side chicken, armadillo and sniffer timers. The stable SDK and main at 2a66a130 lack these reads. Boss bar enumeration still lacks rendered extent.

## 0.0.30 review

[Marrow #1162](https://github.com/MarrowMC/marrow/issues/1162) covers missing display stacks and displayed or falling block states. No guessed slot fallback. The current equipment summary exposes slot type without the complete allowed-holder predicate for custom saddles.

## Narration update for 0.0.34

Stable Ui.narrate supports short plain system messages. The remaining SDK differences are the one-second rate limit, 256-byte ceiling and rejection of line breaks. Jade uses a 500 ms element interval and multiline text. Keep the host limits intact.

## Client fluid targeting

[Marrow #1201](https://github.com/MarrowMC/marrow/issues/1201) requests a loaded client level clip using camera context, block outline or collider and actual fluid geometry. Stable raycast_shapes tests the fluid cell boundary and uses default shapes for context-sensitive states. Compare a horizontal ray above shallow flowing water with the same ray below the surface. A waterlogged slab and an offset plant cover the mixed and position-dependent cases. Resolved upstream in [#1205](https://github.com/MarrowMC/marrow/pull/1205) for 0.3.15. Stable 0.3.14 lacks WorldRead.client_clip. Keep Toggle Liquid pending until the reference hit points and occlusion can be reproduced.
