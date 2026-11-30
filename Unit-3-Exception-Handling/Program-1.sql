
-- DBMS-2 Practical Assignment
-- Unit 3: Exception Handling
-- Program 1: ZERO_DIVIDE Exception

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
    -- Handle division by zero error
    WHEN ZERO_DIVIDE THEN
        DBMS_OUTPUT.PUT_LINE(
            'Error: Cannot divide a number by zero.'
        );

END;
/
