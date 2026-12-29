<div align="center">

# 📦 DIST Ecosystem
*Проєктую й супроводжую backup, моніторинг, self-hosted сервіси та десктоп-застосунки. DIST — власна екосистема з 27 проєктів для Linux, Windows, macOS і Web.*

<br/>

[![DIST Hub](https://img.shields.io/badge/DIST_Hub-27_Projects-059669?style=for-the-badge&logo=github&logoColor=white)](https://ajjs1ajjs.github.io/dist/)
[![Email](https://img.shields.io/badge/Email-Contact-ea4335?style=for-the-badge&logo=gmail&logoColor=white)](mailto:yaroslav.andreichuk@gmail.com)
[![Telegram](https://img.shields.io/badge/Telegram-Contact-229ED9?style=for-the-badge&logo=telegram&logoColor=white)](https://t.me/Andreichuk_Yaroslav)

[Інфраструктура](#infra) · [Десктоп](#desktop) · [Відкритий код](#open) · [Боти](#bots) · [Ігри, PWA та курси](#more) · [Послуги](#services) · [English](#english)

</div>

---

**[DIST Hub](https://ajjs1ajjs.github.io/dist/)** — основна вітрина зі скриншотами, цінами, інструкціями та завантаженнями. Релізи, опубліковані в DIST, мають контрольні суми `SHA-256`, а вбудовані оновлення KubeLens, RDM, Vilno VPN і NetScope перевіряють цифровий підпис. Платні програми звертаються до сервера ліцензій для активації та перевірки ключа.

<a id="infra"></a>

### 🖥️ Інфраструктура · платна ліцензія

| Продукт | Призначення | Платформа | Стек |
| :--- | :--- | :--- | :--- |
| **[BCK](https://ajjs1ajjs.github.io/dist/p/bck/)** | Резервне копіювання й аварійне відновлення: демон `bckd`, агент, CLI, proxy та вебконсоль з інкрементальними зліпками | Linux | `Rust` `TypeScript` |
| **[PyMon NOC](https://ajjs1ajjs.github.io/dist/p/pymon/)** | Моніторинг інфраструктури: NOC-дашборд, SLA, дебансинг алертів, `node_exporter` і Telegram | Linux | `Go` `React` |
| **[MyGit](https://ajjs1ajjs.github.io/dist/p/mygit/)** | Легкий self-hosted Git-сервер, що встановлюється однією командою | Linux | `Go` `Vue` `SQLite` |
| **[Uptime Monitor](https://ajjs1ajjs.github.io/dist/p/uptime/)** | Перевірки HTTP, TCP і SSL, сповіщення та SLA-статистика | Linux | `Go` `React` `SQLite` |

<a id="desktop"></a>

### 💻 Десктоп і браузер · платна ліцензія

| Продукт | Призначення | Платформа | Стек |
| :--- | :--- | :--- | :--- |
| **[KubeLens](https://ajjs1ajjs.github.io/dist/p/kubelens/)** | Kubernetes IDE: ворклоади, стрім логів, Helm-релізи та топологія кластера | Windows, macOS | `Rust` `Tauri` `React` |
| **[RDM Manager](https://ajjs1ajjs.github.io/dist/p/rdm/)** | SSH, RDP і тунелі в одному вікні з шифруванням ключів | Windows, macOS | `Rust` `Tauri` `React` `SQLite` |
| **[NetScope Enterprise](https://ajjs1ajjs.github.io/dist/p/netscope/)** | Офлайн-інвентаризація мережі: сканування підмереж, AD/LDAP, карта топології | Windows, macOS | `Python` `JavaScript` |
| **[Vilno VPN](https://ajjs1ajjs.github.io/dist/p/vilno/)** | VPN-клієнт на OpenVPN із каталогом серверів VPN Gate | Windows | `Rust` `Tauri` |
| **[DiskCleaner](https://ajjs1ajjs.github.io/dist/p/diskcleaner/)** | Очищення диска від кешів, temp і залишків збірок без встановлення | Windows | `Python` |
| **[MacScrean](https://ajjs1ajjs.github.io/dist/p/macscrean/)** | Швидкі скриншоти з лупою, OCR, закріпленням поверх вікон і редактором | macOS | `Swift` |
| **[Tidyring](https://ajjs1ajjs.github.io/dist/p/tidyring/)** | Очищення Mac: кеші, великі файли, програми та автозавантаження | macOS | `Swift` |
| **[Nocturne](https://ajjs1ajjs.github.io/dist/p/nocturne/)** | Темний режим для сайтів без білого спалаху під час завантаження | Chrome | `TypeScript` |

<a id="open"></a>

### 🔓 Відкритий код · безкоштовно

| Продукт | Призначення | Платформа | Стек |
| :--- | :--- | :--- | :--- |
| **[WPods](https://ajjs1ajjs.github.io/dist/p/wpods/)** | Функції AirPods на Windows 11 без Test Mode + фікс MediaTek MT7921 (форк, GPL-3.0) | Windows | `C# (.NET)` |
| **[Claude Switch](https://ajjs1ajjs.github.io/dist/p/claude-switch/)** | Перемикач акаунтів Claude Desktop у треї з перенесенням чатів і лімітами 5h/week (форк, Apache-2.0) | Windows, macOS | `Go` |
| **[Codex Switch](https://ajjs1ajjs.github.io/dist/p/codex-switch/)** | Перемикач акаунтів Codex Desktop зі шкалами залишку лімітів (форк, MIT) | Windows, macOS | `Swift` `C# (.NET)` |

<a id="bots"></a>

### 🤖 Telegram-боти · безкоштовно

| Продукт | Призначення | Стек |
| :--- | :--- | :--- |
| **[Світло ІФ](https://ajjs1ajjs.github.io/dist/p/svitlo-if/)** | Текстові графіки відключень, інтерактивний мінізастосунок і сповіщення для кількох адрес в Івано-Франківську та області | `Cloudflare Workers` `D1` `TypeScript` |
| **[@film_uabot](https://ajjs1ajjs.github.io/dist/p/film-uabot/)** | Telegram-бот агрегації легальних кіноплатформ України зі скорингом і Smart-Redirect у Chrome | `Cloudflare Workers` `D1` `TypeScript` |

<a id="more"></a>

### 🎮 Ігри, PWA та курси · безкоштовно

- **Ігри:** [GravityShift](https://ajjs1ajjs.github.io/dist/p/games/) · [Gigaball](https://ajjs1ajjs.github.io/dist/p/gigaball/) · [Крила архіпелагу](https://ajjs1ajjs.github.io/dist/p/wings-archipelago/) · [П'ять побачень до світанку](https://ajjs1ajjs.github.io/dist/p/five-dates-till-dawn/)
- **PWA:** [Gym Tracker](https://ajjs1ajjs.github.io/dist/p/gym/) — офлайн-трекер тренувань · [Game Sales Radar](https://ajjs1ajjs.github.io/dist/p/sales/) — знижки на ігри
- **Курси:** [Slovenčina 0→B2](https://ajjs1ajjs.github.io/dist/p/slovakia/) · [English B2](https://ajjs1ajjs.github.io/dist/p/english-b2/)

<a id="services"></a>

### 🤝 Послуги

Беру комерційні задачі: DevOps / SRE та Linux, десктоп-застосунки, Telegram-боти й автоматизація, сайти. Приклади клієнтських сайтів: [PPU Protection](https://www.ppu-protection.com/) і [UNIS SUN](https://unis.com.ua/). Для обговорення пишіть на [email](mailto:yaroslav.andreichuk@gmail.com) або в [Telegram](https://t.me/Andreichuk_Yaroslav).

---

### 🛠️ Технологічний стек

| Напрям | Технології та інструменти |
| :--- | :--- |
| **Cloud & Інфраструктура** | `Kubernetes` `Docker` `CI/CD` `Cloudflare Workers` `Linux` `Prometheus / Monitoring` |
| **Мови програмування** | `Go` `Rust` `TypeScript` `Python` `Swift` `C# (.NET)` `JavaScript` `SQL` `Bash` |
| **Frontend & Desktop** | `Tauri` `React` `Vue` `Svelte` `PWA` `HTML5 / CSS3` |
| **Бази даних & Сховища** | `SQLite` `PostgreSQL` `Cloudflare D1` |

---

<a id="english"></a>

<details>
<summary><b>🇬🇧 English summary</b></summary>

<br/>

I design and operate backups, monitoring, self-hosted services and desktop apps. **[DIST Hub](https://ajjs1ajjs.github.io/dist/)** is the main storefront for my 27 projects for Linux, Windows, macOS and the Web, with screenshots, prices and downloads.

| Group | Products |
| :--- | :--- |
| **Infrastructure** (paid) | [BCK](https://ajjs1ajjs.github.io/dist/p/bck/) backup · [PyMon NOC](https://ajjs1ajjs.github.io/dist/p/pymon/) monitoring · [MyGit](https://ajjs1ajjs.github.io/dist/p/mygit/) Git server · [Uptime Monitor](https://ajjs1ajjs.github.io/dist/p/uptime/) |
| **Desktop & browser** (paid) | [KubeLens](https://ajjs1ajjs.github.io/dist/p/kubelens/) · [RDM Manager](https://ajjs1ajjs.github.io/dist/p/rdm/) · [NetScope](https://ajjs1ajjs.github.io/dist/p/netscope/) · [Vilno VPN](https://ajjs1ajjs.github.io/dist/p/vilno/) · [DiskCleaner](https://ajjs1ajjs.github.io/dist/p/diskcleaner/) · [MacScrean](https://ajjs1ajjs.github.io/dist/p/macscrean/) · [Tidyring](https://ajjs1ajjs.github.io/dist/p/tidyring/) · [Nocturne](https://ajjs1ajjs.github.io/dist/p/nocturne/) |
| **Open source** (free) | [WPods](https://ajjs1ajjs.github.io/dist/p/wpods/) · [Claude Switch](https://ajjs1ajjs.github.io/dist/p/claude-switch/) · [Codex Switch](https://ajjs1ajjs.github.io/dist/p/codex-switch/) |
| **Bots, games, PWAs, courses** (free) | See the [full catalog](https://ajjs1ajjs.github.io/dist/) |

Releases published in DIST include `SHA-256` checksums. Paid apps contact the license server to activate and verify their keys.

**Available for hire:** DevOps / SRE, desktop apps, Telegram bots and websites. [Email](mailto:yaroslav.andreichuk@gmail.com) · [Telegram](https://t.me/Andreichuk_Yaroslav)

</details>
