
-- DBMS-2 Practical Assignment
-- Unit 4: Stored Procedures and Functions
-- Program 1: Increase Basic Pay Using Procedure

SET SERVEROUTPUT ON;

-- Create procedure to increase staff basic pay
CREATE OR REPLACE PROCEDURE INCREASE_BASIC_PAY
(
    p_dno IN NUMBER,
    p_percentage IN NUMBER
)
IS
BEGIN

    -- Increase basic pay for given department
    UPDATE STAFF
    SET BasicPay = BasicPay +
                   (BasicPay * p_percentage / 100)
    WHERE Dno = p_dno;

    -- Display appropriate message
    IF SQL%ROWCOUNT > 0 THEN

        DBMS_OUTPUT.PUT_LINE(
            SQL%ROWCOUNT ||
            ' staff members basic pay increased successfully.'
        );

    ELSE

        DBMS_OUTPUT.PUT_LINE(
            'No staff members found in this department.'
        );

    END IF;

    COMMIT;

END INCREASE_BASIC_PAY;
/

-- Call the procedure
DECLARE
    v_dno NUMBER := &Department_Number;
    v_percentage NUMBER := &Percentage;
BEGIN

    INCREASE_BASIC_PAY(v_dno, v_percentage);

END;
/
