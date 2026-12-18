# Курсовой проект: интернет-магазин фильмов и видеоигр

PostgreSQL-база магазина цифровых фильмов и видеоигр. Каталог товаров общий; заказы связывают покупателей с товарами, жанры классифицируются отдельно.

## Быстрый запуск

Нужен PostgreSQL 17 или новее. Из каталога проекта создай базу и загрузи структуру с тестовыми данными:

```sh
createdb -U postgres a.gubinskiy
psql -X -v ON_ERROR_STOP=1 -U postgres -d a.gubinskiy -f db/schema.sql
psql -X -v ON_ERROR_STOP=1 -U postgres -d a.gubinskiy -f db/seed.sql
```

Запусти все десять запросов:

```sh
for f in queries/*.sql; do
  psql -X -U postgres -d a.gubinskiy -f "$f"
done
```

## Дамп и восстановление

Создай текстовый SQL-дамп заполненной базы командой `pg_dump`:

```sh
pg_dump --no-owner --no-privileges -U postgres -d a.gubinskiy -f a.gubinskiy.sql
```

Дамп содержит структуру и данные, но не создаёт базу. Для восстановления в новую пустую базу выполни:

```sh
createdb -U postgres a.gubinskiy
psql -X -v ON_ERROR_STOP=1 -U postgres -d a.gubinskiy -f a.gubinskiy.sql
```

Чтобы заменить существующую базу, сначала удали её и создай заново. Это удалит её текущие данные:

```sh
dropdb -U postgres a.gubinskiy
createdb -U postgres a.gubinskiy
psql -X -v ON_ERROR_STOP=1 -U postgres -d a.gubinskiy -f a.gubinskiy.sql
```

Подключение: host `localhost`, port `5432`, user `postgres`.

## Структура проекта

- `db/schema.sql` — таблицы, ключи, ограничения и индексы.
- `db/seed.sql` — тестовые данные.
- `queries/01_easy.sql` … `queries/10_hard.sql` — десять запросов по уровням сложности.
- `queries.sql` — те же запросы одним файлом.
- `docs/er.mmd` — исходник ER-диаграммы Mermaid.
- `docs/a.gubinskiy.pdf` — пояснительная записка.
- `docs/query_results.txt` — результаты запросов.
- `docs/explain_results.txt` — планы `EXPLAIN ANALYZE`.
- `a.gubinskiy.sql` — дамп PostgreSQL, созданный через `pg_dump`.

В тестовом наборе: 15 покупателей, 18 товаров, 12 жанров, 38 связей товара с жанром, 18 описаний, 12 заказов и 25 позиций заказов.
