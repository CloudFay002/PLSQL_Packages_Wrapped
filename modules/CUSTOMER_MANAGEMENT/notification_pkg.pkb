CREATE OR REPLACE PACKAGE BODY notification_pkg AS

    PROCEDURE send_sms(
        p_phone VARCHAR2,
        p_message VARCHAR2
    ) IS
    BEGIN
        DBMS_OUTPUT.PUT_LINE(
            'SMS SENT TO ' ||
            p_phone
        );
    END;

END notification_pkg;
/