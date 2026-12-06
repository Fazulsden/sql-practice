CREATE TABLE departments (
  id INTEGER PRIMARY KEY,
  name TEXT NOT NULL
);

CREATE TABLE employees (
  id INTEGER PRIMARY KEY,
  name TEXT NOT NULL,
  dept_id INTEGER REFERENCES departments(id),
  manager_id INTEGER REFERENCES employees(id),
  salary INTEGER NOT NULL
);

INSERT INTO departments (id, name) VALUES (1, 'Engineering'), (2, 'Sales'), (3, 'Support'), (4, 'Research');

INSERT INTO employees (id, name, dept_id, manager_id, salary) VALUES
  (1, 'Amna', 1, NULL, 9000),
  (2, 'Bilal', 1, 1, 9500),
  (3, 'Sara', 1, 1, 7000),
  (4, 'Omar', 2, NULL, 6000),
  (5, 'Hina', 2, 4, 5500),
  (6, 'Zain', 2, 4, 6400),
  (7, 'Noor', 3, NULL, 4000);
