---
description: Перевірити готовність проєкту, не змінюючи файлів.
---

# Передумови

Проєкт і CI-файли вже створені. Команда лише читає стан і запускає перевірки; вона нічого не змінює.

# Дії

Перевір структуру `src/`, `tests/`, `docs/`, `CMakeLists.txt`, `.gitignore`, CI-скрипти й workflow. Виконай Release build, CTest і перевірку виводу програми. Перевір, що matrix `os` містить рівно `ubuntu-latest`, `windows-latest`, `macos-latest`, що `build/` не відстежується Git і що в Git не відстежуються секрети/токени. Не виводь значень секретів. Наприкінці покажи `git status --short`.

# Очікувані файли

Нові або змінені файли відсутні: команда не редагує проєкт.

# Перевірка

Переконайся, що присутні `src/main.cpp`, `src/calc.hpp`, `src/calc.cpp`, `tests/test_calc.cpp`, `CMakeLists.txt`, `README.md`, `.gitignore`, `ci.sh`, `ci.bat`, `.github/workflows/ci.yml`. Запускай кожну команду перевірки окремо, як простий виклик, і окремо перевіряй її код завершення. Не об'єднуй команди через `;`, `&&`, `|` або PowerShell `if/exit`. Із кореня Windows-репозиторію виконай:

```text
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build --config Release
ctest --test-dir build -C Release --output-on-failure
.\build\Release\hello.exe
cmd.exe /c .\ci.bat
bash ci.sh
git ls-files
git status --short
```

Після CTest перевір, що вивід `hello` дорівнює `Hello World`. Перевір вміст workflow, що matrix `os` має рівно три значення: `ubuntu-latest`, `windows-latest`, `macos-latest`. Переконайся, що результат `git ls-files` не містить `build/` і файлів/рядків із секретами чи токенами; для виявлення використовуй локальну перевірку без друку значень секретів. Якщо потрібна побудова створює артефакти, не додавай їх до Git.

# Помилка

При першому невдалому критерії зупинись і виведи: `Помилка етапу check: <критерій і причина>.` Не виправляй помилку в цій команді — повідом про неї та залиш файли незміненими.
