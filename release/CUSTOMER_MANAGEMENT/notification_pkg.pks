CREATE OR REPLACE PACKAGE notification_pkg AS

    PROCEDURE send_sms(
        p_phone VARCHAR2,
        p_message VARCHAR2
    );

END notification_pkg;
/