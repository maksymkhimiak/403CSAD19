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

Запускай кожну команду перевірки окремо, як простий виклик, і перевіряй код завершення кожної команди окремо. Не об'єднуй команди через `;`, `&&`, `|` або PowerShell `if/exit`. На Windows виконай застосовні команди окремими викликами:

```text
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build --config Release
ctest --test-dir build -C Release --output-on-failure
.\build\Release\hello.exe
cmd.exe /c .\ci.bat
bash ci.sh
```

Для перевірки програми переконайся, що вивід дорівнює `Hello World`.

# Помилка

Якщо конфігурація, завантаження GoogleTest, збірка, тест або перевірка виводу завершується помилкою, зупинись і виведи: `Помилка етапу create-build: <команда/крок і причина>.` Не встановлюй інструменти чи залежності без запиту.
