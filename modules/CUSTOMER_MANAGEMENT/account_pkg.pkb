CREATE OR REPLACE PACKAGE BODY account_pkg AS

    PROCEDURE open_account(
        p_account_no VARCHAR2
    ) IS
    BEGIN
        DBMS_OUTPUT.PUT_LINE(
            'Account Opened: ' ||
            p_account_no
        );
    END;

    FUNCTION get_account_balance(
        p_account_no VARCHAR2
    ) RETURN NUMBER
    IS
    BEGIN
        RETURN 50000;
    END;

END account_pkg;
/