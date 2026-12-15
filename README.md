# Build Engineer — 403CSAD19

**Студент:** Хім'як Максим Ігорович · **Група:** КІ-403 · **№ у списку:** 19 · **Варіант:** 1

Цей репозиторій містить конфігурацію AI-агента GitHub Copilot у ролі Build Engineer. Агент призначений для генерації проєкту `hello` на C++17 із CMake 3.20+, бібліотечною функцією `ki403::add`, тестом GoogleTest `BasicAddition`, запуском тестів через CTest і CI для Windows, Linux та macOS.

На цьому етапі створено лише manifest агента, skills, prompt-команди й документацію. Код програми, `CMakeLists.txt`, тести, CI-скрипти та workflow будуть згенеровані агентом під час `init`.

## Запуск агента

З кореня репозиторію:

```powershell
copilot --agent build-engineer
```

У сесії попроси виконати `init`. Інструкції з командами та локальною перевіркою наведено в [docs/usage.md](docs/usage.md); архітектура — у [docs/architecture.md](docs/architecture.md).
