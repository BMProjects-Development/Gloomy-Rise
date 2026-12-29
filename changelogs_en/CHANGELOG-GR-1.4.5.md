# :exclamation: [Gloomy Rise](https://www.curseforge.com/minecraft/modpacks/gloomyrise) - Update 1.4.5

---

This update focuses on bug fixes, mod compatibility improvements, quest and recipe fixes, and configuration polish.

The full changelog is listed below.

---

## :one: Mods

<details>
<summary>Added (5)</summary>

1. Gloomy Rise Tweaks (`gr_tweaks` 1.0)
2. Insightful Tooltips ([Issue #11](https://github.com/BMProjects-Development/Gloomy-Rise/issues/11))
3. CraftPresence (`2.7.1`) ([Issue #47](https://github.com/BMProjects-Development/Gloomy-Rise/issues/47))
4. UniLib (`1.2.1`) *(CraftPresence dependency)*
5. Default Options (`12.2.1`) ([Issue #47](https://github.com/BMProjects-Development/Gloomy-Rise/issues/47))

</details>

<details>
<summary>Updated / Downgraded (2)</summary>

1. Simple Magnets — updated ([Issue #12](https://github.com/BMProjects-Development/Gloomy-Rise/issues/12))
2. Industrial Foregoing — downgraded to `3.2.14.7-19` *(restores machine working area rendering and Infinity Nuke behavior)*

</details>

<details>
<summary>Removed (2)</summary>

1. Prism ([Issue #11](https://github.com/BMProjects-Development/Gloomy-Rise/issues/11))
2. Legendary Tooltips ([Issue #11](https://github.com/BMProjects-Development/Gloomy-Rise/issues/11))

</details>

## :two: Fixes

<details>
<summary>Fixed (15)</summary>

1. Fixed a crash when searching or viewing >3×3 / Extended Crafting recipes in the Mana & Artifice guidebook — `Recipe3x3Mixin` in Gloomy Rise Tweaks ([Issue #15](https://github.com/BMProjects-Development/Gloomy-Rise/issues/15), [Issue #40](https://github.com/BMProjects-Development/Gloomy-Rise/issues/40))
2. Fixed player-placed Runeforge and Inscription Table blocks from Mana & Artifice failing to drop when mined from either the bottom or top block — `WaterloggableBlockWithOffsetMixin` + `FillerBlockMixin` in Gloomy Rise Tweaks ([Issue #17](https://github.com/BMProjects-Development/Gloomy-Rise/issues/17), [Issue #20](https://github.com/BMProjects-Development/Gloomy-Rise/issues/20))
3. Fixed Chipped workbenches (and other two-block blocks) leaving their second half behind when broken with the Mana & Artifice Break spell — `BlockUtilsMixin` in Gloomy Rise Tweaks ([Issue #25](https://github.com/BMProjects-Development/Gloomy-Rise/issues/25))
4. Fixed the Tier 2 Oculus task `Craft an Unfired Rune Plate` not completing when crafted via Create Mechanical Crafting — Gloomy Rise Tweaks ([Issue #28](https://github.com/BMProjects-Development/Gloomy-Rise/issues/28))
5. Added a login fallback for the Tier 3 Oculus task `Reach the Nether` when logging in while inside the Nether — Gloomy Rise Tweaks
6. Fixed XP bar appearing reset/desynced after exiting Compact Machines (`SSetExperiencePacket` on dimension change) — Gloomy Rise Tweaks ([Issue #42](https://github.com/BMProjects-Development/Gloomy-Rise/issues/42))
7. Eliminated `NumberFormatException` log spam from Insightful Tooltips on Reliquary potion/bullet/arrow tooltips — `InsightfulTooltipsMixin` in Gloomy Rise Tweaks
8. Fixed crash when killing Mana & Artifice mobs with EvilCraft's Vengeance Ring (`mana-and-artifice:.*` added to `entityBlacklist`) ([Issue #30](https://github.com/BMProjects-Development/Gloomy-Rise/issues/30))
9. Fixed EvilCraft Dark Gem dupe via uncrafting `evilcraft:obscured_glass` in Cyclic Uncrafter ([Issue #24](https://github.com/BMProjects-Development/Gloomy-Rise/issues/24))
10. Fixed dye dupe via uncrafting dyed elevators (`elevatorid:redye_*`) in Cyclic Uncrafter ([Issue #35](https://github.com/BMProjects-Development/Gloomy-Rise/issues/35))
11. Fixed paper crafting consuming the water bottle instead of returning an empty glass bottle ([Issue #37](https://github.com/BMProjects-Development/Gloomy-Rise/issues/37))
12. Fixed the Animal Dictionary and Cooking for Blockheads books not being able to be added to the Akashic Tome ([Issue #10](https://github.com/BMProjects-Development/Gloomy-Rise/issues/10), [Issue #46](https://github.com/BMProjects-Development/Gloomy-Rise/issues/46))
13. Fixed 12 Integrated Dynamics crafting advancements not completing in modded crafting tables (`cyclopscore:item_crafted` → `minecraft:inventory_changed`) ([Issue #41](https://github.com/BMProjects-Development/Gloomy-Rise/issues/41))
14. Added missing EN/RU translations for all 3 The Graveyard biomes (`haunted_forest`, `haunted_lakes`, `eroded_haunted_forest`)
15. Removed personal `config/jei/bookmarks.ini` and leftover `config/legendarytooltips-common.toml` ([Issue #47](https://github.com/BMProjects-Development/Gloomy-Rise/issues/47))

</details>

## :three: Recipes

<details>
<summary>Changed (2)</summary>

1. Updated Compact Machines recipes ([Issue #43](https://github.com/BMProjects-Development/Gloomy-Rise/issues/43))
2. Fixed the Fluix Pearl recipe ([Issue #3](https://github.com/BMProjects-Development/Gloomy-Rise/issues/3))

</details>

## :four: Quests & Localization

<details>
<summary>Changed (8)</summary>

1. Added `match_nbt: true` to Immersive Engineering blueprint quests (`molds` and `components`) ([Issue #19](https://github.com/BMProjects-Development/Gloomy-Rise/issues/19))
2. Replaced `Book of Rote` with `Spell Book` in *Magic Foundations* and fixed EN/RU descriptions ([Issue #22](https://github.com/BMProjects-Development/Gloomy-Rise/issues/22))
3. Replaced `steel_scaffolding_grate_top` with standard `steel_scaffolding_standard` in the IE *Squeezer* quest
4. Fixed the *Helium Flamingo* quest description EN/RU ([Issue #26](https://github.com/BMProjects-Development/Gloomy-Rise/issues/26))
5. Fixed a typo in the *Elementium Ingot* quest (`Слиткок` → `Слиток`) ([Issue #27](https://github.com/BMProjects-Development/Gloomy-Rise/issues/27))
6. Fixed the *Vellum* quest description (`skin` → `leather`) ([Issue #39](https://github.com/BMProjects-Development/Gloomy-Rise/issues/39))
7. Fixed the *Rockcutter Blade* quest description EN/RU (`sawmill` → `Buzzsaw`)
8. Fixed `burned melting stove` / `burned tank` typos ([Issue #16](https://github.com/BMProjects-Development/Gloomy-Rise/issues/16))

</details>

## :five: Configs

<details>
<summary>Changed (5)</summary>

1. `cyclic.toml`: disabled Multi-Jump enchantment (`launch = false`) ([Issue #18](https://github.com/BMProjects-Development/Gloomy-Rise/issues/18)), blocked Uncrafter dupes ([Issue #24](https://github.com/BMProjects-Development/Gloomy-Rise/issues/24), [Issue #35](https://github.com/BMProjects-Development/Gloomy-Rise/issues/35))
2. `evilcraft-common.toml`: added `mana-and-artifice:.*` to `mob.vengeance_spirit.entityBlacklist` ([Issue #30](https://github.com/BMProjects-Development/Gloomy-Rise/issues/30))
3. `akashictome-common.toml`: whitelisted Cooking for Blockheads books (`no_filter_edition`, `recipe_book`, `crafting_book`) ([Issue #46](https://github.com/BMProjects-Development/Gloomy-Rise/issues/46))
4. `craftpresence.json`: configured Discord Rich Presence for Gloomy Rise ([Issue #47](https://github.com/BMProjects-Development/Gloomy-Rise/issues/47))
5. `defaultoptions/`: added default options including resource packs ([Issue #47](https://github.com/BMProjects-Development/Gloomy-Rise/issues/47))

</details>

## :warning: Known Issues

<details>
<summary>List (2)</summary>

1. Pressing `Shift` in the Controls menu on first launch may crash the game ([Issue #7](https://github.com/BMProjects-Development/Gloomy-Rise/issues/7))
2. Breaking Iron Chests may occasionally cause missing textures ([Issue #14](https://github.com/BMProjects-Development/Gloomy-Rise/issues/14))

</details>

---

## 💬 Feedback

If you have any questions, suggestions, or found a bug, we'd love to hear from you:

- [Telegram](https://t.me/BMProjects)
- [Discord](https://discord.gg/9GWKBVw3Ty)   
- [GitHub](https://github.com/BMProjects-Development/Gloomy-Rise/issues)

You can also follow development and upcoming modpack updates there.

💖 If you'd like to support development and get access to extra content as well as behind-the-scenes updates:
- [Boosty](https://boosty.to/barmaxx)
