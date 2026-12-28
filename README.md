# Project A-Life [RU] — русский перевод

Русский перевод мода **Project A-Life [ALIFE NPCS]** (автор оригинала — Vice) для Project Zomboid Build 42.

![Превью](build/preview.png)

- Автор перевода: **про** — [steamcommunity.com/id/qwertypepega](https://steamcommunity.com/id/qwertypepega)
- Оригинал: **Vice** — *Project A-Life [ALIFE NPCS]* 1.5.5+

## Что переведено

**Версия 2.3.0.** В словаре 61 377 переводов из 163 файлов диалогов и заданий. Отдельно переведён интерфейс.

- интерфейс конструктора фракций и NPC, журнал, состояние мира, меню, настройки песочницы с подсказками, названия предметов;
- диалоги с NPC: приветствия, вопросы и ответы, диалоговые деревья, реплики и реакции в разговоре, торг, просьбы, угрозы, приказы, варианты ответов, реплики и вопросы посетителей, доска заданий.

Боевые выкрики, радио и сценки между NPC не переводятся — они вне объёма перевода.

## Установка

**Обновление с 2.2.0 и отладочных версий:** удалите старую папку перевода целиком. При распаковке поверх старой версии останутся Lua-файлы, которые A-Life 1.5.6 считает несовместимыми.

1. Установите и включите оригинальный мод **Project A-Life [ALIFE NPCS]**.
2. Скачайте `ProjectALifeRU-2.3.0.zip` (для публикации в Steam Workshop) или `ProjectALifeNPCs-RU-2.3.0.zip` (ручная установка).
3. Для ручной установки распакуйте папку `ProjectALifeNPCs-RU` в `%UserProfile%\Zomboid\mods\` (должно получиться `Zomboid\mods\ProjectALifeNPCs-RU\42.20\mod.info`).
4. В игре: `Options → Language → Русский`, перезапустить игру.
5. Включите оба мода: сначала базовый Project A-Life, затем Project A-Life [RU] (в Build 42 порядок задаётся через `require`/`loadModAfter`).
6. Для кооператива обновите мод и на сервере, и у игроков. Перезапустите сервер. Русские реплики получат все игроки независимо от языка клиента.

## Устройство

```
build/
  ProjectALifeNPCs-RU/    исходники мода-перевода (id=ProjectALifeNPCs_RU)
    42.20/
      mod.info
      media/lua/shared/Translate/RU/*.json   строки перевода (UTF-8)
      media/lua/shared/ProjectALife_RU/Boot.lua   runtime-локализация
    common/alife_ru/dialogue.txt   словарь для сервера и клиента
  build.sh                сборка архивов в dist/
  workshop.txt            метаданные для Steam Workshop
  READ-ME-FIRST.txt       инструкция для игроков
  preview.png             превью (512x512, 8-bit)
work/
  dlg/                    конвейер перевода диалогов (extract/translate/apply/check)
```

### Как загружаются реплики

В кооперативе сервер может возвращать ключи `IGUI_ALifeRU_*` вместо текста. `Boot.lua` читает UTF-8-словарь через `FileIO.modReader`, переводит загруженные таблицы и подключается к загрузке новых реплик и деревьев. В журнале при успехе появляется `[ALIFE-RU] dialogue dictionary loaded`.

Сопоставление идёт по точному английскому тексту. Одинаковые строки используют первый перевод. Новые и изменённые строки, а также некоторые фразы, которые собираются внутри функций, могут остаться на английском. Локальные тесты используют оригинал 1.5.5; проверка в игре с 1.5.6 ещё нужна.

Реплики посетителей (`.alife`) подставляются по имени файла и номеру строки через `ProjectALife.VisitorText.adapters.reader` с проверкой поля записи.

Подстановки движка (`{sir}`, `{he}`, `{g:муж|жен}`, `{date}`, `{town}`, `{v:He}` и др.) сохранены; их русские значения подставляются в `Boot.lua` (`Speech.render`, `VisitorDoLines.tokens`, `Names.introLines`/`refuseLines`, подсказки требований).

## Сборка

```bash
cd build
./build.sh        # dist/ProjectALifeNPCs-RU.zip и dist/ProjectALifeRU.zip
```

Проверка с установленным оригиналом в `ProjectALifeNPCs/` (для Python нужны также рабочие каталоги `src/` и `out/`):

```bash
lua5.1 work/dlg/test_runtime.lua
cd work/dlg
python3 check.py
python3 coverage.py
```

## Лицензия

Перевод распространяется как есть. Оригинальный мод принадлежит его автору Vice.
