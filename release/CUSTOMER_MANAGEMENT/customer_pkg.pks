CREATE OR REPLACE PACKAGE customer_pkg AS

    PROCEDURE create_customer(
        p_customer_id NUMBER,
        p_customer_name VARCHAR2
    );

    FUNCTION get_customer_count
        RETURN NUMBER;

END customer_pkg;
/