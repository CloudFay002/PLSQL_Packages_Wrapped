CREATE OR REPLACE PACKAGE BODY employee_pkg AS

    PROCEDURE hire_employee(
        p_emp_id NUMBER,
        p_name VARCHAR2
    ) IS
    BEGIN
        DBMS_OUTPUT.PUT_LINE(
            'Employee Hired'
        );
    END;

    FUNCTION employee_count
        RETURN NUMBER
    IS
    BEGIN
        RETURN 45;
    END;

END employee_pkg;
/