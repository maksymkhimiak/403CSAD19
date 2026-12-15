# Архітектура Build Engineer

## Призначення

Агент автоматизує відтворювану підготовку навчального C++-проєкту: базові вихідні файли, CMake build, GoogleTest/CTest, локальні перевірки та багатоплатформний GitHub Actions workflow. У цьому репозиторії зберігаються лише агент, його skills, prompt-команди й документація; сам проєкт `hello` генерується пізніше командою `init`.

## Компоненти

- **Agent manifest** (`.github/agents/build-engineer.agent.md`) визначає роль, межі, правила змін, заборони й критерії завершення.
- **Skills** описують конкретні процедури scaffold, build/test та CI workflow; кожен містить вхід, результат, перевірки, приклад і типову помилку.
- **Commands** у `.github/prompts/` — повторно використовувані сценарії для окремих етапів та оркестрації.
- **Документація** пояснює архітектуру, локальне використання та журнал цього запиту.

## Передавання даних

`git-init` визначає корінь Git-репозиторію, оновлює `.gitignore` і фіксує початковий стан. `create-project` отримує `project_name=hello` та `namespace=ki403` і створює `src/`, `tests/`, `docs/`, README. `create-build` використовує базові вихідні файли та додає CMake, тест, `ci.sh` і `ci.bat`. `create-actions` споживає обидва CI-скрипти та задає workflow для `develop` і `master` на Ubuntu, Windows і macOS. `check` читає всі артефакти та перевіряє збірку, CTest, вивід програми, matrix, Git tracking і status.

## Обробка помилок

Оркестратор виконує етапи послідовно й припиняє роботу на першій помилці. Повідомлення містить назву етапу, невдалу команду або критерій та причину. Пізніші етапи не запускаються, успішний підсумок не формується. Команда `check` не виправляє файли. При перевірці секретів агент повідомляє лише про факт проблеми, ніколи не друкує значення.

## Розподіл файлів за ролями

| Файл або група | Роль |
|---|---|
| `.github/agents/build-engineer.agent.md` | Роль агента, правила та критерії завершення |
| `.github/skills/project-scaffold/SKILL.md` | Вихідні файли, структура й `.gitignore` |
| `.github/skills/build-and-test/SKILL.md` | CMake, GoogleTest, CTest та локальні CI-скрипти |
| `.github/skills/github-actions/SKILL.md` | Багатоплатформний workflow та artifact |
| `.github/prompts/git-init.prompt.md` | Перевірка Git і `.gitignore` |
| `.github/prompts/create-project.prompt.md` | Виклик scaffold skill |
| `.github/prompts/create-build.prompt.md` | Виклик build/test skill |
| `.github/prompts/create-actions.prompt.md` | Виклик GitHub Actions skill |
| `.github/prompts/check.prompt.md` | Незмінювальна фінальна перевірка |
| `.github/prompts/init.prompt.md` | Послідовний оркестратор |
| `docs/architecture.md` | Архітектура й потік даних |
| `docs/usage.md` | Команди використання та перевірки |
| `docs/ai-log.md` | Журнал запиту, створених файлів і рішень |
| `README.md` | Навчальний контекст і короткий опис |
