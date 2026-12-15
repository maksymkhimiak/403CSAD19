# Skill: github-actions

Створи або мінімально доповни workflow GitHub Actions, який запускає локальні CI-скрипти на трьох ОС і публікує зібраний виконуваний файл як артефакт.

## Вхідні дані

- `ci.sh` для Linux/macOS і `ci.bat` для Windows.
- Підтримувані гілки: `develop` і `master`.
- Матриця ОС рівно: `ubuntu-latest`, `windows-latest`, `macos-latest`.

## Очікуваний файл

`.github/workflows/ci.yml`:

- тригер `push` і `pull_request` для гілок `develop` та `master`;
- одна job зі стратегією matrix, де `os` містить рівно вказані три runners;
- встанови `strategy.fail-fast: false`, щоб збій одного runner не скасовував інші;
- кроки checkout, запуск скрипта та завантаження виконуваного файла як artifact;
- запускай на кожній ОС тільки готовий скрипт (`ci.sh` на Ubuntu/macOS, `ci.bat` на Windows); не дублюй команди CMake або CTest у YAML;
- використовуй актуальні мажорні версії офіційних actions: `actions/checkout@v7` і `actions/upload-artifact@v7`; перевіряй анотації job на попередження про застарілість actions;
- шлях артефакту має враховувати `build/hello` для Linux/macOS і `build/Release/hello.exe` для Windows, а відсутність файла артефакту має завершувати крок помилкою.

Застосовуй ідемпотентно: перевіряй наявні job, тригери, matrix і кроки перед редагуванням, не додавай дублікати та не видаляй інші несуміжні job.

## Перевірки

- Workflow має один відповідний job із matrix `os`.
- Matrix містить рівно `ubuntu-latest`, `windows-latest`, `macos-latest`.
- Обидва тригери охоплюють `develop` і `master`.
- YAML запускає локальні скрипти, не повторює команди складання.
- Артефакт завантажується з правильного шляху для кожної ОС.

## Приклад входу

```text
workflow: .github/workflows/ci.yml
branches: [develop, master]
os: [ubuntu-latest, windows-latest, macos-latest]
scripts: ci.sh, ci.bat
```

## Очікуваний результат

Один workflow, що використовує спільний локальний CI-процес на всіх трьох ОС та зберігає готовий виконуваний файл у workflow artifact.

## Типовий сценарій помилки

Якщо наявний workflow уже має іншу матрицю або команди складання безпосередньо в YAML, спочатку збережи несуміжні налаштування й перероби лише відповідні кроки. Якщо runner не знаходить артефакт, перевір шлях Windows (`build/Release/hello.exe`) проти Unix (`build/hello`) і виправ path/умову завантаження.
