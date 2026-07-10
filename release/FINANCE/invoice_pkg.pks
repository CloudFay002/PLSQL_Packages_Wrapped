CREATE OR REPLACE PACKAGE invoice_pkg AS

    PROCEDURE create_invoice(
        p_invoice_no NUMBER,
        p_amount NUMBER
    );

    FUNCTION get_invoice_total
        RETURN NUMBER;

END invoice_pkg;
/