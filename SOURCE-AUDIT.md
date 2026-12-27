# Jade source audit

## v0.0.51

Compared PluginsConfigScreen, OptionsList, SecondaryPopup, ToggleButton, BooleanOptionValue, ConfigIcon declarations and original nine-slice metadata. Mapped 48 primary settings and 16 children across seven expandable entries. Card rows share their tallest member. Secondary controls shrink by ten pixels. Open after 120 ms except when dragged beyond two pixels. Popup opening and closing use the monotonic clock for the normal 100 ms duration. This timer is separate from the HUD frame delta blocker. The two component-bearing icons request bounded local metadata. Host acceptance of those patches, keyboard traversal, full title overflow behavior, click audio and exact rendered comparison remain open.

## v0.0.50

Rechecked OptionsList list search, IPluginConfig.isPrimaryKey, PluginsConfigScreen, WailaConfigScreen, HomeConfigScreen and CreditButton. Parent hits reveal descendants. Secondary hits retain parents without revealing unrelated siblings. Home buttons share a width based on the longer translation plus eight pixels, capped by 240 and half the viewport minus 40. Remaining gaps include card mode, keyboard traversal, credit interaction, translated credit rotation, particles and animation. Rechecked ItemCollector and ItemStorageProvider for stable sorting and the zero name threshold. No item format or wire changes.

## v0.0.49

Compared BaseOptionsScreen.keyPressed and extractRenderState, OptionsList.getRowWidth, Entry.getTextX and getWidgetZone, OptionsNav.Entry and OptionValue.getDescriptionOnShift. Added Ctrl+F, printable key focus outside profiles, centered capped list rows, overflow title tooltips and Shift IDs. Profile names keep ordinary typing. Remaining differences include automatic focus outside a profile edit, gray ID styling, keyboard traversal, card groups, popups and smooth scrolling.

## v0.0.48

Compared BaseOptionsScreen, OptionsNav and OptionsList. Measure visible sections before drawing, use 18-pixel navigation entries and 26-pixel list rows. Remaining differences include card groups, smooth scrolling, overlong title tooltips and keyboard focus.

## v0.0.47

Compared BoxElementImpl.extractRenderState, OptionsList.Entry.addMessage, OptionValue, PetArmorProvider.Client and ShelfProvider.Client. Clip after the background, restore before progress and the details arrow. Include descriptions in keyword matching. Narrate remaining durability only for damageable pet armor. Check all four shelf lines against the vanilla tooltip order. WailaConfigScreen reset also resets the category's native keys. The stable Input service cannot do that with existing permissions.

## v0.0.46

Compared DisplayHelper.drawItem, renderGuiItemDecorations, JadeUIInternal.smallItem, EntityAccessorClientHandler and ItemStorageProvider with Mc264HudPhases. HUD items opt out of pickup pop. Damaged stacks retain the native bar while Jade draws the amount separately. Storage names keep style codes after stripping colors. The stable host uses player item rendering instead of fakeItem and groups native decorations together. Verify cooldowns and model differences manually.

## v0.0.45

Compared WailaConfigScreen, OptionsList, JadeClient.registerBuiltInVariables, IWailaConfig, SimpleProgressStyle and Minecraft 26.4.1 AbstractCycleButton.onPress. Added option and choice help, live key descriptions, boolean colors, localized theme styles, the text background slider and Shift reverse cycling. The two enum sequences now match IWailaConfig. Confirm hover clipping and key labels manually.

## v0.0.44

ComponentInternBridge orders named enchantments by unsigned registry bytes. ShelfProvider delegates display to the stored-enchantment tooltip, which uses the vanilla tooltip_order tag. The catalog check compares the 43 display positions separately from the wire order. Resource or data packs changing registry order are outside this check.

## v0.0.43

Compared ShelfProvider.Client.appendTooltip and vanilla Enchantment.getFullname with the stored book row. The catalog check verifies 43 sorted registry entries against 26.4.1. Custom registry data, mixed patches, multiple lines and visual equivalence remain open.

## v0.0.42

Compared ItemStorageProvider.Extension with Mc264PlayerOps.syncEnderChestSlots and JadeClient.onKeyPressed with the client tick hook. Ender Chest reads use the sender. Overlay hint history is independent of narrator history. Coverage remains 56/63 including partials.

## v0.0.41

ItemCollector.ItemDefinition includes item and component patch. The port now groups by both for plain, damaged and dyed stacks, preserving variants through stable count sorting. Compared 26.4.1 Mc264StackSerializer, ComponentInternBridge, Mc264ItemComponents and SDK SimHost handling. ShelfProvider also uses typed variants for the focused name and icon. Other patches remain open. 56/63 including partials.

Reviewed UniversalPlugin, CommonProxy, all three universal extension providers, ItemBERProvider, the three permission-gated providers and JadeClient recipe lookup. See PARITY.md and SDK-REQUESTS.md for the current integration boundaries.

## v0.0.40

Extended ItemStorageProvider and ObjectNameProvider after comparing CommonProxy's ChestBlock.getContainer(..., true), Minecraft 26.4.1 ChestBlock.getConnectedDirection bytecode and Marrow 0.3.15 Mc264PortBeOps. The SDK checks the partner lock and loot table and supplies combined slot order. Jade also requires both halves in reach, loaded and permitted. 56/63 including partials. All gameplay checks remain open.

## v0.0.39

Compared RayTracing, JadeKeys, JadeClient, IWailaConfig, WailaConfig, BlockAccessorClientHandler and FluidStackElement. Fluid mode uses typed client shape clips and honors existing entity hits, block fallback and eye-fluid suppression. The client does not independently select intervening eligible entities on a vanilla miss. Camera misses with displaced eyes, animated textures and biome tint remain open. Coverage stays at 56/63 including partial implementations.

## v0.0.38 on Marrow 0.3.15

56 of 63 addon providers have at least partial source coverage. Unchecked boxes still require verification. The seven missing implementations are ItemBER, BlockLootTable, EntityLootTable, CommandBlock, FluidStorage, EnergyStorage and Progress. See PARITY.md for cross-provider work. Earlier version sections describe historical gaps.

v0.0.37 adds partial coverage of JadeClient.appendModName, GuiGraphicsExtractorMixin, ModIdentification and WailaConfigScreen. CreativeModeInventoryScreenMixin remains open. See PARITY.md for remaining owner and formatting cases.

v0.0.36 extends ItemStorageProvider, HopperLockProvider, BrewingStandProvider and JadeClient.builtInOverrides. The 26.4.1 classes confirm slot counts of nine for crafters, one for decorated pots and five for both machines. Patched stacks, full styled components, external accessibility mod detection and in-world comparison remain open. Coverage stays at 51/63 including partials.

v0.0.35 expands ShelfProvider and ItemStorageProvider. The audit also covered ItemStackElement, JadeUIInternal.smallItem, TextElementImpl, ItemTooltipProvider, ArmorStandProvider, FurnaceProvider, BrewingStandProvider and LecternProvider. See PARITY.md for supported stacks and unresolved cases. Provider coverage remains 51/63 including partials.

v0.0.34 partially ports JadeClient, WailaTickHandler, Tooltip, HealthElement, ArmorElement and WailaConfigScreen narration. Keep their checks open pending custom elements and in-world validation.

368 Java files at c89c810. Check a file only after verifying applicable behavior against the reference or documenting why it does not apply. Open entries include partially implemented code. See PARITY.md for provider status.

## src/main/java/cc/cassian/rrv/api

- [ ] [ActionType](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/cc/cassian/rrv/api/ActionType.java)

## src/main/java/cc/cassian/rrv/common/overlay/itemlist/view

- [ ] [ItemViewOverlay](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/cc/cassian/rrv/common/overlay/itemlist/view/ItemViewOverlay.java)

## src/main/java/com/terraformersmc/modmenu/api

- [ ] [ConfigScreenFactory](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/com/terraformersmc/modmenu/api/ConfigScreenFactory.java)
- [ ] [ModMenuApi](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/com/terraformersmc/modmenu/api/ModMenuApi.java)

## src/main/java/me/shedaniel/rei/api/client/view

- [ ] [ViewSearchBuilder](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/me/shedaniel/rei/api/client/view/ViewSearchBuilder.java)

## src/main/java/me/shedaniel/rei/api/common/entry

- [ ] [EntryStack](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/me/shedaniel/rei/api/common/entry/EntryStack.java)

## src/main/java/me/shedaniel/rei/api/common/util

- [ ] [EntryStacks](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/me/shedaniel/rei/api/common/util/EntryStacks.java)

## src/main/java/snownee/jade

- [ ] [Jade](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/Jade.java)
- [ ] [JadeClient](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/JadeClient.java)
- [ ] [JadeInternals](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/JadeInternals.java)
- [ ] [package-info](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/package-info.java)

## src/main/java/snownee/jade/addon/access

- [ ] [AccessibilityPlugin](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/access/AccessibilityPlugin.java)
- [ ] [BlockAmountProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/access/BlockAmountProvider.java) **Code present.**
- [ ] [BlockDetailsBodyProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/access/BlockDetailsBodyProvider.java) **Code present.**
- [ ] [BlockDetailsProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/access/BlockDetailsProvider.java) Partial. Stair and powered titles added. Verify translations and state combinations. **Code present.**
- [ ] [EntityDetailsBodyProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/access/EntityDetailsBodyProvider.java) **Code present.**
- [ ] [EntityDetailsProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/access/EntityDetailsProvider.java) Partial. Living babies and charged creepers. **Code present.**
- [ ] [EntityVariantHelper](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/access/EntityVariantHelper.java)
- [ ] [EntityVariantProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/access/EntityVariantProvider.java) **Code present.** See PARITY.md for limitations.
- [ ] [HeldItemProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/access/HeldItemProvider.java) **Code present.**
- [ ] [NpcDescriptionProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/access/NpcDescriptionProvider.java) **Code present.**
- [ ] [package-info](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/access/package-info.java)
- [ ] [SignProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/access/SignProvider.java) **Code present.** Client sign text and side selection. Verify formatted text, filtering and edge angles in game.

## src/main/java/snownee/jade/addon/core

- [ ] [BlockFaceProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/core/BlockFaceProvider.java) **Code present.**
- [ ] [CorePlugin](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/core/CorePlugin.java)
- [ ] [DistanceProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/core/DistanceProvider.java) **Code present.**
- [ ] [ModNameProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/core/ModNameProvider.java) **Code present.**
- [ ] [ObjectNameProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/core/ObjectNameProvider.java) **Code present.**
- [ ] [package-info](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/core/package-info.java)

## src/main/java/snownee/jade/addon/debug

- [ ] [BlockLootTableProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/debug/BlockLootTableProvider.java)
- [ ] [BlockPropertiesProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/debug/BlockPropertiesProvider.java) **Code present.**
- [ ] [BlockStatesProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/debug/BlockStatesProvider.java) **Code present.**
- [ ] [DebugPlugin](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/debug/DebugPlugin.java)
- [ ] [EntityLootTableProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/debug/EntityLootTableProvider.java)
- [ ] [package-info](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/debug/package-info.java)
- [ ] [RegistryNameProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/debug/RegistryNameProvider.java) **Code present.**

## src/main/java/snownee/jade/addon/harvest

- [ ] [HarvestToolProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/harvest/HarvestToolProvider.java) **Code present.** See PARITY.md for limitations.
- [ ] [LootTableMineableCollector](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/harvest/LootTableMineableCollector.java)
- [ ] [package-info](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/harvest/package-info.java)
- [ ] [SimpleToolType](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/harvest/SimpleToolType.java)
- [ ] [ToolTypeRegistryImpl](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/harvest/ToolTypeRegistryImpl.java)

## src/main/java/snownee/jade/addon/universal

- [ ] [EnergyStorageProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/universal/EnergyStorageProvider.java)
- [ ] [FluidStorageProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/universal/FluidStorageProvider.java)
- [ ] [ItemCollector](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/universal/ItemCollector.java)
- [ ] [ItemIterator](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/universal/ItemIterator.java)
- [ ] [ItemStorageProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/universal/ItemStorageProvider.java) Partial. Includes double chests, sender-owned Ender Chests and bounded component previews. SimHost permission and grid tests pass. **Code present.**
- [ ] [package-info](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/universal/package-info.java)
- [ ] [ProgressProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/universal/ProgressProvider.java)
- [ ] [UniversalPlugin](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/universal/UniversalPlugin.java)

## src/main/java/snownee/jade/addon/vanilla

- [ ] [AnimalOwnerProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/AnimalOwnerProvider.java) **Code present.** See PARITY.md for limitations.
- [ ] [ArmorStandProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/ArmorStandProvider.java) **Code present.**
- [ ] [BeehiveProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/BeehiveProvider.java) **Code present.**
- [ ] [BlockDisplayProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/BlockDisplayProvider.java) **Code present.** See PARITY.md for limitations.
- [ ] [BreakingProgressProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/BreakingProgressProvider.java) **Code present.**
- [ ] [BrewingStandProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/BrewingStandProvider.java) **Code present.**
- [ ] [CampfireProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/CampfireProvider.java) **Code present.** See PARITY.md for limitations.
- [ ] [CommandBlockProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/CommandBlockProvider.java)
- [ ] [CropProgressProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/CropProgressProvider.java) Partial. Check age bounds and mature icons in game. **Code present.**
- [ ] [EnchantmentPowerProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/EnchantmentPowerProvider.java) **Code present.**
- [ ] [EntityHealthAndArmorProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/EntityHealthAndArmorProvider.java) **Code present.**
- [ ] [FallingBlockProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/FallingBlockProvider.java) **Code present.** See PARITY.md for limitations.
- [ ] [FurnaceProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/FurnaceProvider.java) Partial. Three slots and cooking progress tested in SimHost. Component patches pending. **Code present.**
- [ ] [HopperLockProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/HopperLockProvider.java) **Code present.**
- [ ] [HorseStatsProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/HorseStatsProvider.java) **Code present.** See PARITY.md for limitations.
- [ ] [ItemBERProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/ItemBERProvider.java)
- [ ] [ItemDisplayProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/ItemDisplayProvider.java) **Code present.** See PARITY.md for limitations.
- [ ] [ItemFrameProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/ItemFrameProvider.java) **Code present.** See PARITY.md for limitations.
- [ ] [ItemTooltipProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/ItemTooltipProvider.java) **Code present.**
- [ ] [JukeboxProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/JukeboxProvider.java) **Code present.** See PARITY.md for limitations.
- [ ] [LecternProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/LecternProvider.java) **Code present.** See PARITY.md for limitations.
- [ ] [MobBreedingProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/MobBreedingProvider.java) **Code present.** See PARITY.md for limitations.
- [ ] [MobGrowthProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/MobGrowthProvider.java) **Code present.** See PARITY.md for limitations.
- [ ] [MobSpawnerCooldownProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/MobSpawnerCooldownProvider.java) **Code present.**
- [ ] [MobSpawnerProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/MobSpawnerProvider.java) **Code present.**
- [ ] [NextEntityDropProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/NextEntityDropProvider.java) **Code present.** See PARITY.md for limitations.
- [ ] [NoteBlockProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/NoteBlockProvider.java) **Code present.**
- [ ] [package-info](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/package-info.java)
- [ ] [PaintingProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/PaintingProvider.java) **Code present.** See PARITY.md for limitations.
- [ ] [PetArmorProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/PetArmorProvider.java) **Code present.** See PARITY.md for limitations.
- [ ] [PlayerHeadProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/PlayerHeadProvider.java) **Code present.** See PARITY.md for limitations.
- [ ] [RedstoneProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/RedstoneProvider.java) Partial. Calibrated input and comparator output have code. Compare signal changes in-world. **Code present.**
- [ ] [ShelfProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/ShelfProvider.java) Partial. Targeted front slots support plain stacks, damage, dye and up to three vanilla enchantments separately. **Code present.**
- [ ] [StatusEffectsProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/StatusEffectsProvider.java) **Code present.** See PARITY.md for limitations.
- [ ] [SulfurCubeProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/SulfurCubeProvider.java) **Code present.** See PARITY.md for limitations.
- [ ] [TNTStabilityProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/TNTStabilityProvider.java) **Code present.**
- [ ] [TotalEnchantmentPowerProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/TotalEnchantmentPowerProvider.java) **Code present.**
- [ ] [VanillaPlugin](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/VanillaPlugin.java)
- [ ] [VillagerProfessionProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/VillagerProfessionProvider.java) **Code present.** See PARITY.md for limitations.
- [ ] [VillagerRestockProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/VillagerRestockProvider.java) **Code present.** See PARITY.md for limitations.
- [ ] [WaxedProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/WaxedProvider.java) **Code present.**
- [ ] [ZombieVillagerProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/addon/vanilla/ZombieVillagerProvider.java) **Code present.**

## src/main/java/snownee/jade/api

- [ ] [Accessor](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/Accessor.java)
- [ ] [AccessorClientHandler](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/AccessorClientHandler.java)
- [ ] [AccessorImpl](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/AccessorImpl.java)
- [ ] [BlockAccessor](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/BlockAccessor.java)
- [ ] [EmptyAccessor](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/EmptyAccessor.java)
- [ ] [EntityAccessor](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/EntityAccessor.java)
- [ ] [IBlockComponentProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/IBlockComponentProvider.java)
- [ ] [IComponentProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/IComponentProvider.java)
- [ ] [IEntityComponentProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/IEntityComponentProvider.java)
- [ ] [IJadeProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/IJadeProvider.java)
- [ ] [IServerDataProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/IServerDataProvider.java)
- [ ] [IToggleableProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/IToggleableProvider.java)
- [ ] [ITooltip](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/ITooltip.java)
- [ ] [IWailaClientRegistration](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/IWailaClientRegistration.java)
- [ ] [IWailaCommonRegistration](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/IWailaCommonRegistration.java)
- [ ] [IWailaPlugin](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/IWailaPlugin.java)
- [ ] [JadeIds](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/JadeIds.java)
- [ ] [JadeKeys](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/JadeKeys.java)
- [ ] [package-info](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/package-info.java)
- [ ] [SimpleStringRepresentable](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/SimpleStringRepresentable.java)
- [ ] [StreamServerDataProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/StreamServerDataProvider.java)
- [ ] [TooltipPosition](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/TooltipPosition.java)
- [ ] [TraceableException](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/TraceableException.java)
- [ ] [WailaPlugin](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/WailaPlugin.java)

## src/main/java/snownee/jade/api/callback

- [ ] [CallbackContainer](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/callback/CallbackContainer.java)
- [ ] [JadeAfterRenderCallback](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/callback/JadeAfterRenderCallback.java)
- [ ] [JadeBeforeRenderCallback](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/callback/JadeBeforeRenderCallback.java)
- [ ] [JadeBeforeTooltipCollectCallback](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/callback/JadeBeforeTooltipCollectCallback.java)
- [ ] [JadeItemModNameCallback](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/callback/JadeItemModNameCallback.java)
- [ ] [JadeRayTraceCallback](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/callback/JadeRayTraceCallback.java)
- [ ] [JadeTooltipCollectedCallback](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/callback/JadeTooltipCollectedCallback.java)
- [ ] [package-info](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/callback/package-info.java)

## src/main/java/snownee/jade/api/config

- [ ] [ConfigIcon](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/config/ConfigIcon.java)
- [ ] [ConfigIconRenderer](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/config/ConfigIconRenderer.java)
- [ ] [IgnoreList](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/config/IgnoreList.java)
- [ ] [IPluginConfig](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/config/IPluginConfig.java)
- [ ] [IWailaConfig](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/config/IWailaConfig.java)
- [ ] [package-info](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/config/package-info.java)
- [ ] [TargetOperationRepository](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/config/TargetOperationRepository.java)

## src/main/java/snownee/jade/api/fluid

- [ ] [JadeFluidObject](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/fluid/JadeFluidObject.java)
- [ ] [package-info](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/fluid/package-info.java)

## src/main/java/snownee/jade/api/harvest

- [ ] [package-info](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/harvest/package-info.java)
- [ ] [SimpleToolTier](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/harvest/SimpleToolTier.java)
- [ ] [ToolResult](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/harvest/ToolResult.java)
- [ ] [ToolTier](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/harvest/ToolTier.java)
- [ ] [ToolTierAddedCallback](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/harvest/ToolTierAddedCallback.java)
- [ ] [ToolTierRemovedCallback](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/harvest/ToolTierRemovedCallback.java)
- [ ] [ToolType](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/harvest/ToolType.java)
- [ ] [ToolTypeRegistry](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/harvest/ToolTypeRegistry.java)

## src/main/java/snownee/jade/api/theme

- [ ] [IThemeHelper](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/theme/IThemeHelper.java)
- [ ] [package-info](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/theme/package-info.java)
- [ ] [SneakyDetails](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/theme/SneakyDetails.java)
- [ ] [TextSetting](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/theme/TextSetting.java)
- [ ] [Theme](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/theme/Theme.java)

## src/main/java/snownee/jade/api/ui

- [ ] [BoxElement](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/ui/BoxElement.java)
- [ ] [BoxProgress](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/ui/BoxProgress.java)
- [ ] [BoxStyle](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/ui/BoxStyle.java)
- [ ] [Color](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/ui/Color.java)
- [ ] [ColorPalette](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/ui/ColorPalette.java)
- [ ] [CopyBehavior](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/ui/CopyBehavior.java)
- [ ] [Element](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/ui/Element.java)
- [ ] [IBoxProgressProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/ui/IBoxProgressProvider.java)
- [ ] [IDisplayHelper](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/ui/IDisplayHelper.java)
- [ ] [JadeUI](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/ui/JadeUI.java)
- [ ] [MessageType](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/ui/MessageType.java)
- [ ] [NarratableComponent](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/ui/NarratableComponent.java)
- [ ] [Orientation](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/ui/Orientation.java)
- [ ] [package-info](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/ui/package-info.java)
- [ ] [ProgressStyle](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/ui/ProgressStyle.java)
- [ ] [Rect2f](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/ui/Rect2f.java)
- [ ] [ResizeableElement](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/ui/ResizeableElement.java)
- [ ] [ScreenDirection](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/ui/ScreenDirection.java)
- [ ] [TextElement](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/ui/TextElement.java)
- [ ] [TooltipAnimation](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/ui/TooltipAnimation.java)

## src/main/java/snownee/jade/api/view

- [ ] [ClientViewGroup](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/view/ClientViewGroup.java)
- [ ] [EnergyView](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/view/EnergyView.java)
- [ ] [FluidView](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/view/FluidView.java)
- [ ] [HideThingsExtensionProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/view/HideThingsExtensionProvider.java)
- [ ] [IClientExtensionProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/view/IClientExtensionProvider.java)
- [ ] [IServerExtensionProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/view/IServerExtensionProvider.java)
- [ ] [ItemView](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/view/ItemView.java)
- [ ] [ItemViewUtils](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/view/ItemViewUtils.java)
- [ ] [package-info](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/view/package-info.java)
- [ ] [ProgressView](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/view/ProgressView.java)
- [ ] [ViewGroup](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/api/view/ViewGroup.java)

## src/main/java/snownee/jade/command

- [ ] [ArgumentFactory](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/command/ArgumentFactory.java)
- [ ] [JadeClientCommand](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/command/JadeClientCommand.java)
- [ ] [JadeServerCommand](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/command/JadeServerCommand.java)
- [ ] [package-info](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/command/package-info.java)

## src/main/java/snownee/jade/compat

- [ ] [JEICompat](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/compat/JEICompat.java)
- [ ] [ModMenuCompat](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/compat/ModMenuCompat.java)
- [ ] [package-info](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/compat/package-info.java)
- [ ] [PolydexCompat](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/compat/PolydexCompat.java)
- [ ] [RecipeLookupPlugin](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/compat/RecipeLookupPlugin.java)
- [ ] [RecipeLookupResult](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/compat/RecipeLookupResult.java)
- [ ] [REICompat](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/compat/REICompat.java)
- [ ] [RRVCompat](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/compat/RRVCompat.java)
- [ ] [TechRebornEnergyCompat](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/compat/TechRebornEnergyCompat.java)

## src/main/java/snownee/jade/gui

- [ ] [BaseOptionsScreen](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/gui/BaseOptionsScreen.java)
- [ ] [CreditButton](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/gui/CreditButton.java)
- [ ] [HomeConfigScreen](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/gui/HomeConfigScreen.java)
- [ ] [JadeLinearLayout](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/gui/JadeLinearLayout.java)
- [ ] [JadeMultiLineTextWidget](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/gui/JadeMultiLineTextWidget.java)
- [ ] [LayoutWithPadding](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/gui/LayoutWithPadding.java)
- [ ] [MultilineTooltip](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/gui/MultilineTooltip.java)
- [ ] [NotUglyEditBox](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/gui/NotUglyEditBox.java)
- [ ] [package-info](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/gui/package-info.java)
- [ ] [PinScreen](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/gui/PinScreen.java)
- [ ] [PluginsConfigScreen](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/gui/PluginsConfigScreen.java)
- [ ] [PreviewOptionsScreen](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/gui/PreviewOptionsScreen.java)
- [ ] [ProfileConfigScreen](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/gui/ProfileConfigScreen.java)
- [ ] [ResizeableLayout](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/gui/ResizeableLayout.java)
- [ ] [SmoothScrollableList](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/gui/SmoothScrollableList.java)
- [ ] [ToggleButton](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/gui/ToggleButton.java)
- [ ] [WailaConfigScreen](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/gui/WailaConfigScreen.java)

## src/main/java/snownee/jade/gui/config

- [ ] [BelowOrAboveListEntryTooltipPositioner](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/gui/config/BelowOrAboveListEntryTooltipPositioner.java)
- [ ] [BuiltInVariables](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/gui/config/BuiltInVariables.java)
- [ ] [FixedTooltipPositioner](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/gui/config/FixedTooltipPositioner.java)
- [ ] [KeybindOptionButton](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/gui/config/KeybindOptionButton.java)
- [ ] [OptionButton](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/gui/config/OptionButton.java)
- [ ] [OptionsList](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/gui/config/OptionsList.java)
- [ ] [OptionsNav](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/gui/config/OptionsNav.java)
- [ ] [package-info](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/gui/config/package-info.java)
- [ ] [SecondaryPopup](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/gui/config/SecondaryPopup.java)

## src/main/java/snownee/jade/gui/config/value

- [ ] [BooleanOptionValue](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/gui/config/value/BooleanOptionValue.java)
- [ ] [CycleOptionValue](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/gui/config/value/CycleOptionValue.java)
- [ ] [InputOptionValue](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/gui/config/value/InputOptionValue.java)
- [ ] [OptionValue](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/gui/config/value/OptionValue.java)
- [ ] [package-info](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/gui/config/value/package-info.java)
- [ ] [SliderOptionValue](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/gui/config/value/SliderOptionValue.java)

## src/main/java/snownee/jade/impl

- [ ] [BlockAccessorClientHandler](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/BlockAccessorClientHandler.java)
- [ ] [BlockAccessorImpl](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/BlockAccessorImpl.java)
- [ ] [EmptyAccessorClientHandler](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/EmptyAccessorClientHandler.java)
- [ ] [EmptyAccessorImpl](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/EmptyAccessorImpl.java)
- [ ] [EntityAccessorClientHandler](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/EntityAccessorClientHandler.java)
- [ ] [EntityAccessorImpl](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/EntityAccessorImpl.java)
- [ ] [ObjectDataCenter](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/ObjectDataCenter.java)
- [ ] [package-info](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/package-info.java)
- [ ] [PriorityStore](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/PriorityStore.java)
- [ ] [Tooltip](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/Tooltip.java)
- [ ] [WailaClientRegistration](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/WailaClientRegistration.java)
- [ ] [WailaCommonRegistration](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/WailaCommonRegistration.java)

## src/main/java/snownee/jade/impl/config

- [ ] [ClientPluginConfig](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/config/ClientPluginConfig.java)
- [ ] [package-info](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/config/package-info.java)
- [ ] [ServerConfig](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/config/ServerConfig.java)
- [ ] [ServerPluginConfig](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/config/ServerPluginConfig.java)
- [ ] [TargetOperation](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/config/TargetOperation.java)
- [ ] [TargetOperationRepositoryImpl](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/config/TargetOperationRepositoryImpl.java)
- [ ] [WailaConfig](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/config/WailaConfig.java)

## src/main/java/snownee/jade/impl/config/entry

- [ ] [BooleanConfigEntry](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/config/entry/BooleanConfigEntry.java)
- [ ] [ConfigEntry](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/config/entry/ConfigEntry.java)
- [ ] [EnumConfigEntry](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/config/entry/EnumConfigEntry.java)
- [ ] [FloatConfigEntry](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/config/entry/FloatConfigEntry.java)
- [ ] [IntConfigEntry](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/config/entry/IntConfigEntry.java)
- [ ] [package-info](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/config/entry/package-info.java)
- [ ] [StringConfigEntry](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/config/entry/StringConfigEntry.java)

## src/main/java/snownee/jade/impl/lookup

- [ ] [HierarchyLookup](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/lookup/HierarchyLookup.java)
- [ ] [IHierarchyLookup](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/lookup/IHierarchyLookup.java)
- [ ] [package-info](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/lookup/package-info.java)
- [ ] [PairHierarchyLookup](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/lookup/PairHierarchyLookup.java)
- [ ] [WrappedHierarchyLookup](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/lookup/WrappedHierarchyLookup.java)

## src/main/java/snownee/jade/impl/template

- [ ] [package-info](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/template/package-info.java)
- [ ] [TemplateBlockComponentProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/template/TemplateBlockComponentProvider.java)
- [ ] [TemplateBlockServerDataProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/template/TemplateBlockServerDataProvider.java)
- [ ] [TemplateComponentProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/template/TemplateComponentProvider.java)
- [ ] [TemplateEntityComponentProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/template/TemplateEntityComponentProvider.java)
- [ ] [TemplateEntityServerDataProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/template/TemplateEntityServerDataProvider.java)
- [ ] [TemplateServerDataProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/template/TemplateServerDataProvider.java)

## src/main/java/snownee/jade/impl/theme

- [ ] [package-info](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/theme/package-info.java)
- [ ] [ThemeHelper](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/theme/ThemeHelper.java)

## src/main/java/snownee/jade/impl/ui

- [ ] [ArmorElement](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/ui/ArmorElement.java)
- [ ] [BoxElementImpl](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/ui/BoxElementImpl.java)
- [ ] [CompoundElement](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/ui/CompoundElement.java)
- [ ] [FluidStackElement](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/ui/FluidStackElement.java)
- [ ] [HealthElement](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/ui/HealthElement.java)
- [ ] [HorizontalLineElement](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/ui/HorizontalLineElement.java)
- [ ] [ItemStackElement](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/ui/ItemStackElement.java)
- [ ] [JadeUIInternal](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/ui/JadeUIInternal.java)
- [ ] [package-info](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/ui/package-info.java)
- [ ] [ProgressElement](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/ui/ProgressElement.java)
- [ ] [ProgressOverlayElement](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/ui/ProgressOverlayElement.java)
- [ ] [SimpleProgressStyle](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/ui/SimpleProgressStyle.java)
- [ ] [SpacerElement](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/ui/SpacerElement.java)
- [ ] [SpriteElement](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/ui/SpriteElement.java)
- [ ] [StaticBoxProgressProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/ui/StaticBoxProgressProvider.java)
- [ ] [StyledElement](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/ui/StyledElement.java)
- [ ] [TextElementImpl](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/impl/ui/TextElementImpl.java)

## src/main/java/snownee/jade/key_extension

- [ ] [KeyExManager](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/key_extension/KeyExManager.java)
- [ ] [KeyMappingEx](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/key_extension/KeyMappingEx.java)
- [ ] [package-info](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/key_extension/package-info.java)

## src/main/java/snownee/jade/mixin

- [ ] [AbstractHorseAccess](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/mixin/AbstractHorseAccess.java)
- [ ] [BossHealthOverlayMixin](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/mixin/BossHealthOverlayMixin.java)
- [ ] [CreativeModeInventoryScreenMixin](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/mixin/CreativeModeInventoryScreenMixin.java)
- [ ] [EntityAccess](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/mixin/EntityAccess.java)
- [ ] [FogRendererMixin](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/mixin/FogRendererMixin.java)
- [ ] [GuiGraphicsExtractorMixin](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/mixin/GuiGraphicsExtractorMixin.java)
- [ ] [GuiRendererMixin](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/mixin/GuiRendererMixin.java)
- [ ] [LanguageManagerMixin](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/mixin/LanguageManagerMixin.java)
- [ ] [LivingEntityMixin](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/mixin/LivingEntityMixin.java)
- [ ] [MobEffectInstanceMixin](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/mixin/MobEffectInstanceMixin.java)
- [ ] [package-info](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/mixin/package-info.java)
- [ ] [PreparedTextBuilderMixin](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/mixin/PreparedTextBuilderMixin.java)
- [ ] [ServerPlayerMixin](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/mixin/ServerPlayerMixin.java)
- [ ] [SpriteContentsAccess](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/mixin/SpriteContentsAccess.java)

## src/main/java/snownee/jade/mixin/key_extension

- [ ] [KeyBindsListMixin](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/mixin/key_extension/KeyBindsListMixin.java)
- [ ] [KeyMappingMixin](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/mixin/key_extension/KeyMappingMixin.java)
- [ ] [package-info](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/mixin/key_extension/package-info.java)

## src/main/java/snownee/jade/network

- [ ] [ClientHandshakePacket](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/network/ClientHandshakePacket.java)
- [ ] [ClientPayloadContext](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/network/ClientPayloadContext.java)
- [ ] [package-info](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/network/package-info.java)
- [ ] [ReceiveDataPacket](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/network/ReceiveDataPacket.java)
- [ ] [RequestBlockPacket](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/network/RequestBlockPacket.java)
- [ ] [RequestEntityPacket](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/network/RequestEntityPacket.java)
- [ ] [ServerHandshakePacket](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/network/ServerHandshakePacket.java)
- [ ] [ServerPayloadContext](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/network/ServerPayloadContext.java)
- [ ] [ShowOverlayPacket](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/network/ShowOverlayPacket.java)

## src/main/java/snownee/jade/overlay

- [ ] [DatapackBlockManager](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/overlay/DatapackBlockManager.java)
- [ ] [DisplayHelper](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/overlay/DisplayHelper.java)
- [ ] [FadedItems](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/overlay/FadedItems.java)
- [ ] [FloatBlitRenderState](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/overlay/FloatBlitRenderState.java)
- [ ] [FloatColoredRectangleRenderState](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/overlay/FloatColoredRectangleRenderState.java)
- [ ] [OverlayRenderer](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/overlay/OverlayRenderer.java)
- [ ] [package-info](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/overlay/package-info.java)
- [ ] [RayTracing](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/overlay/RayTracing.java)
- [ ] [WailaTickHandler](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/overlay/WailaTickHandler.java)

## src/main/java/snownee/jade/test

- [ ] [DemoBootstrap](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/test/DemoBootstrap.java)
- [ ] [DemoFluid](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/test/DemoFluid.java)
- [ ] [DemoFluids](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/test/DemoFluids.java)
- [ ] [DemoFluidsClient](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/test/DemoFluidsClient.java)
- [ ] [DemoFluidStorageProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/test/DemoFluidStorageProvider.java)
- [ ] [DemoLiquidBlock](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/test/DemoLiquidBlock.java)
- [ ] [ExampleComponentProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/test/ExampleComponentProvider.java)
- [ ] [ExampleComponentProvider2](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/test/ExampleComponentProvider2.java)
- [ ] [ExampleDataProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/test/ExampleDataProvider.java)
- [ ] [ExampleEnergyStorageProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/test/ExampleEnergyStorageProvider.java)
- [ ] [ExampleFluidStorageProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/test/ExampleFluidStorageProvider.java)
- [ ] [ExampleItemStorageProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/test/ExampleItemStorageProvider.java)
- [ ] [ExamplePlugin](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/test/ExamplePlugin.java)
- [ ] [ExampleProgressProvider](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/test/ExampleProgressProvider.java)
- [ ] [OptionsNavTest](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/test/OptionsNavTest.java)
- [ ] [package-info](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/test/package-info.java)
- [ ] [Test](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/test/Test.java)
- [ ] [TestBlock](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/test/TestBlock.java)
- [ ] [TestBlockEntity](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/test/TestBlockEntity.java)

## src/main/java/snownee/jade/track

- [ ] [BoxProgressFadeTrackInfo](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/track/BoxProgressFadeTrackInfo.java)
- [ ] [HealthTrackInfo](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/track/HealthTrackInfo.java)
- [ ] [package-info](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/track/package-info.java)
- [ ] [ProgressTracker](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/track/ProgressTracker.java)
- [ ] [ProgressTrackInfo](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/track/ProgressTrackInfo.java)
- [ ] [TrackInfo](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/track/TrackInfo.java)

## src/main/java/snownee/jade/util

- [ ] [ClientProxy](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/util/ClientProxy.java)
- [ ] [CommonProxy](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/util/CommonProxy.java)
- [ ] [ComponentHolders](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/util/ComponentHolders.java)
- [ ] [DumpGenerator](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/util/DumpGenerator.java)
- [ ] [FabricJadeMetadata](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/util/FabricJadeMetadata.java)
- [ ] [FluidTextHelper](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/util/FluidTextHelper.java)
- [ ] [JadeClientCodecs](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/util/JadeClientCodecs.java)
- [ ] [JadeCodecs](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/util/JadeCodecs.java)
- [ ] [JadeFabricUtils](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/util/JadeFabricUtils.java)
- [ ] [JadeFont](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/util/JadeFont.java)
- [ ] [JadeGuiGraphics](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/util/JadeGuiGraphics.java)
- [ ] [JadeIcons](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/util/JadeIcons.java)
- [ ] [JadeLanguages](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/util/JadeLanguages.java)
- [ ] [JadeMetadata](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/util/JadeMetadata.java)
- [ ] [JadeMobEffectInstance](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/util/JadeMobEffectInstance.java)
- [ ] [JadeServerPlayer](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/util/JadeServerPlayer.java)
- [ ] [JsonConfig](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/util/JsonConfig.java)
- [ ] [KeyedReloadListener](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/util/KeyedReloadListener.java)
- [ ] [KeyedResourceManagerReloadListener](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/util/KeyedResourceManagerReloadListener.java)
- [ ] [ModIdentification](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/util/ModIdentification.java)
- [ ] [NarrationHelper](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/util/NarrationHelper.java)
- [ ] [package-info](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/util/package-info.java)
- [ ] [PlayerNameLookup](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/util/PlayerNameLookup.java)
- [ ] [SmoothChasingValue](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/util/SmoothChasingValue.java)
- [ ] [ToFloatFunction](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/util/ToFloatFunction.java)
- [ ] [WailaExceptionHandler](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/util/WailaExceptionHandler.java)
- [ ] [WordCutter](https://github.com/Snownee/Jade/blob/c89c81074bc55a41ee8d31644d1f901c320d2f91/src/main/java/snownee/jade/util/WordCutter.java)

## Remaining addon provider review for 0.0.29

22 provider files still lack implementations. The categories below describe the next dependency to check. An unfinished integration does not by itself establish an SDK limitation.

- **Merged upstream, absent in stable 0.3.13** — CampfireProvider, VillagerProfessionProvider and VillagerRestockProvider. Verify actual fields and permissions when released.
- **Requested typed reads** — NextEntityDropProvider needs the three distinct server timers in Marrow #1160. StatusEffectsProvider needs effect category and update timing for exact sorting and fading in #1159.
- **Server eligibility and data review** — BlockLootTableProvider, EntityLootTableProvider and CommandBlockProvider require their own upstream permission checks. MobSpawnerCooldownProvider needs trial state, spawn eligibility and cooldown end. ZombieVillagerProvider needs active conversion time. Never infer these from elapsed focus time.
- **Client inspection review** — NpcDescriptionProvider requires mannequin description. BlockPropertiesProvider uses physics and fire properties. HarvestToolProvider needs tool suitability by gamemode and state. BlockDisplayProvider and FallingBlockProvider need rendered block state. ItemDisplayProvider needs the displayed stack. WaxedProvider checks signs and copper golems separately. ShelfProvider uses the exact hit slot. ItemBERProvider needs picked-stack components and block entity rendering.
- **Integration work** — EnergyStorageProvider, FluidStorageProvider and ProgressProvider require group collection, extension registration, values, units and rendering. No synthetic values.

## 0.0.30 client entity review

The provider count remains 41/63. Existing EntityDetailsProvider, ObjectNameProvider, HeldItemProvider, ArmorStandProvider and ItemTooltipProvider paths were revised. Marrow 0.3.13 Mc264EntityExtras.readStacks covers living equipment, frames and dropped items only. [Marrow #1162](https://github.com/MarrowMC/marrow/issues/1162) requests the missing display and falling-block reads. ED_FLAG_SITTING reports an order to sit, so it cannot establish the actual sitting pose used by EntityDetailsBodyProvider.

## 0.0.31 review against Marrow 0.3.14

50 of 63 addon provider files have code, including partial implementations. 13 still have no implementation. Earlier reviews describe previous releases.

- Client and rendering reads pending for NpcDescriptionProvider, BlockPropertiesProvider, ItemBERProvider, ShelfProvider and WaxedProvider.
- Server data and permission review pending for BlockLootTableProvider, EntityLootTableProvider, CommandBlockProvider, MobSpawnerCooldownProvider and ZombieVillagerProvider.
- Extension integration pending for EnergyStorageProvider, FluidStorageProvider and ProgressProvider.

Marrow #1152, #1154, #1159, #1160 and #1162 now have released SDK reads. See PARITY.md for the remaining limits. The addon count excludes core layout, configuration, third-party integration and in-world verification.

## 0.0.32 review

Compared EntityAccessorClientHandler and CommonProxy.isBoss with Fabric API 0.169.5+26.4.1. Checked BossHealthOverlayMixin, ClientProxy.getBossBarRect, Rect2f and BoxElementImpl against the 26.4.1 client row loop. Reviewed OptionsList.matches, SliderOptionValue.Unit and BlockDetailsProvider. Display Bosses now filters the wither, ender dragon and live c:bosses members from both the overlay and outgoing mob requests. Push Down Tooltip checks for overlap before resizing. Search combines translated titles and keyword lists. Slider units use the original translations. Accessibility recognizes both rooted creaking heart states and preserves ordinary apostrophes in French titles.

Pending comparisons include custom HUD suppression, non-ASCII case folding, secondary option search and visual timing. No new provider file counted.

## 0.0.33 review

51 of 63 addon provider files have code including partial implementations. 12 remain without implementations. Compared ShelfProvider and VanillaPlugin with the 26.4.1 SelectableSlotContainer, ShelfBlock, ChiseledBookShelfBlock, Entity.calculateViewVector and Mth bytecode. Checked the 0.3.14 host container access and component interning. Reviewed ColorPalette, TextElementImpl, ThemeHelper, BlockFaceProvider, DistanceProvider, horse stats, timers and accessibility labels. Aiming at an occupied front slot on any of the 13 vanilla shelf materials or a chiseled bookshelf can now show the plain item's name and icon. The server checks its own view ray and reads only the matching slot. Holding Show Details suppresses the focused preview. Stacks with component patches, including stored enchantments, are omitted. Distance and relative coordinates now use the local player pose and eye height. Tooltip labels, highlighted timers, horse stats, block faces and equipment names use the original palette and formatting where available.

The outstanding providers are NpcDescription, BlockProperties, ItemBER, Waxed, BlockLootTable, EntityLootTable, CommandBlock, MobSpawnerCooldown, ZombieVillager, EnergyStorage, FluidStorage and Progress. No provider was marked gameplay-verified.
