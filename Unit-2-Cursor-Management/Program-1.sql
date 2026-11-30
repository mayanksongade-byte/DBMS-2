
-- DBMS-2 Practical Assignment
-- Unit 2: Cursor Management
-- Program 1: Implicit Cursor using SQL%ROWCOUNT

SET SERVEROUTPUT ON;

BEGIN
    -- Increase Basic Pay by 10% for Department 10
    UPDATE STAFF
    SET BasicPay = BasicPay + (BasicPay * 0.10)
    WHERE Dno = 10;

    -- Check the number of records updated
    IF SQL%ROWCOUNT > 0 THEN

        DBMS_OUTPUT.PUT_LINE(
            SQL%ROWCOUNT ||
            ' staff members salary increased by 10%.'
        );

    ELSE

        DBMS_OUTPUT.PUT_LINE(
            'No staff members found in Department 10.'
        );

    END IF;

    -- Save the changes
    COMMIT;

END;
/
