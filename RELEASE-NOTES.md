# Jade for Marrow v0.0.18 — development preview

Unofficial non-commercial port of Jade by Snownee and contributors, targeting Minecraft 26.4.1 and Marrow SDK 0.3.8. This is an early development preview, not a complete or fully live-verified 1:1 port.

## Changes

- First actual server-data provider: beehive/bee nest occupancy (0–3), with client-visible localized honey level even on vanilla servers.
- Private protocol revision 2, bounded requests/replies, nonce and target checks, expiry, server rate limiting and explicit client/server state domains.
- Live reach, loaded chunk, outline ray, vanilla interaction permission and actual block type checked before returning occupancy. These checks are intentionally stricter than upstream Jade; other server providers remain pending.
- Beehive plugin setting in configuration and profiles; Lite mode follows existing body-row filtering.
- Canonical public mod ID `jade-marrow`; existing internal Blood package and channel identifiers unchanged. Back up old config. Older private wire revision is incompatible; Java Jade interoperability is not implemented.
- License and attribution preserved; original assets unchanged. CC-BY-NC-SA-4.0, community-hosted, unofficial.

## Install / build

Source code and separate asset layer are for Marrow SDK 0.3.8. See the repository README and Build-Jade.ps1 to build a standalone `.clot` with content export enabled. Run the regression and network checks in VALIDATION.md. Do not mount this alongside earlier Jade port builds.

## Known limitations

The port is incomplete. Server-side mob data, inventories, furnace/brewing progress, most other providers, exact animations, fluid targeting, native GUI/narration and integration parity remain unfinished. Community registry CI disables the build-time content export needed for native Controls keybinds; do not install a registry-produced build until that issue is resolved. The GitHub draft may include a locally built Windows x86-64 standalone `.clot` and checksum; these are direct GitHub downloads, not registry layers. Other platforms must build from source.

### Control fixes included in this release
- Include the two compiler syntax fixes from local v0.0.18 testing.
- Process native config, toggle and profile press events from ClientTick, independently of overlay visibility and network state. Add action-specific diagnostic logs. The maintainer reported that the corrected controls appear to work in Minecraft after rebinding. Wider runtime and multiplayer coverage remains incomplete.

## Validation status

The pre-hotfix v0.0.18 build passed all 49 Blood tests and successfully fused 43 assets and 7 native keybind definitions. The maintainer subsequently reported that the control hotfix works in-game. The release scripts rerun tests and compilation before creating a draft; this report does not assert that the final release binary has already been independently tested.
