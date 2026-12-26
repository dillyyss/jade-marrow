# Building and submitting Jade

## Distribution status

Jade is a community mod hosted by dillyyss. Keep `official: false`, the upstream attribution and `CC-BY-NC-SA-4.0`. The public listing comes from an accepted [registry entry](https://github.com/MarrowMC/registry), independently of GitHub topics or repository layout.

[Marrow #1010](https://github.com/MarrowMC/marrow/pull/1010) and [registry #165](https://github.com/MarrowMC/registry/pull/165) added declarative keybinds. Marrow 0.3.11 rejects this new manifest field. The standalone source therefore keeps its local Controls exporter. The main manifest declares all seven bindings. Registry staging copies the package unchanged and builds with `--no-export-content`. The script checks that the entire content table matches the ordinary build byte for byte.

## Release checks

1. Run the [live checklist](VALIDATION.md) on the version intended for publication. Preserve the existing standalone build separately if testing a development CLI.
2. Verify the latest [registry runtime](https://github.com/MarrowMC/registry/blob/main/runtime.json) includes #1010. Use Marrow 0.3.12 or a compatible later release. Preserve the current registry version history and every platform layer. The initial compatibility test used Marrow merge 6482d4c and Blood 0.0.25. That test alone does not establish registry CI support.
3. From a clean checkout run `./Prepare-Jade-Registry.ps1`. Archive any old registry-prep-0.0.25 directory first. The script creates the source stage, two layers, receipt, and draft entry. The local no-export probe is never a registry layer.
4. Run `bun registry/verify.ts <path-to-MarrowMC-registry-checkout>` using the current upstream checkout. This checks metadata, ZIP safety, sizes, BLAKE3 and the embedded manifest. Public URLs need a separate check after publication.
5. Push the exact release source to the existing repository. Use `./Publish-Jade-Release.ps1 -CreateDraft -IncludeWindowsClot` only for a new draft. If a draft already exists, review it and refresh its files from the tested release build. Never replace a published layer.
6. Once the live checks and runtime checks pass, publish the prerelease. Verify the tag, cover and two download URLs anonymously. Submit only `mods/jade-marrow.json` from the verified draft to the registry. Do not submit executable layers, request elevated trust or change registry CI.
