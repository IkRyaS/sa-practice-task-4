# Задание 5. Работа с СУБД

**СУБД:** PostgreSQL 18.  
**Модель данных:** 4 связанные сущности из ERD задания 3 — `hotel`, `room_category`, `quota`, `rate_plan`.

## Состав папки

| Файл | Назначение |
|---|---|
| `database/schema.sql` | DDL: таблицы, ограничения, индексы |
| `database/data.sql` | DML: тестовые данные |
| `database/queries.sql` | 5 запросов по заданию |

## Порядок запуска

```bash
createdb -U postgres tour_operator
psql -U postgres -d tour_operator -f schema.sql
psql -U postgres -d tour_operator -f data.sql
psql -U postgres -d tour_operator -f queries.sql