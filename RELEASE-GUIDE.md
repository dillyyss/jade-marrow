# Release guide — v0.0.18

Prepared for `dillyyss/jade-marrow` (public community repository). No repository, release, tag or registry PR was created by the packaging environment. The archive contains source, not a compiled clot. Your final Windows clot can be attached to the GitHub draft after a fresh local build. The scripts require Windows PowerShell, Git, GitHub CLI, Marrow 0.3.8 and matching Blood/SDK installed locally. The actual commands below must be run by the maintainer; scripts stop on test/build errors.

## 1. Compile, test and prepare immutable layers

If you have an earlier v0.0.18 preparation directory, move it outside the repository first (it contains obsolete hashes):

```powershell
if (Test-Path .\release-prep) { Move-Item .\release-prep (Join-Path $env:TEMP ("jade-release-prep-" + [Guid]::NewGuid().ToString('N'))) }
```

```powershell
powershell -ExecutionPolicy Bypass -File .\Prepare-Jade-Registry.ps1
```

Runs `marrow test`, release-mode `marrow fuse --compile` (with native content export and canonical asset paths), `marrow inspect`, then `marrow pack --json`. Expected output:

- `build/Jade-Marrow-0.0.18-MC26.4.1.clot` — local test build only.
- `release-prep/layers/jade-marrow-0.0.18.marrow` — source code layer with notices.
- `release-prep/layers/jade-marrow-assets-<hash>.zip` — assets layer (filename produced by Marrow, not guessed).
- `release-prep/pack-receipt.json` — actual layer BLAKE3 and byte lengths.
- `release-prep/jade-marrow.registry-draft.json` — hash-pinned draft for later, **not ready for submission**.

No digest or file size is fabricated. If prep fails, move/remove the old `release-prep` directory before rerunning. Run live tests in VALIDATION.md and fix failures before public publication. Earlier builds v0.0.2–17 were not live-verified, so do not assume they work.

## 2. Create the community repository (one time)

In the extracted project directory, after installing Git and `gh`:

```powershell
gh auth login --hostname github.com --web
git init -b main
git add .
git commit -m "Jade for Marrow v0.0.18 source preview"
gh repo create dillyyss/jade-marrow --public --source . --remote origin --push --description "Unofficial non-commercial native Jade port for Marrow"
```

If the repository already exists, use its existing local clone and commit/push these files there instead. Verify the logged-in account and remote. The .gitignore excludes generated artifacts. Preserve root and mod-layer LICENSE, NOTICE, and THIRD_PARTY_NOTICES. Do not monetize or relicense the port.

## 3. Create a GitHub draft prerelease

```powershell
powershell -ExecutionPolicy Bypass -File .\Publish-Jade-Release.ps1 -CreateDraft -IncludeWindowsClot
```

Checks clean working tree, public repo, remote source commit, and repacks current source to compare actual BLAKE3 with the prepared receipt. Reruns tests, release-mode compilation and inspection on the clean source, then uploads the code/assets layers to an unpublished draft tagged `v0.0.18`. With `-IncludeWindowsClot`, it also attaches the freshly built Windows x86-64 standalone clot and a SHA-256 checksum as direct GitHub downloads. Omit that flag for source only. The script does not overwrite an existing release. No binary is included in the registry metadata. Review the source and release notes, test the final local build, then manually publish as a prerelease in GitHub; retain the known limitations and never claim full parity. If the source changes, rerun build/pack and commit/push before draft creation.

## 4. Registry — separate and blocked pending native keybind export

[Registry PR #91](https://github.com/MarrowMC/registry/pull/91) accepts exact SPDX `CC-BY-NC-SA-4.0` for `official: false` community-owned repos. The code and asset layers are the correct submission shape. However, registry CI currently compiles unofficial mods with `--no-export-content`. Jade's native key mappings require content export. Do not submit a degraded port, do not circumvent the registry's security policy, and do not mark the project official. Ask maintainers about a safe declarative route:

```powershell
gh issue create --repo MarrowMC/marrow --title "Community registry: declarative native keybind registration" --body-file .\ISSUE-registry-keybinds.md
```

This opens an issue only when you run the command. Once resolved, build and verify the registry-compatible code path, update the version as appropriate, and use [marrowmc.com/submit](https://marrowmc.com/submit/) with actual public layer URLs/hash receipts. Initial submission requires manual review. Future listed-owner updates append immutable versions; no author `.clot` as a registry layer. Never use fabricated hashes or publish a registry entry pointing at a private draft.

## Source release vs registry release

The GitHub source preview can be made independently of registry acceptance. It is not a compiled or certified release in this environment. A registry draft JSON is generated for later inspection, not automatically submitted.
