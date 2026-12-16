---
name: github-actions
description: Застосовуй під час створення або перевірки GitHub Actions workflow для кросплатформної збірки Rust-проєкту.
---

# GitHub Actions

## Вхід

- У корені репозиторію мають бути скрипти `ci.sh` і `ci.bat`, які створюють артефакти в `dist/`.
- Перед змінами перевір наявну структуру workflow та прочитай його вміст, якщо файл уже існує.

## Вихід

Створи `.github/workflows/ci.yml` з такими властивостями:

- Тригери `push` і `pull_request` лише для гілок `develop` та `master`.
- Одна job зі стратегією matrix:
  - `fail-fast: false`
  - `os: [ubuntu-latest, windows-latest, macos-latest]`
- Крок checkout репозиторію.
- На Windows запуск `ci.bat` із `shell: cmd`.
- На Ubuntu та macOS запуск `./ci.sh` із `shell: bash`.
- Завантаження каталогу `dist/` через `actions/upload-artifact@v4`:
  - унікальне ім'я `hello-${{ matrix.os }}`
  - `if-no-files-found: error`

Приклад workflow:

```yaml
name: CI

on:
  push:
    branches: [develop, master]
  pull_request:
    branches: [develop, master]

jobs:
  build:
    runs-on: ${{ matrix.os }}
    strategy:
      fail-fast: false
      matrix:
        os: [ubuntu-latest, windows-latest, macos-latest]
    steps:
      - name: Checkout
        uses: actions/checkout@v4
      - name: Run CI on Unix
        if: runner.os != 'Windows'
        run: ./ci.sh
        shell: bash
      - name: Run CI on Windows
        if: runner.os == 'Windows'
        run: ci.bat
        shell: cmd
      - name: Upload artifact
        uses: actions/upload-artifact@v4
        with:
          name: hello-${{ matrix.os }}
          path: dist/
          if-no-files-found: error
```

## Обмеження

- У `run`-кроках `ci.yml` дозволені лише виклики `./ci.sh` та `ci.bat` на відповідних платформах. Не додавай у workflow прямі команди збірки чи тестування, зокрема `cargo` або `rustc`.
- Не запускай release build або тестування окремо в workflow: їх повинні виконувати відповідні скрипти.
- Не створюй каталог `dist/`, не копіюй бінарний файл і не завантажуй артефакт з іншого шляху без зміни build-скриптів і цього skill.
- Не додавай секрети, токени чи паролі, не звертайся до них у workflow.
- Не змінюй інші workflow-файли та не створюй дубльовані job-и.
- Перед створенням перевір, чи `.github/workflows/ci.yml` вже існує. Не перезаписуй його без перевірки; якщо наявний вміст відрізняється, повідом про конфлікт і зупинись.

## Перевірки

- Переконайся, що YAML синтаксично валідний: скористайся `actionlint`, якщо він доступний, або Python із PyYAML, наприклад `python -c "import yaml; yaml.safe_load(open('.github/workflows/ci.yml', encoding='utf-8'))"`.
- Переконайся, що matrix містить усі три ОС: `ubuntu-latest`, `windows-latest` і `macos-latest`, а `fail-fast` має значення `false`.
- Перевір, що тригери обмежені `push` і `pull_request` для гілок `develop` та `master`.
- Переконайся, що checkout і завантаження артефакту налаштовані за вимогами, зокрема артефакт має унікальне ім'я для кожної ОС і бере файли з `dist/`.
- Переглянь усі `run`-кроки: вони мають лише запускати потрібний скрипт для ОС, без прямих команд компілятора чи збірки.
- Переконайся, що у workflow немає слів `token`, `password` або `secret` (без урахування регістру).
- Не повідомляй про успіх, якщо будь-яка перевірка не пройдена.

## Типова помилка

**`ci.sh` не запускається на Ubuntu або macOS.** Перевір, що файл існує в корені репозиторію, має shebang Bash і позначений як виконуваний у Git. Якщо потрібно, після перевірки репозиторію встанови режим командою `git update-index --chmod=+x ci.sh` і повідом про цю зміну.

## Приклад

Вхід:

```text
Створи GitHub Actions для Rust-проєкту hello з матрицею Ubuntu, Windows і macOS.
```

Очікуваний результат:

```text
.github/workflows/ci.yml має тригери push і pull_request для develop та master.
Є одна job з fail-fast: false і трьома ОС.
Unix запускає ./ci.sh, Windows запускає ci.bat; обидва кроки не містять команд cargo/rustc.
Артефакт hello-${{ matrix.os }} завантажується з dist/; відсутність файлів завершує job помилкою.
YAML валідний, заборонених слів у workflow немає.
```
