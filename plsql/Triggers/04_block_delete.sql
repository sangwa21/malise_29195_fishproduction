-- Student: Malise Uwase Sangwa
-- Student ID: 29195
-- Group: B
-- Project: Rwanda Fish Production and Sustainability Monitoring System

CREATE OR REPLACE TRIGGER TRG_BLOCK_DELETE
BEFORE DELETE ON AQUACULTURE_PRODUCTION
BEGIN
   IF CHECK_FORBIDDEN_DATE(GET_PHASE6_CHECK_DATE()) = 1 THEN

        LOG_FISH_AUDIT(
            USER,
            'AQUACULTURE_PRODUCTION',
            'DELETE',
            'DENIED',
            'DELETE denied: operations are not allowed on weekdays or public holidays.'
        );

        RAISE_APPLICATION_ERROR(
            -20023,
            'DELETE DENIED: Weekday or public holiday restrictions apply.'
        );

    END IF;
END;
/