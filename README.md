[![GitHub — репозиторий форка](https://img.shields.io/badge/GitHub-IvanFedirko%2Fgost__forms-181717?logo=github)](https://github.com/IvanFedirko/gost_forms)
[![Последний коммит](https://img.shields.io/github/last-commit/IvanFedirko/gost_forms)](https://github.com/IvanFedirko/gost_forms/commits)
[![Upstream — GitLab](https://img.shields.io/badge/upstream-kutelev%2Fgost__forms-FC6D26?logo=gitlab)](https://gitlab.com/kutelev/gost_forms)

> **Форк.** Исходный проект — [**gost_forms**](https://gitlab.com/kutelev/gost_forms) (**upstream**, автор — Alexander Kutelev). Этот репозиторий — отдельная копия для доработок; авторство ядра и изначальная история — у апстрима. При отправке изменений в общий проект ориентируйтесь на политику upstream.

В проекте приведены примеры текстовых документов по ГОСТ 2.106 с основными надписями по ГОСТ 2.104.

## Сборка через Docker

В образе уже есть инструменты и шрифты (см. [Dockerfile](Dockerfile)); каталог с **клоном репозитория** нужно монтировать в **`/root/workdir`**. Выходные PDF появятся в той же папке на компьютере.

1. **Клонировать** репозиторий и перейти в его корень (рядом с `Dockerfile`, `CMakeLists.txt`, `build.py`).

2. **Собрать образ:**
   ```bash
   docker build -t gost_forms:local .
   ```

3. **Собрать утилиты и документы** (документы лежат в каталоге `sample`):

   Linux / macOS:
   ```bash
   docker run --rm -it -v "$(pwd):/root/workdir" gost_forms:local bash -lc 'cmake -DCMAKE_BUILD_TYPE=Release -DCMAKE_VERBOSE_MAKEFILE=1 -G "Unix Makefiles" && cmake --build . --config Release && ./build.py --root sample'
   ```

   Windows (PowerShell, Docker Desktop):
   ```powershell
   docker run --rm -it -v "${PWD}:/root/workdir" gost_forms:local bash -lc 'cmake -DCMAKE_BUILD_TYPE=Release -DCMAKE_VERBOSE_MAKEFILE=1 -G "Unix Makefiles" && cmake --build . --config Release && ./build.py --root sample'
   ```

   Если монтирование не сработает, укажите абсолютный путь к корню репозитория слева от `:/root/workdir` в опции `-v`.

4. **Отладка** — оболочка в контейнере без автоматической сборки:

   Linux / macOS:
   ```bash
   docker run --rm -it -v "$(pwd):/root/workdir" gost_forms:local bash
   ```

   Windows (PowerShell):
   ```powershell
   docker run --rm -it -v "${PWD}:/root/workdir" gost_forms:local bash
   ```

Внутри контейнера рабочая директория уже `/root/workdir` с файлами проекта.

### Пример запуска `build.py` для `sample`

Команда:
```bash
./build.py --root sample
```

Запускать ее нужно в Linux-окружении:
- внутри контейнера из шага 4;
- либо на Linux-хосте с установленными зависимостями.

На Windows напрямую (`.\build.py --root sample`) скрипт не запускается, используйте Docker-команды из раздела выше.

## Upstream

Готовый образ оригинального репозитория (GitLab Registry), не этого форка:
```bash
docker pull registry.gitlab.com/kutelev/gost_forms:master
```

Примеры PDF из пайплайна upstream: https://gitlab.com/kutelev/gost_forms/-/jobs/artifacts/master/browse?job=build:documents
