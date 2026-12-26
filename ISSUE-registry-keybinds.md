**Resolved upstream in [#1010](https://github.com/MarrowMC/marrow/pull/1010).** [Issue #1001](https://github.com/MarrowMC/marrow/issues/1001) is closed. Marrow 0.3.12 shipped the feature. Registry PR #173 was merged. See [release checks](RELEASE-GUIDE.md).

### Community registry: safe declarative native keybind definitions with `--no-export-content`

Jade for Marrow is an unofficial CC-BY-NC-SA-4.0 native port, now eligible for community-hosted entries after registry#91. It registers its original native Controls bindings through `pub fn register_content(mut pack: content.ContentPackBuilder)` and `TBL_KEYBIND` (config Numpad0, overlay Numpad1, details Left Shift, four unbound profiles). Runtime uses `Input.keybind_down` / `keybind_just_pressed`.

Local `marrow fuse --compile` invokes the exporter, but registry `.github/workflows/build-clot-target.yml` adds `--no-export-content` for `official: false` entries. That is an important security boundary; we are **not** asking to execute untrusted mod code in registry CI or to mark the port official.

Could the CLI support a validated, data-only keybind declaration (for example static declarative definitions compiled directly into MCNT) that registry CI can safely process without invoking an exporter? Alternatively, is there an existing documented supported mechanism for community mods to register native keybinds through source-only registry layers without executing content registration code?

Target: Marrow v0.3.8, Minecraft 26.4.1. Source review confirms the CI flag; actual registry build not yet run. Expected: native Controls names, defaults, persistence and rebinding intact in an unofficial registry-produced clot.
