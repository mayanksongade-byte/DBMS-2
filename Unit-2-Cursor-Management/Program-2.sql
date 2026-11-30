
-- DBMS-2 Practical Assignment
-- Unit 2: Cursor Management
-- Program 2: Display Top 3 Highest Paid Staff
-- Using Cursor FOR Loop

SET SERVEROUTPUT ON;

DECLARE

    -- Declare cursor to fetch top 3 highest paid staff
    CURSOR staff_cursor IS
        SELECT SName, BasicPay
        FROM (
            SELECT SName, BasicPay
            FROM STAFF
            ORDER BY BasicPay DESC
        )
        WHERE ROWNUM <= 3;

BEGIN

    -- Cursor FOR Loop automatically opens and closes cursor
    FOR staff_record IN staff_cursor
    LOOP

        -- Display staff name and basic pay
        DBMS_OUTPUT.PUT_LINE(
            'Staff Name: ' || staff_record.SName
        );

        DBMS_OUTPUT.PUT_LINE(
            'Basic Pay: ' || staff_record.BasicPay
        );

        DBMS_OUTPUT.PUT_LINE('----------------------');

    END LOOP;

END;
/
