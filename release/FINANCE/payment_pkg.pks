CREATE OR REPLACE PACKAGE BODY payment_pkg AS

    PROCEDURE process_payment(
        p_invoice_no NUMBER,
        p_amount NUMBER
    ) IS
    BEGIN
        DBMS_OUTPUT.PUT_LINE(
            'Payment Processed'
        );
    END;

END payment_pkg;
/