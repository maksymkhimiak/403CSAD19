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

Переконайся, що присутні `src/main.cpp`, `src/calc.hpp`, `src/calc.cpp`, `tests/test_calc.cpp`, `CMakeLists.txt`, `README.md`, `.gitignore`, `ci.sh`, `ci.bat`, `.github/workflows/ci.yml`. Запусти такі перевірки з кореня:

```text
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build --config Release
ctest --test-dir build -C Release --output-on-failure
git ls-files
git status --short
```

Після CTest запусти `build/Release/hello.exe` на Windows або `build/hello` на Linux/macOS і перевір точний вивід `Hello World`. Перевір вміст workflow, що matrix `os` має рівно три значення: `ubuntu-latest`, `windows-latest`, `macos-latest`. Переконайся, що результат `git ls-files` не містить `build/` і файлів/рядків із секретами чи токенами; для виявлення використовуй локальну перевірку без друку значень секретів. Якщо потрібна побудова створює артефакти, не додавай їх до Git.

# Помилка

При першому невдалому критерії зупинись і виведи: `Помилка етапу check: <критерій і причина>.` Не виправляй помилку в цій команді — повідом про неї та залиш файли незміненими.
