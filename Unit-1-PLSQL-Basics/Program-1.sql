
-- DBMS-2 Practical Assignment
-- Unit 1: PL/SQL Basics
-- Program 1: Calculate Simple Interest

SET SERVEROUTPUT ON;

DECLARE
    -- Declare variables to store input values
    loan_amount NUMBER := &loan_amount;
    annual_rate NUMBER := &annual_rate;
    years NUMBER := &years;

    -- Variable to store calculated simple interest
    simple_interest NUMBER;

BEGIN
    -- Calculate Simple Interest
    simple_interest :=
        (loan_amount * annual_rate * years) / 100;

    -- Display the result
    DBMS_OUTPUT.PUT_LINE('Loan Amount: ' || loan_amount);
    DBMS_OUTPUT.PUT_LINE('Annual Rate: ' || annual_rate);
    DBMS_OUTPUT.PUT_LINE('Number of Years: ' || years);
    DBMS_OUTPUT.PUT_LINE('Simple Interest: ' || simple_interest);

END;
/
