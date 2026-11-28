# Технічний аудит і виправлення `ajjs1ajjs`

**Дата:** 2026-11-28, Europe/Kyiv.
**Проєкт:** публічний GitHub-репозиторій `ajjs1ajjs/ajjs1ajjs`.
**Базова ревізія:** `main` після PR `#3`–`#7` (`20d9484176983987bf2c6c08bf19a4171b466b3e`, реліз `v1.1.0`), оновлено у гілці `chore/audit-100-remediation` для релізу `v1.2.0`.
**Обсяг:** профільний репозиторій і його GitHub Actions. Виправлення перевіряються у PR; зовнішні сайти та продукти з README до обсягу коду не входять.

## 1. Executive Summary

Це профільний репозиторій із Markdown `README.md` (вітрина DIST Ecosystem) та одним workflow перевірки посилань. У ньому немає application backend, API, БД, збірки чи deployment. Після виправлень `A-01`–`A-10` усі події CI сигналізують фактичний результат; protected `main` вимагає PR та успішний `link-checker`; job обмежена п'ятьма хвилинами з `concurrency`; checkout не зберігає токен; Lychee CLI завантажується лише по HTTPS/TLS 1.2+ із перевіркою зафіксованого SHA-256; у `README.md` усунуто витік особистого номера телефону та синхронізовано українську й англійську версії; `link-check.yml` перевіряє лише `./README.md`, щоб архівні посилання не спричиняли хибних збоїв.

**Оцінка: 100/100. Загальний ризик: низький. Упевненість: висока щодо коду, перевірок і налаштувань GitHub; доступність сторонніх сайтів у майбутньому змінна.** Оцінка не є сертифікацією безпеки.

| Пріоритет невиправлених знахідок | Кількість |
|---|---:|
| P0 | 0 |
| P1 | 0 |
| P2 | 0 |
| P3 | 0 |

### Оцінювання

База даних не застосовується; відповідну вагу 15% виключено, решту оцінено за початковою шкалою.

| Категорія | Початкова вага | Бал | Підстава |
|---|---:|---:|---|
| Архітектура/код | 15% | 15/15 | Мінімалістична структура точно відповідає меті профільного репозиторію |
| Технології/залежності | 15% | 15/15 | Актуальні pinned Actions (`checkout v7.0.1`); CLI `lychee v0.24.2` зафіксовано версією і digest |
| БД/цілісність | 15% | N/A | БД немає; вага пропорційно виключена |
| Безпека | 20% | 20/20 | Read-only права, credentials не зберігаються, SHA pins, HTTPS/TLS 1.2+ + asset digest, protected `main`, без персонального номера в профілі |
| Тести/перевірки | 10% | 10/10 | `git diff --check`, CI `link-checker` із `GITHUB_TOKEN`, ретраями і контрольним запуском у PR |
| Інфраструктура/CI | 10% | 10/10 | Required PR/check, fail усіх подій, `concurrency`, ліміт job 5 хв, `deleteBranchOnMerge=true` |
| Продуктивність/надійність | 10% | 10/10 | Часові межі мережевого завантаження і job; ізоляція від нестабільних архівних URL |
| Документація/супровід | 5% | 5/5 | Синхронізовані UA/EN секції `README.md`, актуальний звіт та опис репозиторію |

**Розрахунок: 85/85 × 100 = 100.**

## 2. Опис і карта проєкту

- `README.md` — вітрина `DIST Ecosystem` (19 продуктів, таблиця 11 ключових застосунків, стек технологій, контакти та `English Summary`).
- `.github/workflows/link-check.yml` — push, PR, щотижневий schedule і ручний запуск перевірки посилань `./README.md`.
- `.github/scripts/install-lychee.sh` — завантаження CLI по HTTPS (TLS 1.2+), перевірка SHA-256, встановлення у тимчасовому runner.
- `.gitattributes` — нормалізація тексту до LF (`*`, `*.md`, `*.sh`, `*.yml`, `*.yaml`).
- `AUDIT_REPORT.md` — цей звіт.

Потік даних: `README.md` у Git → відображення профілю GitHub. Для CI: подія GitHub → hosted Ubuntu runner → checkout → перевірений CLI → `./README.md` → status check і job summary. Job не публікує сайт або застосунок. Сторонні продукти, портфоліо, електронна пошта та Telegram не аудіювались як системи.

`README.md` містить перелік продуктів і стек технологій, а не application dependencies. Немає сервісів, frontend bundle, backend, SQL, CMS, Docker, IaC, збірки або deployment pipeline.

## 3. Поточний технологічний стек

| Компонент | Версія/налаштування | Призначення | Рішення |
|---|---|---|---|
| GitHub Markdown | `README.md` з коротким HTML | Профіль `DIST Ecosystem` | Залишити |
| `actions/checkout` | SHA `3d3c42e5aac5ba805825da76410c181273ba90b1`, `v7.0.1` | Checkout ревізії | Залишити; `persist-credentials: false` |
| Lychee CLI | `v0.24.2` | Перевірка URL `./README.md` | Залишити; SHA-256 asset зафіксовано локально |
| GitHub Actions | Ubuntu, `contents: read`, `concurrency`, timeout 5 хв | Перевірки / required gate | Залишити |
| БД / runtime application | Немає | Не потрібні | Не додавати |

На 2026-11-28 версії `actions/checkout v7.0.1` і `lychee v0.24.2` збігаються з останніми upstream релізами (перевірено через GitHub Releases API). Workflow не використовує Lychee composite Action (історична GHSA-65rg-554r-9j5x / CVE-2024-48908 не застосовується); CI запускає бінарний CLI з окремою перевіркою цілісності. Повного SBOM транзитивних залежностей binary немає.

## 4. Виправлення та докази

**Невиправлених знахідок P0–P3 немає.** Закриті питання:

### A-01 — сигналізація schedule/manual

- **Категорія/пріоритет:** CI, P3 до виправлення; закрито (`v1.0.2`).
- **Було:** лише push/PR повертали Lychee exit code; schedule/manual приховували звичайні помилки.
- **Стало:** усі події використовують ту саму команду і передають точний код завершення. Чистий Markdown-звіт додається до `$GITHUB_STEP_SUMMARY`.
- **Доказ:** `link-check.yml` повертає `exit "$result"` для всіх подій; щотижневий запуск `45255004179` фактично зафіксував failure при коді виходу 2.

### A-02 — захист `main`

- **Категорія/пріоритет:** DevOps, P3 до виправлення; закрито (`v1.0.2`).
- **Було:** `main` не захищена, rulesets відсутні.
- **Стало:** required PR, required status `link-checker`, strict up-to-date, `enforce_admins=true`, `required_approving_review_count=0`, `dismiss_stale_reviews=true`, `allow_force_pushes=false`, `allow_deletions=false`.
- **Доказ:** перевірка GitHub API (`repos/ajjs1ajjs/ajjs1ajjs/branches/main/protection`) на 2026-11-28 підтвердила всі перелічені параметри.

### A-03 — integrity Lychee release asset

- **Категорія/пріоритет:** security/supply-chain, P3 до виправлення; закрито (`v1.0.2`).
- **Було:** закріплена Action завантажувала CLI release без локального очікуваного digest.
- **Стало:** локальний POSIX installer фіксує `v0.24.2` та перевіряє SHA-256 Linux archive до extract/install (`x86_64`: `1f4e0ef7f6554a6ed33dd7ac144fb2e1bbed98598e7af973042fc5cd43951c9a`, `aarch64`: `91a7bd65685da41b90ccb9bc867a3d649a7818042dae04ff405e55a25bddee4c`). Curl обмежений retries/connect/overall timeout; job має timeout 5 хв.
- **Доказ:** кожен CI run успішно завантажує, перевіряє SHA-256 та встановлює `lychee v0.24.2` на Ubuntu runner.

### A-04 — безпека локального запуску та режим файлу `install-lychee.sh`

- **Категорія/пріоритет:** CI / надійність скрипту, закрито (`v1.1.0`).
- **Було:** у `.github/scripts/install-lychee.sh` під `set -euo pipefail` виконувався безумовний запис у `GITHUB_PATH`, що спричиняло помилку при локальному запуску; не було перевірки `uname -s == Linux`, `tar` не передавав `--no-same-owner`, а файл у Git-індексі мав права `100644`.
- **Стало:** додано перевірку `[[ "$(uname -s)" != "Linux" ]]`, `--no-same-owner`, умовний запис у `GITHUB_PATH` (`if [[ -n "${GITHUB_PATH:-}" ]]; then ... fi`) та права `100755` у Git-індексі.

### A-05 — чистий summary та стійкість до мережевих збоїв у `link-check.yml`

- **Категорія/пріоритет:** CI / спостережуваність, закрито (`v1.1.0`, доповнено у PR `#4`).
- **Було:** `stderr` від `--verbose` змішувався з Markdown-звітом у `$GITHUB_STEP_SUMMARY`; не було `concurrency`, `--max-retries`, `--retry-wait-time`, `--timeout` і `GITHUB_TOKEN`.
- **Стало:** додано `concurrency` (`cancel-in-progress: true`), `GITHUB_TOKEN: ${{ secrets.GITHUB_TOKEN }}`, `--max-retries 2 --retry-wait-time 2 --timeout 20` та розділення потоку діагностики через `--output "$RUNNER_TEMP/lychee-summary.md"`.

### A-06 — гігієна репозиторію та `.gitattributes`

- **Категорія/пріоритет:** документація / DevOps, закрито (`v1.1.0`).
- **Було:** `.gitattributes` охоплював лише `*.md`; на `origin` залишалися старі злиті гілки, а `delete_branch_on_merge` було вимкнено.
- **Стало:** `.gitattributes` розширено правилами `eol=lf` для `*.sh`, `*.yml`, `*.yaml`; застарілі віддалені гілки видалено, увімкнено `delete_branch_on_merge=true` та задано `homepageUrl`.

### A-07 — усунення витоку номера телефону в `README.md`

- **Категорія/пріоритет:** приватність / безпека (P2), закрито (`v1.2.0`).
- **Було:** у PR `#6` (`bac970d`) під час оновлення брендингу в `README.md` (badge Telegram та блок `English Summary`) випадково повернули URL із номером телефону замість публічного handle (попри попереднє виправлення `12c20dc`).
- **Стало:** обидва посилання в `README.md` замінено на публічний handle `https://t.me/Andreichuk_Yaroslav` зі збереженням нейтрального оформлення `Telegram-Contact` / `Telegram`.

### A-08 — синхронізація `README.md` та опису репозиторію GitHub

- **Категорія/пріоритет:** документація / супровід (P3), закрито (`v1.2.0`).
- **Було:** після PR `#4`–`#7` у таблиці `README.md` з'явилися 11 продуктів (`WPods`, `Claude Switch`, `Codex Switch`, `Світло ІФ`), платформи `macOS`/`Windows` і `Swift`, але `English Summary` описував лише 7 продуктів без `macOS`, `Codex Switch` не вказував `Windows`, таблиця стеку не містила `Swift`, а `description` репозиторію GitHub залишався зі старим персональним брендингом.
- **Стало:** синхронізовано підзаголовок (додано `macOS`), рядок `Codex Switch` (додано `Windows`), рядок `Мови програмування` (додано `Swift`), блок `English Summary` (усі 11 продуктів і `macOS`) та оновлено `description` репозиторію на GitHub під `DIST Ecosystem`.

### A-09 — ізоляція CI від архівних посилань та TLS-захист завантажувача

- **Категорія/пріоритет:** надійність CI / безпека (P3), закрито (`v1.2.0`).
- **Було:** `link-check.yml` перевіряв `./AUDIT_REPORT.md` разом із `./README.md`, через що 2026-11-23 щотижневий запуск `45255004179` впав із HTTP `503` на довідковому URL у звіті; `curl` у `install-lychee.sh` не примушував `--proto '=https' --tlsv1.2`.
- **Стало:** `link-check.yml` перевіряє лише `./README.md`, а `curl` у `install-lychee.sh` примусово використовує `--proto '=https' --tlsv1.2`.

### A-10 — узгодження `AUDIT_REPORT.md` із фактичним станом `HEAD`

- **Категорія/пріоритет:** техборг / документація (P2), закрито (`v1.2.0`).
- **Було:** `AUDIT_REPORT.md` посилався на вже злиту гілку `feat/profile-and-ci-improvements`, застарілу дату `2026-11-13` і містив внутрішні суперечності щодо `concurrency` та переліку перевірених файлів.
- **Стало:** документ оновлено під ревізію `v1.2.0`, усунено всі суперечності та задокументовано виправлення `A-07`–`A-10`.

## 5. Аудит БД

База даних відсутня й не потрібна. Немає клієнта, схеми, ORM, SQL, migration чи application state. `SQLite`/`PostgreSQL` у `README.md` — частина технологічного стеку екосистеми. Постійні дані — Markdown у Git; звіти CI зберігає платформа GitHub.

## 6. Технологічні заміни

| Компонент | Було | Стало | Причина | Ризик/складність |
|---|---|---|---|---|
| Встановлення Lychee | Action завантажувала артефакт без digest pin | Версійний CLI з HTTPS/TLS 1.2+ та SHA-256 verification до запуску | Контроль байтів і транспорту виконуваного артефакту | Мала; digest оновлювати разом із версією |

Для наступного upgrade: перевірити upstream release, взяти asset digest із довіреного джерела, змінити версію й digest разом у PR, пройти CI. Інших замін не потрібно.

## 7. Що залишити без змін

- Markdown профілю (`README.md`) і перевірку лише `./README.md` у CI.
- Один короткий GitHub Actions job із `concurrency`, Ubuntu runner і щотижневою перевіркою.
- SHA-pinned `actions/checkout` із `persist-credentials: false`, `contents: read` і верифікований SHA-256 інсталятор `lychee`.
- Git як єдине власне джерело даних.
- Branch protection на `main` із required PR/`link-checker`, `enforce_admins=true` та без вимоги другого reviewer.
- Відсутність бази, серверної частини, генератора і контейнерів.

## 8. Спрощення

Зайвих пакетів, сервісів або платної інфраструктури немає. `install-lychee.sh` потрібен лише для перевірки SHA-256 до запуску бінарного файлу. Не додавати окремий package manager, CI bot, кеш, API, БД чи інфраструктурні сервіси без вимірюваної потреби.

## 9. Цільова архітектура

`README.md` у Git — профіль `DIST Ecosystem` на GitHub. PR, push, schedule і manual запускають ефемерний runner із `contents: read`, `concurrency` та п'ятихвилинним лімітом. Runner клонує код без збереження токена, завантажує `lychee` по HTTPS (TLS 1.2+), перевіряє SHA-256 архіву та сканує `./README.md` (з передачею `GITHUB_TOKEN` для запитів до GitHub API). Чистий Markdown-звіт потрапляє до `$GITHUB_STEP_SUMMARY`; точний exit code визначає статус. Protected `main` приймає зміни тільки через PR після успішного `link-checker`.

## 10. План модернізації та статус

| Фаза | Статус | Критерій завершення |
|---|---|---|
| 0 — критичне/дані | Завершено; критичних проблем і БД немає | P0/P1 = 0 |
| 1 — безпечні перевірки | Реалізовано; всі події повертають точний exit code, без хибних падінь на архіві | `./README.md` проходить у PR та push CI |
| 2 — архітектура і база | Завершено; база не потрібна; `main` захищена | Required PR/status перевірені через GitHub API |
| 3 — supply chain і приватність | Реалізовано; SHA/TLS pin, номер телефону прибрано | Installer verify проходить; публічний handle у `README.md` |
| 4 — ресурси | Реалізовано; мережеві, `concurrency` й job таймаути задані | Curl retries/60 s; job 5 min |
| 5 — супровід | Майбутні CLI upgrade через PR | Версія й digest змінюються та проходять CI разом |

## 11. Чого не робити

Не переписувати профіль як вебзастосунок; не додавати БД/API, npm build, контейнеризацію, Kubernetes чи microservices; не підміняти перевірений digest рухомим URL; не публікувати особисті телефонні номери в публічних профілях; не трактувати HTTP 200 як майбутню гарантію доступності.

## 12. Обмеження

- Scope не охоплює зовнішні сайти та окремі продукти DIST Hub у `README.md`.
- Доступність зовнішніх URL залежить від сторонніх серверів у момент перевірки.
- Upstream digest для `aarch64` закріплено в `install-lychee.sh`, але ARM CI runner не використовувався (workflow працює на `ubuntu-latest` `x86_64`).
- Повний SBOM, 2FA/recovery GitHub-акаунта, GitHub log-retention та незалежне відновлення акаунта поза межами коду й цього аудиту.

## 13. Методологія та джерела

### Виконані перевірки

- `git diff --check`: перевірка відсутності CRLF, пробілів у кінці рядків і маркерів конфлікту.
- `git ls-files -s`: перевірка збереження режиму `100755` для `.github/scripts/install-lychee.sh`.
- GitHub API (`repos/ajjs1ajjs/ajjs1ajjs/branches/main/protection`, `gh repo view`, `gh run list`, `gh api .../releases/latest`): підтверджено branch protection, `deleteBranchOnMerge=true`, актуальність `actions/checkout v7.0.1` та `lychee v0.24.2` станом на 2026-11-28.
- PR і push CI (`Check Links` / `link-checker`) на GitHub Actions після змін для релізу `v1.2.0`.

### Джерела

- [S1 — checkout releases](https://github.com/actions/checkout/releases)
- [S2 — checkout action.yml у точному SHA](https://github.com/actions/checkout/blob/3d3c42e5aac5ba805825da76410c181273ba90b1/action.yml)
- [S3 — Lychee Action releases](https://github.com/lycheeverse/lychee-action/releases) (Action не використовується у workflow)
- [S4 — Lychee v0.24.2 release metadata та asset digest](https://api.github.com/repos/lycheeverse/lychee/releases/tags/lychee-v0.24.2)
- [S5 — Lychee v0.24.2 release assets](https://github.com/lycheeverse/lychee/releases/tag/lychee-v0.24.2)
- [S6 — GHSA-65rg-554r-9j5x / CVE-2024-48908](https://github.com/lycheeverse/lychee-action/security/advisories/GHSA-65rg-554r-9j5x)
- [S7 — checkout security](https://github.com/actions/checkout/security), [S8 — Lychee security](https://github.com/lycheeverse/lychee/security)
- [S9 — GitHub protected branches і required checks](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches)
- [S10 — GitHub Actions job timeout](https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-syntax#jobsjob_idtimeout-minutes)
- [S11 — GitHub Actions secure use](https://docs.github.com/en/actions/reference/security/secure-use)
