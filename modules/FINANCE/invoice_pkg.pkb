CREATE OR REPLACE PACKAGE BODY invoice_pkg AS

    PROCEDURE create_invoice(
        p_invoice_no NUMBER,
        p_amount NUMBER
    ) IS
    BEGIN
        DBMS_OUTPUT.PUT_LINE(
            'Invoice Created: ' || p_invoice_no
        );
    END;

    FUNCTION get_invoice_total
        RETURN NUMBER
    IS
    BEGIN
        RETURN 250000;
    END;

END invoice_pkg;
/