---
description: Створити базову структуру C++-проєкту за skill project-scaffold.
---

# Передумови

Поточний каталог — корінь проєкту; доступний skill `project-scaffold`. Вхід: `project_name=hello`, `namespace=ki403`.

# Дії

Виконай skill `project-scaffold`. Переглянь наявні файли до змін, не перезаписуй сумісні дані та не створюй CMakeLists.txt, тести, CI-скрипти чи workflow на цьому етапі.

# Очікувані файли

- `src/main.cpp`
- `src/calc.hpp`
- `src/calc.cpp`
- `tests/` і `docs/`
- `README.md`
- `.gitignore`

# Перевірка

Перевір існування перелічених файлів/каталогів, оголошення `ki403::add(int, int)`, вивід `Hello World` у `main.cpp` та правило `build/` у `.gitignore`.

# Помилка

Якщо каталог чи файл неможливо створити або наявний несумісний вміст не можна безпечно доповнити, зупинись і виведи: `Помилка етапу create-project: <шлях і причина>.`
