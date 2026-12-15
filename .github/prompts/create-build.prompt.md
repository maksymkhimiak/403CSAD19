---
description: Налаштувати CMake, GoogleTest, CTest і локальні CI-скрипти за skill build-and-test.
---

# Передумови

Базові вихідні файли створені; доступний skill `build-and-test`. Потрібні CMake 3.20+, C++17, GoogleTest із зафіксованим тегом релізу та наявний CMake-сумісний toolchain.

# Дії

Виконай skill `build-and-test`. Створи `CMakeLists.txt`, `tests/test_calc.cpp`, `ci.sh`, `ci.bat`. Тест має бути `TEST(Calc, BasicAddition)`. Зроби Release build, запусти CTest і програму відповідно до ОС. Скрипти зупиняються з ненульовим кодом на будь-якій помилці.

# Очікувані файли

- `CMakeLists.txt`
- `tests/test_calc.cpp`
- `ci.sh`
- `ci.bat`

# Перевірка

Перевіряй збірку **лише** через скрипти, які виконують configure, Release build, CTest і перевірку точного виводу `Hello World`. Не викликай окремо `cmake -S`, `cmake --build`, `ctest` чи виконуваний файл. На Windows виконай обидва скрипти окремими викликами, перевіряючи окремо код завершення кожного:

```text
cmd.exe /c .\ci.bat
bash ci.sh
```

# Помилка

Якщо конфігурація, завантаження GoogleTest, збірка, тест або перевірка виводу завершується помилкою, зупинись і виведи: `Помилка етапу create-build: <скрипт/крок і причина>.` Не встановлюй інструменти чи залежності без запиту.
