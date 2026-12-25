# Jade for Marrow

**Unofficial, non-commercial native port of [Jade](https://github.com/Snownee/Jade) by Snownee and contributors.** Not affiliated with or endorsed by Jade or MarrowMC. This is an early development preview, not a completed or fully verified 1:1 port.

| Target | Version |
|---|---|
| Port | 0.0.18 |
| Minecraft | 26.4.1 |
| Marrow SDK | 0.3.8 |
| Side | Client and server; local HUD works independently |
| License | [CC-BY-NC-SA-4.0](LICENSE) |

The goal is faithful, feature-for-feature upstream Jade behavior, not a new tooltip design. The implementation is written in Blood using Marrow's SDK. Upstream reference: [26.4-fabric commit c89c810](https://github.com/Snownee/Jade/tree/c89c81074bc55a41ee8d31644d1f901c320d2f91). All copied theme, sprite and locale assets are unchanged. Changes are documented in [PARITY.md](PARITY.md) and [README.txt](README.txt).

## Current implementation

Original tooltip layouts/themes and scaling; block/entity identification, several vanilla client providers, position and configuration screens, profiles, localized labels, native key registrations, Lite/inline display, accessibility subset, and a first Marrow server provider for beehives. Server requests use a private protocol, not Java Jade's protocol. The server side does not expose inventories or entity inspection yet. See [NETWORKING.md](NETWORKING.md) for the validation policy and gaps.

## Install the preview (Windows x86-64)

Use Minecraft 26.4.1 with Marrow 0.3.8. If the [GitHub release](https://github.com/dillyyss/jade-marrow/releases) includes `Jade-Marrow-0.0.18-MC26.4.1-windows-x86_64.clot`, download it (and its SHA-256 checksum if desired), place it in the instance's `mods` directory and mount that standalone clot using the Marrow instance configuration. Remove any previous Jade clot from the mount list first. The `.marrow` and hash-named asset ZIP are source layers, not directly loadable `.clot` files. For other platforms, build from source with the matching Marrow toolchain. No cross-platform binaries have been validated.

## Build on Windows

Install Marrow 0.3.8 and its matching Blood compiler/SDK. From the repository root:

```powershell
powershell -ExecutionPolicy Bypass -File .\Build-Jade.ps1
```

After the tests, release-mode fuse and inspect succeed, output is `build/Jade-Marrow-0.0.18-MC26.4.1.clot`. Install it as a standalone clot in your Marrow instance. Never mount the old `jade_marrow` mod and the new `jade-marrow` ID together; back up old settings. Numpad 0 opens config, Numpad 1 toggles the overlay, and Left Shift reveals Lite details (default native mappings).

For GitHub release preparation, see [RELEASE-GUIDE.md](RELEASE-GUIDE.md). Native Controls registration relies on build-time content export; the registry's unofficial CI currently disables that step. Do not submit registry metadata until this is resolved. The maintainer reported 49 passing tests and a successful build before the control hotfix, then confirmed the rebound controls appear to work after the fix. A fresh release build and broader live/network checks remain necessary; see [VALIDATION.md](VALIDATION.md).

## License and credits

The adaptation is distributed under **CC-BY-NC-SA-4.0**, non-commercial and ShareAlike. Original Jade by Snownee and contributors; upstream assets and translations are credited in [NOTICE](NOTICE). The original license is preserved verbatim in [LICENSE](LICENSE); upstream third-party notices are retained in [THIRD_PARTY_NOTICES.txt](THIRD_PARTY_NOTICES.txt). This port is unofficial; no commercial or monetized distribution.
