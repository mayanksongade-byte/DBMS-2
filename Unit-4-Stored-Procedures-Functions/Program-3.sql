
-- Unit 4: Stored Procedures and Functions
-- Program 3: Function to calculate square of a number

-- Create a function to return the square of a number.
CREATE OR REPLACE FUNCTION FIND_SQUARE(
    P_NUM IN NUMBER
)
RETURN NUMBER
IS
BEGIN
    RETURN P_NUM * P_NUM;
END;
/

-- Execute the function using a separate PL/SQL block.
DECLARE
    V_NUM NUMBER := &Enter_Number;
    V_RESULT NUMBER;
BEGIN
    V_RESULT := FIND_SQUARE(V_NUM);

    DBMS_OUTPUT.PUT_LINE('Number: ' || V_NUM);
    DBMS_OUTPUT.PUT_LINE('Square: ' || V_RESULT);
END;
/

-- Execute the function on the command line.
-- Example:
-- SELECT FIND_SQUARE(5) FROM DUAL;
