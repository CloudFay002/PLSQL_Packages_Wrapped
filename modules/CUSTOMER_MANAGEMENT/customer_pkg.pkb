CREATE OR REPLACE PACKAGE BODY customer_pkg AS

    PROCEDURE create_customer(
        p_customer_id NUMBER,
        p_customer_name VARCHAR2
    ) IS
    BEGIN
        DBMS_OUTPUT.PUT_LINE(
            'Customer Created: ' ||
            p_customer_name
        );
    END;

    FUNCTION get_customer_count
        RETURN NUMBER
    IS
    BEGIN
        RETURN 150;
    END;

END customer_pkg;
/