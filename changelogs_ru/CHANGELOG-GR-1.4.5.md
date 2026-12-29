# :exclamation: [Gloomy Rise](https://www.curseforge.com/minecraft/modpacks/gloomyrise) - Обновление 1.4.5

---

Данное обновление сосредоточено на исправлении ошибок, улучшении совместимости модов, правке квестов, рецептов и конфигурации сборки.

Полный список изменений представлен ниже.

---

## :one: Моды

<details>
<summary>Добавлено (5)</summary>

1. Gloomy Rise Tweaks (`gr_tweaks` 1.0)
2. Insightful Tooltips ([Issue #11](https://github.com/BMProjects-Development/Gloomy-Rise/issues/11))
3. CraftPresence (`2.7.1`) ([Issue #47](https://github.com/BMProjects-Development/Gloomy-Rise/issues/47))
4. UniLib (`1.2.1`) *(зависимость CraftPresence)*
5. Default Options (`12.2.1`) ([Issue #47](https://github.com/BMProjects-Development/Gloomy-Rise/issues/47))

</details>

<details>
<summary>Обновлено / Откачено (2)</summary>

1. Simple Magnets — обновлено ([Issue #12](https://github.com/BMProjects-Development/Gloomy-Rise/issues/12))
2. Industrial Foregoing — откат до `3.2.14.7-19` *(восстановлено отображение рабочей зоны механизмов и работа Infinity Nuke)*

</details>

<details>
<summary>Удалено (2)</summary>

1. Prism ([Issue #11](https://github.com/BMProjects-Development/Gloomy-Rise/issues/11))
2. Legendary Tooltips ([Issue #11](https://github.com/BMProjects-Development/Gloomy-Rise/issues/11))

</details>

## :two: Исправления

<details>
<summary>Исправлено (15)</summary>

1. Исправлен вылет при поиске и просмотре рецептов больше 3×3 / Extended Crafting в книге Mana & Artifice — `Recipe3x3Mixin` в Gloomy Rise Tweaks ([Issue #15](https://github.com/BMProjects-Development/Gloomy-Rise/issues/15), [Issue #40](https://github.com/BMProjects-Development/Gloomy-Rise/issues/40))
2. Исправлена ошибка, из-за которой поставленные игроком рунная печь (Runeforge) и стол начертаний (Inscription Table) из Mana & Artifice не выпадали при ломании нижнего или верхнего блока — `WaterloggableBlockWithOffsetMixin` + `FillerBlockMixin` в Gloomy Rise Tweaks ([Issue #17](https://github.com/BMProjects-Development/Gloomy-Rise/issues/17), [Issue #20](https://github.com/BMProjects-Development/Gloomy-Rise/issues/20))
3. Исправлено разрушение двухблочных столов из Chipped (и других мультиблоков) заклинанием ломания (Break) из Mana & Artifice — `BlockUtilsMixin` в Gloomy Rise Tweaks ([Issue #25](https://github.com/BMProjects-Development/Gloomy-Rise/issues/25))
4. Исправлена задача Oculus Tier 2 `Craft an Unfired Rune Plate` при крафте через Create Mechanical Crafting — Gloomy Rise Tweaks ([Issue #28](https://github.com/BMProjects-Development/Gloomy-Rise/issues/28))
5. Добавлена подстраховка задачи Oculus Tier 3 `Reach the Nether` при входе в мир внутри Незера — Gloomy Rise Tweaks
6. Исправлен сброс/рассинхрон отображения опыта при выходе из Compact Machines (`SSetExperiencePacket` при смене измерения) — Gloomy Rise Tweaks ([Issue #42](https://github.com/BMProjects-Development/Gloomy-Rise/issues/42))
7. Устранён спам `NumberFormatException` в `latest.log` от Insightful Tooltips на тултипах зелий/пуль/стрел Reliquary — `InsightfulTooltipsMixin` в Gloomy Rise Tweaks
8. Исправлен краш при убийстве мобов из Mana & Artifice с кольцом мести из EvilCraft (`mana-and-artifice:.*` добавлен в `entityBlacklist` духов мести) ([Issue #30](https://github.com/BMProjects-Development/Gloomy-Rise/issues/30))
9. Исправлен дюп тёмных кристаллов EvilCraft через разбор `evilcraft:obscured_glass` в Cyclic Uncrafter ([Issue #24](https://github.com/BMProjects-Development/Gloomy-Rise/issues/24))
10. Исправлен дюп красителя через разбор окрашенных лифтов (`elevatorid:redye_*`) в Cyclic Uncrafter ([Issue #35](https://github.com/BMProjects-Development/Gloomy-Rise/issues/35))
11. Исправлен крафт бумаги: теперь пузырёк воды опустошается и возвращает стеклянную бутылочку ([Issue #37](https://github.com/BMProjects-Development/Gloomy-Rise/issues/37))
12. Исправлена невозможность добавить «Книгу о животных» и книги Cooking for Blockheads в Akashic Tome ([Issue #10](https://github.com/BMProjects-Development/Gloomy-Rise/issues/10), [Issue #46](https://github.com/BMProjects-Development/Gloomy-Rise/issues/46))
13. Исправлены 12 достижений крафта Integrated Dynamics для корректного засчитывания в не-ванильных верстаках (`cyclopscore:item_crafted` → `minecraft:inventory_changed`) ([Issue #41](https://github.com/BMProjects-Development/Gloomy-Rise/issues/41))
14. Добавлены отсутствующие переводы EN/RU для всех 3 биомов The Graveyard (`haunted_forest`, `haunted_lakes`, `eroded_haunted_forest`)
15. Удалены личные закладки `config/jei/bookmarks.ini` и остаточный `config/legendarytooltips-common.toml` ([Issue #47](https://github.com/BMProjects-Development/Gloomy-Rise/issues/47))

</details>

## :three: Рецепты

<details>
<summary>Изменено (2)</summary>

1. Обновлены рецепты из Compact Machines ([Issue #43](https://github.com/BMProjects-Development/Gloomy-Rise/issues/43))
2. Исправлен крафт изменчивой жемчужины ([Issue #3](https://github.com/BMProjects-Development/Gloomy-Rise/issues/3))

</details>

## :four: Квесты и локализация

<details>
<summary>Изменено (8)</summary>

1. Добавлен `match_nbt: true` для квестов чертежей Immersive Engineering (`molds` и `components`) ([Issue #19](https://github.com/BMProjects-Development/Gloomy-Rise/issues/19))
2. В главе *Magic Foundations* заменён `Book of Rote` на `Spell Book` и поправлено описание EN/RU ([Issue #22](https://github.com/BMProjects-Development/Gloomy-Rise/issues/22))
3. В квесте *Squeezer* (IE) заменён `steel_scaffolding_grate_top` на стандартный `steel_scaffolding_standard`
4. Исправлено описание квеста *Helium Flamingo* EN/RU ([Issue #26](https://github.com/BMProjects-Development/Gloomy-Rise/issues/26))
5. Исправлена опечатка в квесте *Elementium Ingot* (`Слиткок` → `Слиток`) ([Issue #27](https://github.com/BMProjects-Development/Gloomy-Rise/issues/27))
6. Исправлено описание квеста *Vellum* (`skin` → `leather`) ([Issue #39](https://github.com/BMProjects-Development/Gloomy-Rise/issues/39))
7. Исправлено описание квеста *Rockcutter Blade* EN/RU (`sawmill` → `Buzzsaw`)
8. Исправлена опечатка `burned melting stove` / `burned tank` ([Issue #16](https://github.com/BMProjects-Development/Gloomy-Rise/issues/16))

</details>

## :five: Конфиги

<details>
<summary>Изменено (5)</summary>

1. `cyclic.toml`: отключено зачарование Multi-Jump (`launch = false`) ([Issue #18](https://github.com/BMProjects-Development/Gloomy-Rise/issues/18)), заблокированы дюпы в Uncrafter ([Issue #24](https://github.com/BMProjects-Development/Gloomy-Rise/issues/24), [Issue #35](https://github.com/BMProjects-Development/Gloomy-Rise/issues/35))
2. `evilcraft-common.toml`: добавлено `mana-and-artifice:.*` в `mob.vengeance_spirit.entityBlacklist` ([Issue #30](https://github.com/BMProjects-Development/Gloomy-Rise/issues/30))
3. `akashictome-common.toml`: добавлены книги Cooking for Blockheads (`no_filter_edition`, `recipe_book`, `crafting_book`) ([Issue #46](https://github.com/BMProjects-Development/Gloomy-Rise/issues/46))
4. `craftpresence.json`: настроен статус Discord для Gloomy Rise ([Issue #47](https://github.com/BMProjects-Development/Gloomy-Rise/issues/47))
5. `defaultoptions/`: сохранены дефолтные настройки (включая ресурспаки) ([Issue #47](https://github.com/BMProjects-Development/Gloomy-Rise/issues/47))

</details>

## :warning: Известные проблемы

<details>
<summary>Список (2)</summary>

1. При нажатии `Shift` в настройках управления при первом запуске игра может вылететь ([Issue #7](https://github.com/BMProjects-Development/Gloomy-Rise/issues/7))
2. Иногда при ломании сундуков из Iron Chests может пропадать текстура ([Issue #14](https://github.com/BMProjects-Development/Gloomy-Rise/issues/14))

</details>

---

## 💬 Обратная связь

Если у Вас есть вопросы, предложения или Вы нашли ошибку - будем рады Вашей обратной связи:

- [Telegram](https://t.me/BMProjects)
- [Discord](https://discord.gg/9GWKBVw3Ty)   
- [GitHub](https://github.com/BMProjects-Development/Gloomy-Rise/issues)

Также там Вы можете следить за разработкой и будущими обновлениями сборки.

💖 Если Вы хотите поддержать разработку и получить доступ к дополнительному контенту, а также к закулисью разработки:
- [Boosty](https://boosty.to/barmaxx)
