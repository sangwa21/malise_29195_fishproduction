-- Student: Malise Uwase Sangwa
-- Student ID: 29195
-- Group: B
-- Project: Rwanda Fish Production and Sustainability Monitoring System

CREATE OR REPLACE PROCEDURE LOG_FISH_AUDIT (
    P_USERNAME IN VARCHAR2,
    P_TABLE_NAME IN VARCHAR2,
    P_OPERATION IN VARCHAR2,
    P_RESULT IN VARCHAR2,
    P_DETAILS IN VARCHAR2
)
IS
    PRAGMA AUTONOMOUS_TRANSACTION;
BEGIN
    INSERT INTO FISH_PRODUCTION_AUDIT (
        DB_USERNAME,
        ACTION_DATE,
        TABLE_NAME,
        OPERATION,
        RESULT,
        DETAILS
    )
    VALUES (
        P_USERNAME,
        SYSTIMESTAMP,
        P_TABLE_NAME,
        P_OPERATION,
        P_RESULT,
        P_DETAILS
    );

    COMMIT;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END;
/