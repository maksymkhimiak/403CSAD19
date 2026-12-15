# Журнал роботи AI

## Запит

Створити для репозиторію `403CSAD19`, гілки `develop`, AI-агента GitHub Copilot у ролі Build Engineer. Студент: Хім'як Максим Ігорович, КІ-403, №19, варіант 1. Цільовий проєкт `hello`: C++17, CMake 3.20+, GoogleTest через FetchContent і CTest; `ki403::add`, тест `BasicAddition`, багатоплатформний CI.

## Що створено

- Manifest агента `build-engineer`.
- Skills `project-scaffold`, `build-and-test`, `github-actions`.
- Prompt-команди `git-init`, `create-project`, `create-build`, `create-actions`, `check`, `init`.
- Архітектуру, інструкції використання та цей журнал.
- README з навчальним контекстом.

Файли самого C++-проєкту, `CMakeLists.txt`, тести, CI-скрипти та workflow навмисно не створюються на цьому етапі; їх має створити пізніше агент командою `init`.

## Ухвалені рішення

- GoogleTest FetchContent використовує закріплений релізний тег `v1.14.0`.
- Повторний запуск ідемпотентний: без дублікатів `.gitignore`, цілей CMake або workflow steps.
- Локальні перевірки збірки, CTest і точного виводу програми виконуються скриптами ОС.
- Для Windows враховано Visual Studio generator і шлях `build/Release/hello.exe`; для Linux/macOS — `build/hello`.
- CI матриця має рівно Ubuntu, Windows і macOS; YAML викликає скрипти замість дублювання команд складання.
- `check` не вносить змін і не виводить значення секретів.
- Документація повідомляє про обмеження Copilot CLI 1.0.127: він не підхоплює `.github/prompts/*.prompt.md` як slash-команди.
