---
description: Створити GitHub Actions CI для трьох ОС за skill github-actions.
---

# Передумови

`ci.sh` і `ci.bat` уже існують; доступний skill `github-actions`.

# Дії

Виконай skill `github-actions`. Створи або ідемпотентно доповни `.github/workflows/ci.yml` з тригерами `push` і `pull_request` для `develop` та `master`, одним job і матрицею рівно `ubuntu-latest`, `windows-latest`, `macos-latest`. YAML має лише викликати скрипти й завантажити виконуваний файл; не дублюй у YAML команди складання/тестування.

# Очікувані файли

- `.github/workflows/ci.yml`

# Перевірка

Перевір обидва тригери та гілки, точний склад matrix, запуск `ci.sh` або `ci.bat` за ОС і завантаження артефакту з правильного шляху.

# Помилка

Якщо workflow некоректний або наявні вимоги суперечать іншим job, зупинись і виведи: `Помилка етапу create-actions: <крок і причина>.` Збережи несуміжні налаштування.
