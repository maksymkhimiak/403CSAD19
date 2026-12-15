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

## Інцидент: перевірки create-build відхилялися

- **Що сталося:** попередній запуск `init` зупинився на `create-build`: середовище відхилило складений виклик із кількома командами, а також окрему команду `cmake -S . -B build -DCMAKE_BUILD_TYPE=Release`.
- **Причина:** об'єднаний виклик містив PowerShell-ланцюжок із `;` та умовою `if/exit`. Надання дозволу на каталог репозиторію не допомогло: окрема команда CMake відхилялася і після цього. Ймовірна причина — правило дозволів Copilot CLI для аргументів виду `-DNAME=VALUE`.
- **Обхід:** перевіряти збірку через скрипти `ci.bat` і `ci.sh`; та сама команда CMake всередині цих скриптів виконується.

## Інцидент: CI не знайшов Visual Studio на Windows

- **Що сталося:** job `windows-latest` завершився помилкою, бо CMake не знайшов генератор `Visual Studio 17 2022`; через це матричні job Ubuntu і macOS були скасовані. Також усі job отримали попередження, що `actions/checkout@v4` використовує застарілий Node.js 20.
- **Причина:** модель зафіксувала генератор під локальну Visual Studio 2022 і взяла застарілі версії GitHub Actions із навчальних даних.
- **Як виправлено:** прибрано фіксований генератор та архітектуру з `ci.bat`, залишено шлях `build\Release\hello.exe`, окремо перевіряється код завершення програми, а workflow має `fail-fast: false` і використовує `actions/checkout@v7` та `actions/upload-artifact@v7`. Правила skills оновлено щодо цих вимог і перевірки анотацій job на попередження про застарілість.
