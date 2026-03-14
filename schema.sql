-- ============================================
-- Домашнее задание: Базы данных
-- Схема БД на основе отчёта hw-12-1.xlsx
-- ============================================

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
