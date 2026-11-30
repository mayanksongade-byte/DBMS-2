
-- DBMS-2 Practical Assignment
-- Unit 3: Exception Handling
-- Program 3: SQLCODE and SQLERRM

SET SERVEROUTPUT ON;

DECLARE
    -- Declare variables
    v_num1 NUMBER := 100;
    v_num2 NUMBER := 0;
    v_result NUMBER;

BEGIN
    -- Perform division
    v_result := v_num1 / v_num2;

    -- Display result
    DBMS_OUTPUT.PUT_LINE('Result: ' || v_result);

EXCEPTION
    WHEN OTHERS THEN

        -- Display Oracle error code
        DBMS_OUTPUT.PUT_LINE(
            'SQL Error Code: ' || SQLCODE
        );

        -- Display Oracle error message
        DBMS_OUTPUT.PUT_LINE(
            'SQL Error Message: ' || SQLERRM
        );

END;
/
