DROP SCHEMA IF EXISTS lt5 CASCADE;
CREATE SCHEMA lt5;
SET search_path TO lt5;
CREATE TABLE employees(
    emp_id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    position VARCHAR(50)
);
CREATE TABLE employee_log(
    log_id SERIAL PRIMARY KEY,
    emp_name VARCHAR(50),
    action_time TIMESTAMP
);
CREATE FUNCTION after_update_employee()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
    begin
        INSERT INTO employee_log(emp_name, action_time) VALUES
                (new.name,now());
        RETURN new;

    end;
    $$;
CREATE TRIGGER trg_after_update_employee after update on employees
    for each row
    execute function  after_update_employee();

INSERT INTO employees(name, position) VALUES
                                          ('1','1');
UPDATE employees
SET position = '2'
WHERE emp_id = 1;
SELECT  * FROM employee_log