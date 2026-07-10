CREATE OR REPLACE PACKAGE BODY payroll_pkg AS

    PROCEDURE process_payroll IS
    BEGIN
        DBMS_OUTPUT.PUT_LINE(
            'Payroll Processed'
        );
    END;

END payroll_pkg;
/