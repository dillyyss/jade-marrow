# v0.0.51 checks

205 Blood tests passed, including simulated grid, draft, search, popup, fade and drag cases. Verified 81 settings defaults, 203 translation keys and 74 assets. Direct and no-export builds retained nine controls. Prism reached atlas creation and closed normally with the recurring OSHI system report warning 87. Manual comparison remains open.

- Compare Plugin Settings at 471, 472, 639 and 640 logical pixels. Check Always Use List Mode and switching profiles.
- Search Detailed Amount, verify only Item Storage opens, change its slider, then check Cancel and Save separately.
- Press the Harvest Tool card body, move through the gap to the popup, and check its child toggles. Ensure clicks do not reach the underlying cards. Test a drag of more than two pixels.
- Compare long translated labels, toggle states, potion and debug stick icons, clipping and animation against the pinned Java build.

# v0.0.50 checks

199 tests passed. Direct and no-export builds retained nine bindings. Verified 202 translation keys and 74 assets. Prism reached atlas creation and exited normally. The recurring OSHI system report warning 87 appeared. No in-world interaction.

Check the home screen in a language with long button titles. Check category, parent and child searches, then change a filtered slider and compare Cancel with Save & Quit. Check that toggling the accessibility plugin still controls its section.

# v0.0.49 checks

197 tests passed on Marrow 0.3.15 and Blood 0.0.23. Both builds retained nine native controls. Verified 74 assets and both release layers. Prism reached atlas creation and closed normally. The known OSHI system report warning 87 recurred. Simulator tests cover typed focus and profile isolation. Compare Ctrl+F, first typed character, Shift over a nested option, long translated sidebar titles and row alignment at narrow and wide GUI scales in Minecraft.

# v0.0.48 checks

Run `./Test-JadeAssets.ps1` for source hashes or add `-Layer path/to/assets.zip` to compare decoded textures, parsed JSON and remaining files. Release preparation checks the packed layer automatically.

193 tests passed. Direct and no-export builds retained nine bindings. All 74 original files match the pinned source in staging. Packed PNG pixels and parsed JSON and mcmeta match. Prism reached atlas creation and exited normally with the known OSHI error 87 warning. Manually check menu and in-world backgrounds, filtered category jumps, clear, Unicode names, save and cancel at multiple GUI scales.

# v0.0.47 checks

191 automated tests passed on Marrow 0.3.15 and Blood 0.0.23. Both source layers validated. Nine controls retained. SimHost verified 1.5x panel clip bounds and restoration. The installed build reached atlas creation and the startup process subsequently exited. No world entered by Codex.

Compare a worn Efficiency V, Mending and Unbreaking III pickaxe and a four-enchantment book in normal and detail modes. Verify shelf tooltip order. Switch rapidly between short and long tooltips with animation enabled. Check that the details arrow and breaking bar remain visible and no HUD clipping persists. Compare damaged wolf armor narration and search in a second language. Test local-only fallback against a v19 server.

# v0.0.46 checks

185 automated tests passed on Marrow 0.3.15 and Blood 0.0.23. Verified 200 static translation keys, two source layers and nine native controls. Prism reached atlas creation despite the existing SystemReport Win32 warning and closed normally. No world entered.

Compare two Efficiency V pickaxes with equal wear and a third with different wear in a chest and Ender Chest on matching v19 peers. Check grouping, glint, count placement and bars in named and grid layouts. Repeat with a dropped stack, inline icons, equipment and a matching pickup. Watch for unintended native cooldown overlays. Check v18 fallback and confirm that malformed or unsupported component combinations suppress the preview.

# v0.0.45 checks

180 tests passed on Marrow 0.3.15 and Blood 0.0.23. Verified 200 static translation keys and two source layers. Nine native bindings retained. Prism reached texture atlas creation and shut down normally. No world entered.

Compare the config screen at two GUI scales. Rebind Show Overlay, hover Display Mode and its Toggle value, then unbind it and compare the hint. Shift-click Toggle to reach Hold. Click Push Down Tooltip to reach No Operation and Shift-click to return. Check long translated descriptions while scrolling. Change Text Background Opacity, cancel, then save and switch profiles to verify isolation.

# v0.0.44 checks

177 tests passed on Marrow 0.3.15 with Blood 0.0.23. Catalog positions match the 26.4.1 tooltip order tag. Both layers passed validation and nine controls survived packaging. Prism reached atlas creation despite the existing SystemReport Win32 warning and closed normally. No world entered.

With matching v18 endpoints, compare a shelf book with Sharpness V, Unbreaking III and Curse of Vanishing against Java Jade. Expect the curse first, then Sharpness V and Unbreaking III. Check Show Details grouping against a second identical book and a different level. Check a four-enchantment stack suppresses the unsupported preview and a v17 peer falls back to local information.

# v0.0.43 checks

175 tests passed with Marrow 0.3.15 and Blood 0.0.23. Both source layers validated and nine controls survived packaging. Prism reached atlas creation and closed normally without entering a world.

Compare a shelf containing Aqua Affinity, Sharpness V and Curse of Binding books with Java Jade. Check each targeted slot, localized numeral and curse color. Hold Show Details to compare the inventory view. Check that different levels stay separate and identical books group as upstream does. Test mixed patches for suppression and a v16 server for local-only fallback.

# v0.0.42 checks

170 tests passed. Both builds retained nine bindings and both source layers validated. Prism reached atlas creation and closed normally. No world entered. Use matching v16 peers for earlier tests. Compare two players viewing the same Ender Chest with different contents. Verify the first overlay close shows the rebound key once.

# v0.0.41 checks

167 automated tests passed on Marrow 0.3.15 and Blood 0.0.23. Catalog checks passed. Direct and no-export builds retained nine native bindings. Both source layers validated locally. Windows startup reached atlas creation and closed normally. A system-report Win32 warning recurred. No world entered.

Use matching v15 builds in the earlier checklists. Compare iron pickaxes with the same and different damage, and leather boots with different dye colors. Check stable grouping across a double chest, a focused shelf, Show Details, narration and sorting. A stack with both damage and dye, stored enchantments or additional components should suppress unsupported previews. Repeat with a locked chest and after changing worlds. Actual client rendering of interned components remains unverified.

# v0.0.40 checks

163 automated tests passed. Direct and no-export builds retained nine native bindings and both local source layers validated. Windows startup reached atlas creation and closed normally after the recurring system report warning. No world entered.

Manual checks with matching v14 peers
1. Put identical plain stacks in the first and last slots of a double chest. Inspect either half and compare grouped totals with Java Jade. Repeat for trapped and copper chests, each orientation and a custom title.
2. Fill 54 distinct slots. Compare the default nine entries with Show Details and verify the last slot, sorting, narration and layout.
3. In a private test world, verify neither contents nor title appear when a partner is locked, unopened, inaccessible or unloaded. Split the pair while focused and check the old preview disappears. Check local HUD fallback with older peers.

# v0.0.39 checks

160 tests passed. Direct and no-export builds have nine identical bindings. Two local layers validated. Windows Prism startup reached atlas loading and closed normally. The system report Win32 warning recurred. No world entered.

Manual checks for Dylan
1. Stand still in first person above shallow water. Compare Any, None and Fallback while aiming at water in front of a wall and then water with sky behind. Check the hit face above and below the actual fluid surface.
2. Compare waterlogged slabs, lava, a submerged camera and a vanilla entity hit. Check still texture, tint, position, narration and details. Record any mismatch during movement separately.
3. Rebind Toggle Fluid in Controls, hide the HUD, toggle fluid, then restore the HUD. Confirm Fallback goes to None and then Any. Check persistence after changing profiles and restarting.

# v0.0.38 checks

158 tests passed with Marrow 0.3.15 and Blood 0.0.23. Direct and no-export builds retained eight bindings. Both local layers validated. Windows Prism reached atlas loading and closed normally. A system report Win32 warning appeared during startup. No world entered.

Manual checks against Jade c89c810 on 26.4.1 remain open.

1. With matching peers, compare comparator modes at 0 and 15 power, active versus cooling trial spawners and a zombie villager before, during and after curing. Repeat against a vanilla server and check that private rows disappear.
2. Enable accessibility. Compare standing and hanging signs before and after waxing, copper golems at each weather stage, named mannequins with empty and custom descriptions, and sitting or sleeping mobs with riders. Check inline and normal icons.
3. Enable Block Properties on honey, wood and bedrock. Check line order and fire odds. In Adventure compare tools with and without permission to break the target. Check the last mining tick and opacity in Survival.
4. Rebind Open Config and Show Overlay and check both directions while hidden. Change profiles and verify all four switches persist.

# v0.0.37 checks

151 Blood tests passed. The static catalog verified 176 Jade translation keys. The standalone and registry builds preserve eight keybinds with the new ItemTooltip hook and unchanged capabilities. Both registry layers passed validation. Installed SHA-256 matched `1f5d004a8c05857c5b47e3c15459a85ac156fbb5db6e743e61c9cd15f6757f2a`. Prism reached atlas loading and closed normally.

Check a vanilla item and a modded item in a survival inventory. Verify a single blue italic owner line with the overlay hidden. Check advanced tooltips, disabled settings, profile changes, Cancel and Save & Quit, and interactions with other tooltip mods. Compare an item display and falling block to the corresponding item and block names. Creative-tab insertion remains pending.

# v0.0.36 checks

145 tests passed using Marrow 0.3.14 and Blood 0.0.23. Both builds preserved the eight binding records. The registry validator accepted the two layers. Installed SHA-256 matched `2fb721b44bdefb9c7de4f38ed505ef01348495ba4a9914b01a02ffd8a6f532b4`. Prism reached atlas loading and closed normally.

For manual verification use matching v12 peers. Compare hopper contents with and without power. Check a crafter, decorated pot and single trapped chest in Survival. Compare Toggle narration and Press mode. In a brewing stand compare plain ingredients against a patched potion. Confirm the countdown remains while patched contents disappear. Disable each provider separately and test zero amount, Lite mode and target changes. Recheck fallback against a vanilla server.

# v0.0.35 local checks

139 tests passed on Marrow 0.3.14 with Blood 0.0.23. The 26.4.1 catalog check covers 25 shulker box and copper chest variants, 13 shelf materials and 175 static translation keys. Simulation covers independent aim, material swaps, obstruction, restricted access, slot bounds, grouping and v10 rejection. Both builds produced the same eight native binding records. The registry validator matched the current main branch and accepted both source layers without errors or warnings. The draft preserves all 14 previous versions. Standalone SHA-256 is `93324bc86cc6a732e7c0fa5df4268abac110713724a83b06f1578fc64ae4ed24`. Installed hash matched. Prism reached texture atlas loading and closed normally without entering a world.

## In-world checks for Dylan

1. Use matching v11 peers. Put identical plain items in slots one and three of an oak shelf. Compare a selected slot with the merged count while holding Show Details. Try an empty slot, a chiseled bookshelf with plain books, and a shelf with one patched item. Check that a group never lingers after releasing the key.
2. Check a shulker box and a single waxed copper chest. Change target, block the view and join two copper chests. Confirm previous contents clear. Compare Normal Amount and Detailed Amount at zero and check Lite mode.
3. Use Press narration with system speech enabled. Compare an inventory, furnace, campfire, lectern, brewing stand, armor stand and dropped item. Check count versus time, hidden rows and repeated presses spaced over one second apart.
4. Join a vanilla or v10 server and verify local identification without server data. Recheck rebound Open Config and Show Overlay.

# v0.0.34 development checks

All 132 tests passed on Marrow 0.3.14 and Blood 0.0.23. Both builds retained eight native bindings and the registry validator accepted both source layers. The installed standalone file matched the build. Prism reached atlas loading and closed normally. Private protocol v10 is unchanged.

1. With Minecraft system narration active, rebind Narrate Target and verify the first Toggle hint names the new key. Look away and back to test repeated speech.
2. In Press mode verify silence until pressed. Test negative coordinates, health and effects, Lite with Shift, hidden HUD and rapid target changes. Disable Minecraft narration and confirm silence.
3. Enable Narrate Key Binds, toggle the overlay twice and switch named profiles. Space actions more than one second apart. Recheck Show Overlay and Open Config after rebinding.

# v0.0.33 development checks

130 automated tests passed on Marrow 0.3.14 and Blood 0.0.23. The Minecraft catalog check covered 13 shelf materials and the Jade key scan covered 171 static references. The registry verifier accepted both layers. SimHost checks include aim, reach, permission denial, occlusion, unloaded chunks, slot transitions, invalid replies and restricted containers. The installed file matched the build. Prism reached texture loading and stopped normally. The Windows OSHI performance counter warning persisted.

## Manual comparisons pending

1. With v10 peers, place different plain stacks in each shelf slot. Sweep across the front from both sides, then check the back, top and sides. Repeat with six book positions including gaps. Compare the center row boundary and all four facings.
2. Hold Show Details, disable Shelf, switch profiles, swap the target for another material and reconnect to an older or vanilla server. Check for stale icons. Patched and enchanted stacks should be omitted in this build.
3. Check timer labels, horse fractions, block faces, item frames and armor stands against the original. Verify distance while crouching and Ctrl-relative coordinates at negative positions.
4. Verify a denied interaction, obstructed line of sight and out-of-reach shelf in multiplayer. No preview should appear. Compare the exact shelf edges separately because center visibility is stricter here.

# v0.0.32 development checks

122 tests passed using Marrow 0.3.14 and Blood 0.0.23. Both build paths retained seven native bindings. The registry verifier accepted both layers. The installed standalone file matched the build. Prism reached texture atlas creation and shut down normally. No world was opened.

## Manual comparisons still needed

1. Compare the top-center tooltip under one and several vanilla bars. Move it fully left or right, then change GUI scale and test all four overlap modes.
2. Toggle Display Bosses off with Display Entities on. Check the wither, dragon, an ordinary mob and a tagged custom boss. Switch profiles and reload.
3. Search for “chest item” and “wait focus” in English. Check Chinese scale units and French upside-down stair titles.
4. Enable accessibility and compare uprooted, dormant and awake creaking hearts. Only the latter two should have the active title.

# v0.0.31 development checks

115 tests passed on Marrow 0.3.14 and Blood 0.0.23. The local Minecraft jar matched 41 effect IDs and colors, 30 tool models, five merchant level translations, 51 paintings, 23 songs and the variant catalogs. Both builds retained identical native bindings. Prism reached texture loading and shut down normally. Gameplay remains unverified.

## Player comparison checklist

Use identical GUI scale, language, theme and profile in the reference and port. Record target, build, server version and screenshots for differences.

1. In Survival compare stone, diamond ore, obsidian, cobweb, tripwire and leaves. Switch between empty hand and qualifying tool. Check tool order, mark, new-line option, Creative visibility and unbreakable bedrock. Adventure is omitted.
2. Check named item displays, empty displays, block displays and falling sand when targetable. Compare Top, In-line and Hide. Verify villager and zombie villager profession levels, including unemployed villagers.
3. With matching v9 endpoints, enable Villager Restock. Compare untouched and used offers, restock delay and daily cap. Check adult versus baby chickens and armadillos, and a sniffer after digging. Repeat at changed tick rate.
4. Place two identical foods at different times on each campfire type. Verify slot order, countdown labels, empty slots, Lite mode and Show Details. Recheck regular storage counts with three and four digits.
5. Compare visible, particle-hidden, ambient, infinite and refreshed effects on a visible mob. Check three-effect scale, configured limit and animation off. Move behind an obstruction, switch worlds and reconnect to a v8 or vanilla peer. Confirm stale server data clears.
6. Recheck Controls after rebinding, including opening settings while the overlay is hidden. Check locked chests and unopened loot remain private.

# v0.0.30 development checks

105 automated tests passed with Marrow 0.3.13 and Blood 0.0.23. Both build paths produced identical native bindings. Prism loaded texture atlases and exited normally. No manual gameplay checks were performed.

## Player comparisons pending

1. Enable accessibility and entity details on a matching v8 world. Compare a bee carrying nectar before and after it becomes angry. Check a sheared sheep, a shearable copper golem and a wither at and just above half health. Turn details off and confirm the added title words disappear.
2. Compare a saddled pig, a pig without a saddle and a mob holding a saddle. Only the equipped pig should gain the title. Test the same on vanilla.
3. Compare named dropped stacks with and without distinct entity names, a long bold tooltip line and named armor stand equipment. Check Lite mode and Show Details.
4. Reconnect to a v7 or vanilla server. Check local item and saddle behavior and confirm old owner, bee and health replies disappear. Recheck native key rebinding and both overlay toggle directions.

# v0.0.29 development checks

97 tests passed with Marrow 0.3.13 and Blood 0.0.23. SimHost verified the BODY slot, custom name, legacy color removal, ignored hand slot and empty state. Prism loaded texture atlases and exited normally without entering a world.

Player comparison pending. Compare empty and occupied sulfur cubes with the original using the same GUI scale. Check that the icon and name clear on removal. Repeat with Pet Armor off, then Sulfur Cube off. Check Lite mode with and without Show Details and verify no player hearts appear on a vanilla server.

# v0.0.28 development checks

96 tests passed with Marrow 0.3.13 and Blood 0.0.23. Both builds retained seven Controls bindings. Prism loaded texture atlases and exited normally. No world was entered.

## Player comparisons pending

1. Use the same GUI scale, theme and profile in Jade and Marrow. With Overlay Animation enabled, move between short and long block names without crossing empty space. Compare a slow-motion recording at first contact, 25 ms and 75 ms. Reverse direction before completion and check for a jump.
2. Disable animation and check immediate resizing. Re-enable, look away, then reacquire a target. First placement should start at full size. Compare fractional scales and Show Details on a populated chest.
3. With a left main hand and Flip Position with Main Hand enabled, choose a screen corner in Adjust Position. Save and reopen. Verify the same corner remains selected. Switching to the right hand should mirror the corner horizontally. Check drag, arrow nudges, center snapping and Cancel. Repeat with flipping disabled.
4. Rebind Open Config and Show Overlay. Hide and restore the overlay and reopen settings while hidden.

# v0.0.27 development checks

93 tests passed on Marrow 0.3.13 and Blood 0.0.23 including self ownership, invalid names, locked and unopened loot suppression and timer formatting at 5 and 12.5 TPS. Prism loaded texture atlases and shut down normally. Player checks pending. Compare own, nearby and offline owners, renamed and locked containers, nonstandard tick rates and v6 fallback against the expected HUD.

# v0.0.26 development checks

89 tests passed with Marrow 0.3.13 and Blood 0.0.23. SimHost verified attribute reads and formatted maxima. Codec tests cover v5 rejection, bounded phase and ticks, and the age-state mapping. Prism reached the menus. In-world verification is reserved for the player. Check horses with speed modifiers, baby animals, age-locked mobs, tadpoles, feeding and cooldowns, then reconnect to an older peer and check that no stale rows remain.

# v0.0.25 development checks

Run `./Test-JadeCatalogs.ps1` from the repository root with Prism installed, or pass `-Jar` with the path to the 26.4.1 client JAR. It checks static Jade translation references, vanilla boss layout constants, creaking heart states, effect IDs and colors, harvest item models, painting IDs, omitted artists, English keys, music disc mappings and seven data-driven species catalogs without extracting or redistributing Minecraft assets.

84 tests passed, including simulated painting IDs and size thresholds. Checked the catalog and English translation keys against 51 Minecraft 26.4.1 painting definitions. Compare paintings with and without artists, disable Painting while Special IDs remains on, and try cube sizes 1, 2, 4 and 8 in multiple languages. Live comparisons remain pending.

# v0.0.24 development checks

80 tests passed. SimHost checks empty and filled frames, removal, custom names and Special IDs with Show Details. Compare against Jade in a world using glow frames, named items, cold chickens, black cats, horses and villagers. Toggle accessibility and Lite mode, check translations and switch profiles. Live tooltip comparisons remain pending.

# v0.0.23 development checks

76 tests passed on Marrow 0.3.12 with Blood 0.0.23. SimHost checks a spawned wolf, chest versus body equipment, custom names and unbreakable armor. Compare wolf armor, llama carpets, nautilus armor and happy ghast harnesses with Java Jade. Exercise all modes, Lite and Shift, remove armor while targeted, disable both vitals toggles and switch to a vanilla server. In-world checks remain pending.

# v0.0.22 development checks

Prism reached the Minecraft 26.4.1 render thread with the new standalone build. Inspection verified the digest, 45 assets and seven bindings. 73 tests passed, including simulated lectern display name and skull owner reads. In world, swap and remove discs and books, rotate between wall and standing heads and switch profiles. Check the HUD against Jade with translated songs, custom names, locked targets, dimension changes and mismatched v4 peers. Multiplayer and visual checks remain open.

# v0.0.21 development checks

Marrow 0.3.12 and Blood 0.0.23 passed 68 tests, including sign rotation, offset and simulated front/back text. Both build modes emitted the same seven bindings. Prism reached the Minecraft 26.4.1 render thread. Compare standing, wall and hanging signs from both sides with Shift and Lite, blank lines, long text, filtering, 16 rotations and a detached camera. Check icons at 0.75x, 1.5x and 2x and verify committed settings after restart.

## Registry compatibility

The 0.0.20 source passed local MarrowMC/registry validation for metadata, ZIP safety, layer sizes, BLAKE3 and manifest agreement. Marrow #1010 produced identical seven-entry content tables with and without export. Public downloads and registry CI remain unverified.

# v0.0.20 validation

66 tests passed on Marrow 0.3.11 and Blood 0.0.23. SimHost covers real SDK container reads, furnace counters, hidden loot/locks, metadata refusal, grid sizes, held Show Details and profile scope. This does not exercise the live host or prove visual parity.

In game, compare against pinned Jade with 0, 1, 4, 5 and 10 groups, totals over 99, Shift, threshold zero and stable ties. Check locks, unopened loot, component stacks, double chests, replacement and unload during a reply. Check furnace variants at idle, halfway and completion with empty fuel. Check all four calibrated sensor directions, input 0 and 15, and independent output power. Test charged creepers and baby animals with accessibility on and off. Re-run the prior checks using v4 endpoints and a v3 fallback peer.

# v0.0.19 validation

Baseline: v0.0.18 49/49 Blood tests and successful fuse, then maintainer reported rebound Open Config and Show Overlay working after hotfix. This is not evidence of v0.0.19 runtime behavior. Marrow 0.3.8 passed 53/53 tests on the extracted baseline. After the accessibility title changes, 55/55 passed with zero refusals. Both standalone builds passed fuse and inspect. Prism launched Minecraft 26.4.1 using the baseline path. In-world checks and the revised build remain unverified in game.

## Required tests

1. `marrow test .\jade_marrow --all-errors` and `Build-Jade.ps1`. Inspect generated clot; verify eight native keybind registrations.
2. Launch 26.4.1, verify existing v0.0.18 visuals and rebind Open Config, toggle overlay off/on, profiles and scale. Check settings survive restart. Verify vanilla server still displays local-only info and honey.
3. With v0.0.19 both ends, test 0–3 bees, hopper enabled/locked with redstone on/off and accessibility on/off, idle and brewing stand (fuel 0–20 / 0–400 ticks), ordinary spawners with several types, nonliving and empty data fallback. Compare original Jade with matching settings, including Lite, Shift and owner label layout. Test with debug block-state rows enabled.
4. Test zombies, animals, armor/absorption, high maximum health, numeric thresholds, multiple icons per row, rapid damage, change targets, player fallback, armor stands and creaking. Verify no fabricated health for missing server data and no stale values from another entity.
5. Dedicated and integrated server, old protocol peer, unmodded server, reconnect, dimension changes, same-position block replacement, high latency and expired replies. Reject invalid nonce/version/length, wrong type/UUID/dimension, invalid payload ranges, hidden/dead/unloaded/out-of-reach targets, blocked rays and rate-limit bursts. Verify no world writes, no forced loads, no other players' private data.
6. Fresh source package, commit and push to the existing repository; create a separate draft tag v0.0.19. Only publish after verifying source and live behavior. Registry submission remains blocked pending native-keybind support.

## Project-local release toolchain

Run `powershell -ExecutionPolicy Bypass -File .\Build-Jade-Pinned.ps1` from the repository. The verified Windows Marrow 0.3.11 CLI and SDK archives share build/tools311/unpacked. Blood 0.0.23 is in build/tools311/blood. These local tool directories are ignored by Git. The wrapper restores PATH and MARROW_SDK. Marrow release.json names Blood 0.0.22, so repeat runtime checks with this newer compiler before publishing.

Check translated preset names, the active profile suffix, a blank profile name, custom names, overwrite confirmation with long and non-Latin text, cancel and save/reopen. Unchanged preset names must retain the translation key after changing language.
