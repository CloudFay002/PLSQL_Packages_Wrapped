CREATE OR REPLACE PACKAGE employee_pkg AS

    PROCEDURE hire_employee(
        p_emp_id NUMBER,
        p_name VARCHAR2
    );

    FUNCTION employee_count
        RETURN NUMBER;

END employee_pkg;
/