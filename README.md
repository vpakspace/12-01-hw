# Домашнее задание к занятию «Базы данных» — Пак Владислав

---

## Задание 1

На основе файла [hw-12-1.xlsx](https://github.com/netology-code/sdb-homeworks/blob/main/resources/hw-12-1.xlsx) спроектирована реляционная база данных из **7 таблиц**.

### Исходные данные

Файл содержит отчёт с 8 столбцами:
- ФИО сотрудника, Оклад, Должность, Тип подразделения, Структурное подразделение, Дата найма, Адрес филиала, Проект

### Описание таблиц

#### 1. `department_types` — Типы подразделений

Справочник типов: Отдел, Группа, Департамент.

| Столбец | Тип данных | Ограничения | Описание |
|---------|-----------|-------------|----------|
| id | SERIAL | PRIMARY KEY | Идентификатор |
| name | VARCHAR(50) | NOT NULL, UNIQUE | Название типа |

#### 2. `positions` — Должности

Справочник должностей сотрудников.

| Столбец | Тип данных | Ограничения | Описание |
|---------|-----------|-------------|----------|
| id | SERIAL | PRIMARY KEY | Идентификатор |
| title | VARCHAR(100) | NOT NULL, UNIQUE | Название должности |

#### 3. `branches` — Филиалы

Адреса офисов/филиалов компании.

| Столбец | Тип данных | Ограничения | Описание |
|---------|-----------|-------------|----------|
| id | SERIAL | PRIMARY KEY | Идентификатор |
| address | VARCHAR(255) | NOT NULL, UNIQUE | Адрес филиала |

#### 4. `departments` — Структурные подразделения

Подразделения компании с привязкой к типу.

| Столбец | Тип данных | Ограничения | Описание |
|---------|-----------|-------------|----------|
| id | SERIAL | PRIMARY KEY | Идентификатор |
| name | VARCHAR(150) | NOT NULL, UNIQUE | Название подразделения |
| department_type_id | INTEGER | NOT NULL, FK → department_types(id) | Тип подразделения |

#### 5. `projects` — Проекты

Проекты, на которые назначаются сотрудники.

| Столбец | Тип данных | Ограничения | Описание |
|---------|-----------|-------------|----------|
| id | SERIAL | PRIMARY KEY | Идентификатор |
| name | VARCHAR(200) | NOT NULL, UNIQUE | Название проекта |

#### 6. `employees` — Сотрудники

Основная таблица с данными сотрудников.

| Столбец | Тип данных | Ограничения | Описание |
|---------|-----------|-------------|----------|
| id | SERIAL | PRIMARY KEY | Идентификатор |
| last_name | VARCHAR(50) | NOT NULL | Фамилия |
| first_name | VARCHAR(50) | NOT NULL | Имя |
| middle_name | VARCHAR(50) | | Отчество |
| salary | NUMERIC(10,2) | NOT NULL | Оклад |
| hire_date | DATE | NOT NULL | Дата найма |
| position_id | INTEGER | NOT NULL, FK → positions(id) | Должность |
| department_id | INTEGER | NOT NULL, FK → departments(id) | Подразделение |
| branch_id | INTEGER | NOT NULL, FK → branches(id) | Филиал |

#### 7. `employee_projects` — Назначения на проекты

Связующая таблица many-to-many между сотрудниками и проектами (один сотрудник может работать на нескольких проектах).

| Столбец | Тип данных | Ограничения | Описание |
|---------|-----------|-------------|----------|
| id | SERIAL | PRIMARY KEY | Идентификатор |
| employee_id | INTEGER | NOT NULL, FK → employees(id) | Сотрудник |
| project_id | INTEGER | NOT NULL, FK → projects(id) | Проект |
| | | UNIQUE(employee_id, project_id) | Уникальная пара |

### Типы связей

| Связь | Тип | Описание |
|-------|-----|----------|
| department_types → departments | 1:N | Один тип — много подразделений |
| positions → employees | 1:N | Одна должность — много сотрудников |
| branches → employees | 1:N | Один филиал — много сотрудников |
| departments → employees | 1:N | Одно подразделение — много сотрудников |
| employees → employee_projects | 1:N | Один сотрудник — много назначений |
| projects → employee_projects | 1:N | Один проект — много назначений |
| **employees ↔ projects** | **M:N** | **Через employee_projects** |

### Схема базы данных

![Схема БД](img/db_schema.png)

---

## Задание 2* (дополнительное)

### SQL скрипт создания схемы

```sql
-- 1. Справочник типов подразделений
CREATE TABLE department_types (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);

-- 2. Справочник должностей
CREATE TABLE positions (
    id SERIAL PRIMARY KEY,
    title VARCHAR(100) NOT NULL UNIQUE
);

-- 3. Филиалы (адреса офисов)
CREATE TABLE branches (
    id SERIAL PRIMARY KEY,
    address VARCHAR(255) NOT NULL UNIQUE
);

-- 4. Структурные подразделения
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL UNIQUE,
    department_type_id INTEGER NOT NULL REFERENCES department_types(id)
);

-- 5. Проекты
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL UNIQUE
);

-- 6. Сотрудники
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    last_name VARCHAR(50) NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    middle_name VARCHAR(50),
    salary NUMERIC(10, 2) NOT NULL,
    hire_date DATE NOT NULL,
    position_id INTEGER NOT NULL REFERENCES positions(id),
    department_id INTEGER NOT NULL REFERENCES departments(id),
    branch_id INTEGER NOT NULL REFERENCES branches(id)
);

-- 7. Назначения сотрудников на проекты (связь many-to-many)
CREATE TABLE employee_projects (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(id),
    project_id INTEGER NOT NULL REFERENCES projects(id),
    UNIQUE (employee_id, project_id)
);
```

Полный SQL скрипт: [schema.sql](schema.sql)

### Развёртывание и результат

PostgreSQL 15 развёрнут в Docker-контейнере:

```bash
docker run -d --name pg-hw -e POSTGRES_PASSWORD=netology -e POSTGRES_DB=netology_db -p 5432:5432 postgres:15-alpine
```

Скрипт выполнен — все 7 таблиц созданы, связи (FK) установлены:

![PostgreSQL результат](img/pg_screenshot.png)

### Диаграмма

![Схема БД](img/db_schema.png)
