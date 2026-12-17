-- Optional task: an employee's manager is also an employee.
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    department VARCHAR(100) NOT NULL,
    manager_id INTEGER REFERENCES employees(id) ON DELETE SET NULL,
    CONSTRAINT employees_not_own_manager CHECK (manager_id <> id)
);
