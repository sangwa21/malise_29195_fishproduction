-- Student: Malise Uwase Sangwa
-- Student ID: 29195
-- Group: B
-- Project: Rwanda Fish Production and Sustainability Monitoring System

CREATE OR REPLACE TRIGGER CTRG_AUDIT_ALLOWED_DML
FOR INSERT OR UPDATE OR DELETE ON AQUACULTURE_PRODUCTION
COMPOUND TRIGGER

    V_OPERATION VARCHAR2(10);

    BEFORE STATEMENT IS
    BEGIN
        IF INSERTING THEN
            V_OPERATION := 'INSERT';
        ELSIF UPDATING THEN
            V_OPERATION := 'UPDATE';
        ELSIF DELETING THEN
            V_OPERATION := 'DELETE';
        END IF;
    END BEFORE STATEMENT;

    AFTER STATEMENT IS
    BEGIN
        LOG_FISH_AUDIT(
            USER,
            'AQUACULTURE_PRODUCTION',
            V_OPERATION,
            'ALLOWED',
            'Operation passed the date restriction trigger.'
        );
    END AFTER STATEMENT;

END CTRG_AUDIT_ALLOWED_DML;
/