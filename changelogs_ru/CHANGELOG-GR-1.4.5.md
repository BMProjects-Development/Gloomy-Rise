# :exclamation: [Gloomy Rise](https://www.curseforge.com/minecraft/modpacks/gloomyrise) - Обновление 1.4.5

---

Данное обновление сосредоточено на исправлении ошибок, улучшении совместимости модов и правке рецептов.

Полный список изменений представлен ниже.

---

## :one: Моды

<details>
<summary>Добавлено (2)</summary>

1. Gloomy Rise Tweaks (`gr_tweaks` 1.0)
2. Insightful Tooltips ([Issue #11](https://github.com/BMProjects-Development/Gloomy-Rise/issues/11))

</details>

<details>
<summary>Обновлено (1)</summary>

1. Simple Magnets ([Issue #12](https://github.com/BMProjects-Development/Gloomy-Rise/issues/12))

</details>

<details>
<summary>Удалено (2)</summary>

1. Prism ([Issue #11](https://github.com/BMProjects-Development/Gloomy-Rise/issues/11))
2. Legendary Tooltips ([Issue #11](https://github.com/BMProjects-Development/Gloomy-Rise/issues/11))

</details>

## :two: Исправления

<details>
<summary>Исправлено (8)</summary>

1. Исправлен вылет при поиске и просмотре рецептов больше 3×3 / Extended Crafting в книге Mana & Artifice — добавлен патч в Gloomy Rise Tweaks ([Issue #15](https://github.com/BMProjects-Development/Gloomy-Rise/issues/15), [Issue #40](https://github.com/BMProjects-Development/Gloomy-Rise/issues/40))
2. Исправлена ошибка, из-за которой поставленные игроком рунная печь (Runeforge) и стол начертаний (Inscription Table) из Mana & Artifice не выпадали при ломании нижнего или верхнего блока — добавлен патч в Gloomy Rise Tweaks ([Issue #17](https://github.com/BMProjects-Development/Gloomy-Rise/issues/17), [Issue #20](https://github.com/BMProjects-Development/Gloomy-Rise/issues/20))
3. Исправлено разрушение двухблочных столов из Chipped (и других мультиблоков) заклинанием ломания из Mana & Artifice — добавлен `BlockUtilsMixin` в Gloomy Rise Tweaks ([Issue #25](https://github.com/BMProjects-Development/Gloomy-Rise/issues/25))
4. Исправлен сброс/рассинхрон отображения опыта при выходе из Compact Machines (синхронизация `SSetExperiencePacket` при смене измерения) — добавлено в Gloomy Rise Tweaks ([Issue #42](https://github.com/BMProjects-Development/Gloomy-Rise/issues/42))
5. Исправлен краш при убийстве мобов из Mana & Artifice с кольцом мести из EvilCraft (`mana-and-artifice:.*` добавлен в чёрный список `entityBlacklist` духов мести) ([Issue #30](https://github.com/BMProjects-Development/Gloomy-Rise/issues/30))
6. Исправлена невозможность добавить «Книгу о животных» в Akashic Tome ([Issue #10](https://github.com/BMProjects-Development/Gloomy-Rise/issues/10))
7. Исправлена опечатка в текстах квестов (`burned melting stove` / `burned tank`) ([Issue #16](https://github.com/BMProjects-Development/Gloomy-Rise/issues/16))
8. Исправлен крафт бумаги: теперь пузырёк воды опустошается и возвращает стеклянную бутылочку ([Issue #37](https://github.com/BMProjects-Development/Gloomy-Rise/issues/37))

</details>

## :three: Рецепты

<details>
<summary>Изменено (2)</summary>

1. Обновлены рецепты из Compact Machines ([Issue #43](https://github.com/BMProjects-Development/Gloomy-Rise/issues/43))
2. Исправлен крафт изменчивой жемчужины ([Issue #3](https://github.com/BMProjects-Development/Gloomy-Rise/issues/3))

</details>

## :four: Конфиги

<details>
<summary>Изменено (2)</summary>

1. `akashictome-common.toml`: добавлены книги Cooking for Blockheads (`no_filter_edition`, `recipe_book`, `crafting_book`) в белый список ([Issue #46](https://github.com/BMProjects-Development/Gloomy-Rise/issues/46))
2. `evilcraft-common.toml`: добавлено `mana-and-artifice:.*` в `mob.vengeance_spirit.entityBlacklist` ([Issue #30](https://github.com/BMProjects-Development/Gloomy-Rise/issues/30))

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
