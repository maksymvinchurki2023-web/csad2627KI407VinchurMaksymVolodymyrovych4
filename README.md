# csad2627KI407VinchurMaksymVolodymyrovych4

**ПІП:** [Вінчур Максим Володимирович]  
**Група:** [Кі-407]  
**Варіант:** 4 (Rust, Cargo, `cargo test`)

## Опис проєкту

Проєкт містить AI-агента для VS Code Copilot, який створює кросплатформний Rust-проєкт Hello World із Cargo, тестами та CI на GitHub Actions для Windows, Linux і macOS.

## Запуск агента

1. Відкрийте папку репозиторію у VS Code.
2. Відкрийте Copilot Chat.
3. Виберіть агента `build-engineer`.
4. Виконайте команду `/init`.

## Commands

- `git-init` — перевірити Git-репозиторій і налаштувати `.gitignore`.
- `create-project` — створити базову структуру Rust-проєкту.
- `create-build` — налаштувати Cargo, тест і build-скрипти.
- `create-actions` — створити GitHub Actions workflow для трьох платформ.
- `check` — перевірити структуру проєкту, збірку, тести та CI.
- `init` — послідовно виконати налаштування й перевірки проєкту.
