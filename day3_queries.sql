-- Day 3 Internship: PostgreSQL Constraints, DML & Joins Practice

-- 1. View existing records
SELECT * FROM departments;
SELECT * FROM employees;

-- 2. Insert new records
INSERT INTO departments (dept_name) VALUES ('Quantum Computing');
INSERT INTO employees (full_name, salary, dept_id) VALUES ('Chandu', 60000, 7);

-- 3. Constraint Validation Tests (Intentionally blocked by PostgreSQL)
-- UNIQUE test: 
INSERT INTO departments (dept_name) VALUES ('AI & Vision');
-- CHECK test: 
INSERT INTO employees (emp_id, full_name, salary, dept_id) VALUES (11, 'Nothing Waste Fellow', -5000, 1);
-- FOREIGN KEY test: 
INSERT INTO employees (full_name, salary, dept_id) VALUES ('Test User', 60000, 99);

-- 4. Multi-table LEFT JOIN with COALESCE
SELECT e.full_name, e.salary, COALESCE(d.dept_name, 'Unassigned') AS department
FROM employees e
LEFT JOIN departments d ON e.dept_id = d.dept_id;

-- 5. Targeted DML Cleanup
DELETE FROM employees WHERE emp_id IN (4, 8);
