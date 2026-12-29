# :exclamation: [Gloomy Rise](https://www.curseforge.com/minecraft/modpacks/gloomyrise) - Update 1.4.5

---

This update focuses on bug fixes, mod compatibility improvements, and recipe adjustments.

The full changelog is listed below.

---

## :one: Mods

<details>
<summary>Added (2)</summary>

1. Gloomy Rise Tweaks (`gr_tweaks` 1.0)
2. Insightful Tooltips ([Issue #11](https://github.com/BMProjects-Development/Gloomy-Rise/issues/11))

</details>

<details>
<summary>Updated (1)</summary>

1. Simple Magnets ([Issue #12](https://github.com/BMProjects-Development/Gloomy-Rise/issues/12))

</details>

<details>
<summary>Removed (2)</summary>

1. Prism ([Issue #11](https://github.com/BMProjects-Development/Gloomy-Rise/issues/11))
2. Legendary Tooltips ([Issue #11](https://github.com/BMProjects-Development/Gloomy-Rise/issues/11))

</details>

## :two: Fixes

<details>
<summary>Fixed (8)</summary>

1. Fixed a crash when searching or viewing >3×3 / Extended Crafting recipes in the Mana & Artifice guidebook — patched via Gloomy Rise Tweaks ([Issue #15](https://github.com/BMProjects-Development/Gloomy-Rise/issues/15), [Issue #40](https://github.com/BMProjects-Development/Gloomy-Rise/issues/40))
2. Fixed player-placed Runeforge and Inscription Table blocks from Mana & Artifice failing to drop when mined from either the bottom or top block — patched via Gloomy Rise Tweaks ([Issue #17](https://github.com/BMProjects-Development/Gloomy-Rise/issues/17), [Issue #20](https://github.com/BMProjects-Development/Gloomy-Rise/issues/20))
3. Fixed Chipped workbenches (and other two-block blocks) leaving their second block behind when broken with the Mana & Artifice Break spell — added `BlockUtilsMixin` to Gloomy Rise Tweaks ([Issue #25](https://github.com/BMProjects-Development/Gloomy-Rise/issues/25))
4. Fixed XP bar appearing reset/desynced after exiting Compact Machines by syncing `SSetExperiencePacket` on dimension change — added to Gloomy Rise Tweaks ([Issue #42](https://github.com/BMProjects-Development/Gloomy-Rise/issues/42))
5. Fixed crash when killing Mana & Artifice mobs with EvilCraft's Vengeance Ring by blacklisting `mana-and-artifice:.*` from Vengeance Spirits ([Issue #30](https://github.com/BMProjects-Development/Gloomy-Rise/issues/30))
6. Fixed the Animal Dictionary not being able to be added to the Akashic Tome ([Issue #10](https://github.com/BMProjects-Development/Gloomy-Rise/issues/10))
7. Fixed quest text typos (`burned melting stove` / `burned tank`) ([Issue #16](https://github.com/BMProjects-Development/Gloomy-Rise/issues/16))
8. Fixed paper crafting consuming the water bottle instead of returning an empty glass bottle ([Issue #37](https://github.com/BMProjects-Development/Gloomy-Rise/issues/37))

</details>

## :three: Recipes

<details>
<summary>Changed (2)</summary>

1. Updated Compact Machines recipes ([Issue #43](https://github.com/BMProjects-Development/Gloomy-Rise/issues/43))
2. Fixed the Fluix Pearl recipe ([Issue #3](https://github.com/BMProjects-Development/Gloomy-Rise/issues/3))

</details>

## :four: Configs

<details>
<summary>Changed (2)</summary>

1. `akashictome-common.toml`: added Cooking for Blockheads books (`no_filter_edition`, `recipe_book`, `crafting_book`) to the whitelist ([Issue #46](https://github.com/BMProjects-Development/Gloomy-Rise/issues/46))
2. `evilcraft-common.toml`: added `mana-and-artifice:.*` to `mob.vengeance_spirit.entityBlacklist` ([Issue #30](https://github.com/BMProjects-Development/Gloomy-Rise/issues/30))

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
