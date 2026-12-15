# Skill: build-and-test

Налаштуй CMake, GoogleTest, CTest і локальні скрипти складання/перевірки. Перед змінами прочитай наявну конфігурацію та внось лише необхідні правки.

## Вхідні дані

- C++17 і CMake мінімум 3.20.
- Базові джерела `src/main.cpp`, `src/calc.hpp`, `src/calc.cpp`.
- Бібліотечна функція `ki403::add`; програма `hello`; тест `BasicAddition`.

## Очікувані файли й конфігурація

### `CMakeLists.txt`

- Встанови `cmake_minimum_required(VERSION 3.20)` і проєкт `hello` з мовою CXX.
- Установи стандарт C++17 як обов'язковий.
- Для MSVC встанови `gtest_force_shared_crt` у `ON` до підключення GoogleTest.
- Підключи `FetchContent` і GoogleTest через зафіксований тег релізу, наприклад `v1.14.0`; не використовуй рухомі гілки.
- Створи бібліотеку `calc` із `src/calc.cpp` і під'єднай `src/` як публічний include-каталог.
- Створи виконуваний файл `hello` з `src/main.cpp` і зв'яжи його з `calc`.
- Виклич `enable_testing()`, створи `calc_tests` із `tests/test_calc.cpp`, зв'яжи його з `calc` та `GTest::gtest_main`.
- Зареєструй тести за допомогою `include(GoogleTest)` і `gtest_discover_tests(calc_tests)`.
- Не створюй дубльованих цілей, залежностей або викликів реєстрації під час повторного запуску.

### `tests/test_calc.cpp`

Створи `TEST(Calc, BasicAddition)`, який перевіряє `ki403::add(2, 3) == 5`. Підключи необхідні заголовки та використовуй GoogleTest.

### `ci.sh` і `ci.bat`

Обидва скрипти мають виконувати послідовно й зупинятися з ненульовим кодом після будь-якої помилки:

1. `cmake -S . -B build -DCMAKE_BUILD_TYPE=Release`
2. `cmake --build build --config Release`
3. `ctest --test-dir build -C Release --output-on-failure`
4. Запуск зібраного `hello` та перевірка, що вивід дорівнює `Hello World`.

`ci.sh` запускає `build/hello` на Linux/macOS і `build/Release/hello.exe`, якщо запускається з Git Bash із генератором Visual Studio. `ci.bat` запускає `build\Release\hello.exe` на Windows із багатоконфігураційним генератором Visual Studio; не фіксуй версію генератора чи архітектуру в скрипті — нехай CMake вибирає доступну Visual Studio. Скрипти мають працювати з кореня репозиторію; повідомляй зрозумілий збій, не маскуй його успішним кодом.

## Перевірки

- Запускай кожну команду перевірки окремо, як простий виклик, і окремо перевіряй її код завершення. Не об'єднуй команди ланцюжками через `;`, `&&`, `|` чи PowerShell `if/exit`.
- На Windows виконуй кожен застосовний крок окремим викликом:
  - `cmake -S . -B build -DCMAKE_BUILD_TYPE=Release`
  - `cmake --build build --config Release`
  - `ctest --test-dir build -C Release --output-on-failure`
  - `.\build\Release\hello.exe`
  - `cmd.exe /c .\ci.bat`
  - `bash ci.sh`
- CMake конфігурується і збирає Release.
- `ctest --test-dir build -C Release --output-on-failure` завершується успішно.
- Запуск відповідного для ОС виконуваного файла друкує рівно `Hello World`.
- На Windows враховано шлях `build/Release/hello.exe`, на Linux/macOS — `build/hello`.
- У `ci.bat` перевіряй код завершення `hello.exe` окремо від зчитування його виводу.
- Повторне застосування не дублює цілі CMake і кроки скриптів.

## Приклад входу

```text
project_name: hello
namespace: ki403
language_standard: C++17
cmake_minimum: 3.20
test: GoogleTest BasicAddition via CTest
```

## Очікуваний результат

`CMakeLists.txt`, `tests/test_calc.cpp`, `ci.sh` і `ci.bat`; повний локальний цикл Release build → CTest → перевірка виводу програми.

## Типовий сценарій помилки

Якщо `FetchContent` не може завантажити GoogleTest через відсутність мережі, не встановлюй пакети й не підмінюй залежність неперевіреним локальним варіантом. Повідом про помилку завантаження та запропонуй повторити команду в середовищі з доступом до мережі або надати затверджений локальний кеш/дзеркало.
