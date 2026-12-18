# Курсовой проект: интернет-магазин фильмов и видеоигр

PostgreSQL-база `a.gubinskiy`. В проекте единый каталог цифровых товаров, заказы покупателей, жанровая классификация и типоспецифичные сведения.

## Быстрый запуск

Нужны PostgreSQL 17 и GNU Make. Сначала создай базу `a.gubinskiy`, затем выполни в каталоге проекта:

```sh
make check
make dump
```

Создай базу и наполни её из SQL-файлов:

```sh
createdb -U postgres a.gubinskiy
psql -X -v ON_ERROR_STOP=1 -U postgres -d a.gubinskiy -f db/schema.sql
psql -X -v ON_ERROR_STOP=1 -U postgres -d a.gubinskiy -f db/seed.sql
```

`make check` по порядку запускает 10 запросов. `make dump` записывает SQL-дамп `a.gubinskiy.sql`.

Подключение: host `localhost`, port `5432`, user `postgres`.

Полный дамп содержит DROP/CREATE базы. Восстанавливайте его только если согласны заменить существующую `a.gubinskiy`:

```sh
psql -X -v ON_ERROR_STOP=1 -f a.gubinskiy.sql postgres
```

## Структура

- `db/schema.sql` — таблицы, ключи, ограничения и индексы.
- `db/seed.sql` — начальные данные.
- `queries/01_easy.sql` … `10_hard.sql` — запросы по уровням сложности.
- `queries.sql` — все запросы одним файлом.
- `docs/er.mmd` — ER-диаграмма Mermaid.
- `docs/a.gubinskiy.pdf` — пояснительная записка.
- `docs/query_results.txt` — вывод запросов.
- `docs/explain_results.txt` — планы EXPLAIN ANALYZE.
- `a.gubinskiy.sql` — полный дамп.

В базе 7 таблиц; 15 покупателей, 18 товаров, 12 жанров, 38 связей товар–жанр, 18 описаний, 12 заказов, 25 строк заказов. Идентификаторы `bigint GENERATED ALWAYS AS IDENTITY`; в seed explicit values вставляются с `OVERRIDING SYSTEM VALUE`.
