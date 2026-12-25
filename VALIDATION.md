# v0.0.18 validation report — source preview

Target: Minecraft 26.4.1 and published [Marrow v0.3.8](https://github.com/MarrowMC/marrow/releases/tag/v0.3.8). Original Jade commit `c89c81074bc55a41ee8d31644d1f901c320d2f91` (26.4-fabric).

## Performed here

- 43/43 copied original assets byte-for-byte identical, all JSON and mcmeta parsed. Exact original LICENSE at repo and packed mod root; original five upstream third-party notices retained.
- 73 distinct service/method references checked against the supplied 0.3.7 declarations plus the four newly referenced published 0.3.8 methods (`beehive_info`, `block_state_prop`, `player_may_interact`, `entity_attr_value`). The v0.3.8 explicit state-domain helpers were also checked at the tag. Name inventory only, not compiler or semantic verification.
- 49 Blood test declarations (three new beehive codec/cache/reach tests); **not executed**. Independent Python reference checks for wire length, signed coordinates, revisions, malformed/truncated input, response count, nonce, expiry, rate limit and reach passed; these are not Blood execution. Simple delimiter balance checked, not a Blood parser.
- Manifest canonical `jade-marrow`, SDK ^0.3.8, version 0.0.18, Both side and same six capabilities. No new runtime permissions. Beehive setting connected to profile copy, draft copy, menu, translation and example file.
- GitHub packaging scripts and exact `marrow pack --json` output schema reviewed against tagged CLI source. Registry community license policy verified; unofficial CI content-export limitation verified from workflow source. PowerShell and GitHub CLI scripts not executed here. Archive integrity checked after generation.

## Not performed here

Marrow, Blood, Windows PowerShell and GitHub CLI are unavailable in the packaging environment; binary download was unavailable. No Blood compilation, `marrow test`, `marrow fuse`, `marrow inspect`, real `marrow pack`, game test, server test, GitHub upload, registry build or submission was performed. Prior versions after 0.0.1 were also not live verified. The source preview is **not a verified binary or registry-ready release**. The preparation script fails closed on test/fuse/inspect/pack failures and creates hashes from actual local artifacts, never invented values. The release draft is created only on explicit local command; publication is manual.

## Before public release — required live checks

1. Run `Prepare-Jade-Registry.ps1`; retain all errors/output. Verify the new clot's manifest ID, SDK/MC, capabilities, keybind content definitions and original asset paths. Confirm no old and new Jade clot are loaded together. Check that config may need migrating because the mod ID changed.
2. In Minecraft compare default stone, crops, redstone, note blocks, infested/trapped chest, player vitals, armor stands, dropped items and all seven themes to original Jade at the same viewport/GUI scale. Test F1, native Controls bindings (rebind/reset/unbind), configuration, profiles, Lite/Shift, scaling/position/delay and translated labels. Compare damage/absorption history and icon thresholds.
3. Test beehive/nest at honey levels 0–5 and bee counts 0–3, with and without matching server. Confirm honey only on vanilla/incompatible server and actual count only after matching response. Verify setting off and Lite/Shift. Check full hive color and translated fraction against upstream. Test the same with dedicated and integrated server, high latency and rapid target/dimension changes.
4. Test malformed requests, repeated nonce, different dimension, unloaded/out-of-reach/protected/occluded target, swapped block type, excess count and burst rate. Check that server does not force-load chunks or send other data. Center-ray and range checks intentionally differ from original permissive deviation. See NETWORKING.md.
5. Once source build and game checks pass, create GitHub draft via `Publish-Jade-Release.ps1 -CreateDraft`, review and publish manually as preview. Community registry release remains blocked by `--no-export-content` affecting native keybinds; request a declarative alternative using ISSUE-registry-keybinds.md. Do not submit until verified.

Remaining gaps include server-side entity and inventory providers, exact animations and rich text, custom hive capacity/fullness, full localization/narration, authoritative exact fluid and entity targeting, third-party APIs, and native GUI parity. No claim of 1:1 completion.

## v0.0.18 keybind hotfix and maintainer feedback

User reported that the original v0.0.18 passed all 49 Blood tests and compiled successfully after fixing the reserved `region` identifier and escaping literal Java `%1$s` / `%2$s` format strings in tests. In-game testing then found Open Config did nothing and Show Overlay could turn off but not back on after rebinding. This hotfix includes those compiler corrections and moves native discrete controls from Hud2d to ClientTick, ahead of all network/connection checks. Hold mode and Show Details still use held-key reads during rendering. Open Config logs whether the host accepted its request; Show Overlay logs the saved value/readback. No default bindings, assets, or capabilities changed. The maintainer subsequently reported that the controls appear to work fine. This confirms the reported symptom appears resolved in their game, not that every control or provider has been exhaustively validated. The final release script reruns tests/build before upload; retain the fresh local output. No new source changes are included in the GitHub packaging revision.
