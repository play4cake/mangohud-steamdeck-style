<p align="center"><img src="docs/banner.png" alt="mangohud-steamdeck-style" width="100%"></p>

<p align="center"><a href="#english">🇬🇧 English</a> · <a href="#russian">🇷🇺 Русский</a></p>

<p align="center">
  <a href="https://github.com/play4cake/mangohud-steamdeck-style/releases"><img src="https://img.shields.io/github/v/release/play4cake/mangohud-steamdeck-style?style=flat-square&amp;color=7cc4ff&amp;labelColor=231b4a" alt="Release"></a>
  <a href="https://github.com/play4cake/mangohud-steamdeck-style/actions/workflows/ci.yml"><img src="https://img.shields.io/github/actions/workflow/status/play4cake/mangohud-steamdeck-style/ci.yml?branch=main&amp;label=CI&amp;style=flat-square&amp;labelColor=231b4a" alt="CI"></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/play4cake/mangohud-steamdeck-style?style=flat-square&amp;color=a99be0&amp;labelColor=231b4a" alt="License: MIT"></a>
  <img src="docs/badges/mangohud.svg" alt="MangoHud 0.8 or newer">
  <img src="docs/badges/steam-deck-style.svg" alt="Steam Deck style">
  <img src="docs/badges/presets.svg" alt="7 presets">
  <img src="docs/badges/apis.svg" alt="Vulkan, OpenGL, Proton">
  <img src="docs/badges/linux.svg" alt="Linux desktop">
</p>

<a id="contents"></a>

## 📖 Contents · Содержание

| 🇬🇧 English | 🇷🇺 Русский |
| --- | --- |
| [🎮 MangoHud in Steam Deck style](#english) | [🎮 MangoHud в стиле Steam Deck](#russian) |
| [🖼️ Presets](#en-presets) | [🖼️ Пресеты](#ru-presets) |
| [📦 What you need](#en-what-you-need) | [📦 Что нужно](#ru-what-you-need) |
| [🚀 Install](#en-install) | [🚀 Установка](#ru-install) |
| [🕹️ Turn it on in games](#en-games) | [🕹️ Как включить в играх](#ru-games) |
| [⌨️ Keys](#en-keys) | [⌨️ Клавиши](#ru-keys) |
| [🎨 Make it yours](#en-tune) | [🎨 Настроить под себя](#ru-tune) |
| [❓ Problems](#en-problems) | [❓ Если что-то не так](#ru-problems) |
| [📄 License](#en-license) | [📄 Лицензия](#ru-license) |

<a id="english"></a>

# 🎮 MangoHud in Steam Deck style

Ready configs for [MangoHud](https://github.com/flightlessmango/MangoHud), the overlay that shows FPS, temperatures and load in Linux games. The colors and the look are like on the Steam Deck, made for a desktop PC.

Only configs here, nothing to build or install. Copy one file and play. (`tools/` only redraws the pictures of this page.)

<p align="center"><img src="docs/game.png" alt="The normal preset on the screen" width="90%"></p>

<a id="en-presets"></a>
## 🖼️ Presets

### 📊 Normal

The full bar at the top: FPS, 1% low, frame time with a graph, GPU, VRAM, CPU, RAM, Proton version and GameMode. File: [`normal.conf`](presets/normal.conf)

<img src="docs/normal.png" alt="Normal preset" width="100%">

What every number means and how the colours change:

<p align="center"><img src="docs/bar-explained.png" alt="The normal bar with notes: graphics API, FPS, frame time, 1% low, graph, GPU load, temperature and clock, video memory, CPU, RAM, Proton version, GameMode; colour scales for FPS and load" width="100%"></p>

### 🤏 Compact

Only the main things: FPS, frame time, load and temperature of GPU and CPU, VRAM and RAM. File: [`compact.conf`](presets/compact.conf)

<img src="docs/compact.png" alt="Compact preset">

### ➕ More

| Preset | What it is | How it looks |
| --- | --- | --- |
| [`normal-left`](presets/normal-left.conf) | The full bar in the left corner, shorter, without GiB units | <img src="docs/normal-left.png" alt="Normal left preset" width="520"> |
| [`small-font`](presets/small-font.conf) | The same as normal, but thinner | <img src="docs/small-font.png" alt="Small font preset" width="520"> |
| [`minimal-fps`](presets/minimal-fps.conf) | Only FPS and frame time | <img src="docs/minimal-fps.png" alt="Minimal FPS preset" width="260"> |
| [`vertical`](presets/vertical.conf) | A panel in the corner, like level 4 on the Deck. Also average FPS | <img src="docs/vertical.png" alt="Vertical preset" width="420"> |
| [`large-vertical`](presets/large-vertical.conf) | The same panel with big text, for a TV or a stream | <img src="docs/large-vertical.png" alt="Large vertical preset" width="480"> |

All seven side by side:

<p align="center"><img src="docs/presets-compared.png" alt="Table: place on the screen, fields, font size and background of the presets normal, normal-left, small-font, compact, minimal-fps, vertical, large-vertical" width="100%"></p>

The colors tell you when something is wrong. They change smoothly, so in between you see orange or light green:

| | 🟢 green | 🟡 yellow | 🔴 red |
| --- | --- | --- | --- |
| FPS | 100 and more | about 60 | far below 60 |
| GPU and CPU load | close to 0% | about 60% | 90% and more |

> 📸 These are real MangoHud 0.8.4 screenshots on our own demo scene at 1920×1080. The first word is the graphics API. In Proton games it says DXVK or VKD3D, and the Proton version is shown after RAM.

<a id="en-what-you-need"></a>
## 📦 What you need

- 🐧 Linux and MangoHud **0.8** or newer. Check: `mangohud --version`
- 🔤 The **Ubuntu Sans** font. Recent Ubuntu has it already. On other systems write your path in `font_file`. Without the font everything works too, MangoHud takes its built-in one
- 🟩 NVIDIA on Ubuntu or Debian: the MangoHud from `apt` usually shows zeros for the card. Take the [official build](https://github.com/flightlessmango/MangoHud/releases). If the `apt` version is already installed, also run `sudo apt-mark hold mangohud`, or an update can bring it back

<a id="en-install"></a>
## 🚀 Install

```bash
git clone https://github.com/play4cake/mangohud-steamdeck-style.git
cd mangohud-steamdeck-style
mkdir -p ~/.config/MangoHud ~/mangohud-logs
cp --backup=numbered presets/normal.conf ~/.config/MangoHud/MangoHud.conf
```

Already have your own `MangoHud.conf`? It isn't lost: `--backup=numbered` keeps it next to the new one as `MangoHud.conf.~1~`.

Another preset: copy another file from `presets/` the same way and press **Left Shift + F4** in the game. No restart needed.

Just want to try one without copying? Put this in the launch options of one game:

```
MANGOHUD_CONFIGFILE=/full/path/to/presets/compact.conf mangohud %command%
```

<p align="center"><img src="docs/terminal-install.svg" alt="Terminal (drawing): clone, copy the normal preset, switch to vertical with a numbered backup, try compact without copying" width="90%"></p>

<a id="en-games"></a>
## 🕹️ Turn it on in games

- **One Steam game:** Properties → Launch options → `mangohud %command%`
- **A game without Steam:** `mangohud ./game`
- **One game with its own look:** copy a preset to `~/.config/MangoHud/<program name>.conf`, for Windows games `wine-<name without .exe>.conf`

It's better not to set `MANGOHUD=1` for the whole system: the bar can appear in ordinary windows that draw with Vulkan.

<a id="en-keys"></a>
## ⌨️ Keys

| Keys | What they do |
| --- | --- |
| Right Shift + F12 | Hide or show |
| Right Shift + F10 | Go through MangoHud's built-in presets. Keep pressing to come back to this look |
| Left Shift + F4 | Read the config again |
| Left Shift + F2 | Start or stop a CSV log in `~/mangohud-logs` |

<a id="en-tune"></a>
## 🎨 Make it yours

Open `~/.config/MangoHud/MangoHud.conf`, change a line, press Left Shift + F4.

| I want | Change |
| --- | --- |
| Bigger or smaller text | `font_size` |
| More or less see-through | `background_alpha`: `0` is clear, `1` is solid |
| Another corner | `position`: `top-left`, `top-right`, `bottom-left`, `bottom-right`, `top-center`, `bottom-center` |
| Other FPS limits for the colors, for example 30 and 60 | `fps_value=30,60` |
| No GameMode, graph or Proton version | Put `#` before `gamemode`, `frame_timing` or `wine` |
| GPU power in watts | Add `gpu_power`. We left it out because our card doesn't report it |
| Shorter bar | Add `hud_compact`. It also hides the GiB units |

All options: [MangoHud.conf example](https://github.com/flightlessmango/MangoHud/blob/master/data/MangoHud.conf).

<a id="en-problems"></a>
## ❓ Problems

- **GPU shows 0%, 0°C.** Most likely it's the `apt` build without NVIDIA support, see [What you need](#en-what-you-need).
- **The bar is a bit left of the center.** MangoHud 0.8.4 does that with short bars, and `offset_x` has no effect there. For an exact center use `position=top-left` and `offset_x=`(screen width − bar width) / 2. At 1920×1080 that's about `306` for normal and `708` for compact.
- **No bar in a game.** Old 32-bit games need the 32-bit MangoHud library. The official build has it.
- **No logs.** The folder must exist: `mkdir -p ~/mangohud-logs`.
- **Empty space before GameMode.** That's the place for the Proton version, native games don't have one.
- **A real Steam Deck.** In Gaming Mode Steam controls the overlay itself. These presets are for a desktop, we didn't test them on a Deck.

<a id="en-license"></a>
## 📄 License

[MIT](LICENSE). Thanks to [MangoHud](https://github.com/flightlessmango/MangoHud) and its authors.

This is a fan-made set of configs. It isn't connected with Valve or the MangoHud project. Steam Deck is a trademark of Valve Corporation.

<p align="right"><a href="#contents">⬆️ Contents</a></p>

---

<a id="russian"></a>

# 🎮 MangoHud в стиле Steam Deck

Готовые конфиги для [MangoHud](https://github.com/flightlessmango/MangoHud). Это панель поверх игры в Linux, которая показывает FPS, температуры и загрузку. Цвета и вид как на Steam Deck, но сделано для обычного ПК.

Здесь только конфиги, собирать и устанавливать ничего не нужно. Скопировал один файл и играешь. (`tools/` нужен только для картинок этой страницы.)

<p align="center"><img src="docs/game.png" alt="Обычный пресет на экране" width="90%"></p>

<a id="ru-presets"></a>
## 🖼️ Пресеты

### 📊 Обычный

Полная полоска сверху: FPS, 1% low, время кадра с графиком, видеокарта, видеопамять, процессор, оперативная память, версия Proton и GameMode. Файл: [`normal.conf`](presets/normal.conf)

<img src="docs/normal.png" alt="Обычный пресет" width="100%">

Что значит каждое число и как меняются цвета:

<p align="center"><img src="docs/bar-explained.png" alt="Обычная полоска с пояснениями: графический API, FPS, время кадра, 1% low, график, загрузка, температура и частота видеокарты, видеопамять, процессор, RAM, версия Proton, GameMode; шкалы цвета для FPS и загрузки" width="100%"></p>

### 🤏 Компактный

Только главное: FPS, время кадра, загрузка и температура видеокарты и процессора, видеопамять и оперативная память. Файл: [`compact.conf`](presets/compact.conf)

<img src="docs/compact.png" alt="Компактный пресет">

### ➕ Ещё

| Пресет | Что это | Как выглядит |
| --- | --- | --- |
| [`normal-left`](presets/normal-left.conf) | Полная полоска в левом углу, короче, без единиц GiB | <img src="docs/normal-left.png" alt="Пресет слева" width="520"> |
| [`small-font`](presets/small-font.conf) | Как обычный, но тоньше | <img src="docs/small-font.png" alt="Пресет с мелким шрифтом" width="520"> |
| [`minimal-fps`](presets/minimal-fps.conf) | Только FPS и время кадра | <img src="docs/minimal-fps.png" alt="Пресет только FPS" width="260"> |
| [`vertical`](presets/vertical.conf) | Панель в углу, как уровень 4 на Deck. Ещё и средний FPS | <img src="docs/vertical.png" alt="Вертикальный пресет" width="420"> |
| [`large-vertical`](presets/large-vertical.conf) | Та же панель с крупным текстом, для телевизора или стрима | <img src="docs/large-vertical.png" alt="Крупный вертикальный пресет" width="480"> |

Все семь рядом:

<p align="center"><img src="docs/presets-compared.png" alt="Таблица: место на экране, поля, размер шрифта и фон пресетов normal, normal-left, small-font, compact, minimal-fps, vertical, large-vertical" width="100%"></p>

Цвет подсказывает, если что-то не так. Он меняется плавно, поэтому бывают и промежуточные: оранжевый, салатовый:

| | 🟢 зелёный | 🟡 жёлтый | 🔴 красный |
| --- | --- | --- | --- |
| FPS | 100 и больше | около 60 | намного меньше 60 |
| Загрузка видеокарты и процессора | около 0% | около 60% | 90% и больше |

> 📸 Это настоящие скриншоты MangoHud 0.8.4 на нашей демо-сцене в 1920×1080. Первое слово — графический API. В играх через Proton там будет DXVK или VKD3D, а после RAM появится версия Proton.

<a id="ru-what-you-need"></a>
## 📦 Что нужно

- 🐧 Linux и MangoHud **0.8** или новее. Проверить: `mangohud --version`
- 🔤 Шрифт **Ubuntu Sans**. В свежих Ubuntu он уже есть. В других системах впишите свой путь в `font_file`. Без шрифта тоже всё работает, MangoHud возьмёт встроенный
- 🟩 NVIDIA в Ubuntu или Debian: MangoHud из `apt` обычно показывает по видеокарте нули. Возьмите [официальную сборку](https://github.com/flightlessmango/MangoHud/releases). Если версия из `apt` уже стоит, выполните ещё `sudo apt-mark hold mangohud`, иначе обновление может её вернуть

<a id="ru-install"></a>
## 🚀 Установка

```bash
git clone https://github.com/play4cake/mangohud-steamdeck-style.git
cd mangohud-steamdeck-style
mkdir -p ~/.config/MangoHud ~/mangohud-logs
cp --backup=numbered presets/normal.conf ~/.config/MangoHud/MangoHud.conf
```

Уже есть свой `MangoHud.conf`? Он не пропадёт: благодаря `--backup=numbered` старый файл останется рядом под именем `MangoHud.conf.~1~`.

Другой пресет: так же скопируйте другой файл из `presets/` и нажмите в игре **левый Shift + F4**. Перезапускать игру не нужно.

Хотите попробовать без копирования? Впишите это в параметры запуска одной игры:

```
MANGOHUD_CONFIGFILE=/полный/путь/к/presets/compact.conf mangohud %command%
```

<p align="center"><img src="docs/terminal-install.svg" alt="Терминал (рисунок): клонирование, копирование обычного пресета, переход на vertical с нумерованной копией, проба compact без копирования" width="90%"></p>

<a id="ru-games"></a>
## 🕹️ Как включить в играх

- **Одна игра в Steam:** Свойства → Параметры запуска → `mangohud %command%`
- **Игра без Steam:** `mangohud ./game`
- **Свой вид для одной игры:** скопируйте пресет в `~/.config/MangoHud/<имя программы>.conf`, для игр Windows — `wine-<имя без .exe>.conf`

Не стоит включать `MANGOHUD=1` для всей системы: полоска может появиться в обычных окнах, которые рисуются через Vulkan.

<a id="ru-keys"></a>
## ⌨️ Клавиши

| Клавиши | Что делают |
| --- | --- |
| Правый Shift + F12 | Спрятать или показать |
| Правый Shift + F10 | Листать встроенные пресеты MangoHud. Листайте дальше, чтобы вернуться к этому виду |
| Левый Shift + F4 | Перечитать конфиг |
| Левый Shift + F2 | Начать или остановить запись CSV в `~/mangohud-logs` |

<a id="ru-tune"></a>
## 🎨 Настроить под себя

Откройте `~/.config/MangoHud/MangoHud.conf`, поменяйте строку, нажмите левый Shift + F4.

| Хочу | Что менять |
| --- | --- |
| Текст крупнее или мельче | `font_size` |
| Прозрачнее или плотнее | `background_alpha`: `0` — прозрачно, `1` — сплошной фон |
| Другой угол | `position`: `top-left`, `top-right`, `bottom-left`, `bottom-right`, `top-center`, `bottom-center` |
| Другие границы FPS для цветов, например 30 и 60 | `fps_value=30,60` |
| Без GameMode, графика или версии Proton | Поставьте `#` перед `gamemode`, `frame_timing` или `wine` |
| Мощность видеокарты в ваттах | Добавьте `gpu_power`. У нас её нет, потому что наша карта её не отдаёт |
| Полоску короче | Добавьте `hud_compact`. Заодно пропадут единицы GiB |

Все параметры: [пример MangoHud.conf](https://github.com/flightlessmango/MangoHud/blob/master/data/MangoHud.conf).

<a id="ru-problems"></a>
## ❓ Если что-то не так

- **Видеокарта показывает 0%, 0°C.** Скорее всего, это сборка из `apt` без поддержки NVIDIA, см. [Что нужно](#ru-what-you-need).
- **Полоска чуть левее центра.** Так MangoHud 0.8.4 ставит короткие полоски, и `offset_x` там не действует. Для точного центра: `position=top-left` и `offset_x=`(ширина экрана − ширина полоски) / 2. Для 1920×1080 это примерно `306` для обычного и `708` для компактного.
- **В игре нет полоски.** Старым 32-битным играм нужна 32-битная библиотека MangoHud. В официальной сборке она есть.
- **Нет логов.** Папка должна существовать: `mkdir -p ~/mangohud-logs`.
- **Пустое место перед GameMode.** Это место для версии Proton, у нативных игр для Linux её нет.
- **Настоящий Steam Deck.** В игровом режиме панелью управляет сам Steam. Эти пресеты для обычного ПК, на Deck мы их не проверяли.

<a id="ru-license"></a>
## 📄 Лицензия

[MIT](LICENSE). Спасибо [MangoHud](https://github.com/flightlessmango/MangoHud) и его авторам.

Это любительский набор конфигов, он не связан с Valve и проектом MangoHud. Steam Deck — товарный знак Valve Corporation.

<p align="right"><a href="#contents">⬆️ Содержание</a></p>
