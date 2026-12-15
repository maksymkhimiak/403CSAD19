# Build Engineer — 403CSAD19

**Студент:** Хім'як Максим Ігорович · **Група:** КІ-403 · **№ у списку:** 19 · **Варіант:** 1

Цей репозиторій містить навчальний проєкт `hello` на C++17 із бібліотечною функцією `ki403::add`, тестом GoogleTest `BasicAddition`, запуском тестів через CTest і CI для Windows, Linux та macOS. До репозиторію також входить конфігурація AI-агента GitHub Copilot у ролі Build Engineer.

## Запуск агента

З кореня репозиторію:

```powershell
copilot --agent build-engineer
```

У сесії попроси виконати `init`. Інструкції з командами та локальною перевіркою наведено в [docs/usage.md](docs/usage.md); архітектура — у [docs/architecture.md](docs/architecture.md).

Команди для неінтерактивного запуску наведено в розділі [Запуск через GitHub Copilot CLI](docs/usage.md#запуск-через-github-copilot-cli).

## Структура проєкту

- `src/` — програма `hello` і функція `ki403::add`.
- `tests/` — модульні тести.
- `docs/` — документація агента та проєкту.

## Складання і тестування

```powershell
cmake -S . -B build -G "Visual Studio 17 2022" -A x64
cmake --build build --config Release
ctest --test-dir build -C Release --output-on-failure
.\build\Release\hello.exe
```
