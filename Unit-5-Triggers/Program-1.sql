
-- Unit 5: Triggers
-- Program 1: Restrict modifications to STAFF table on weekends

CREATE OR REPLACE TRIGGER RESTRICT_STAFF_WEEKEND
BEFORE INSERT OR UPDATE OR DELETE
ON STAFF
BEGIN
    IF TO_CHAR(SYSDATE, 'DY', 'NLS_DATE_LANGUAGE=ENGLISH')
       IN ('SAT', 'SUN') THEN

        RAISE_APPLICATION_ERROR(
            -20001,
            'Access to STAFF table is restricted on weekends.'
        );

    END IF;
END;
/
