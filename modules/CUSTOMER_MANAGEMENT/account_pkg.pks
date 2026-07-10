CREATE OR REPLACE PACKAGE account_pkg AS

    PROCEDURE open_account(
        p_account_no VARCHAR2
    );

    FUNCTION get_account_balance(
        p_account_no VARCHAR2
    ) RETURN NUMBER;

END account_pkg;
/