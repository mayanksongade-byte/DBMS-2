
-- DBMS-2 Practical Assignment
-- Unit 1: PL/SQL Basics
-- Program 3: Calculate Gross Pay of Staff

SET SERVEROUTPUT ON;

-- STAFF table structure (create only if it does not already exist)

-- CREATE TABLE STAFF (
--     SID NUMBER PRIMARY KEY,
--     SName VARCHAR2(50),
--     Dno NUMBER,
--     Dname VARCHAR2(50),
--     Gender VARCHAR2(10),
--     Age NUMBER,
--     BasicPay NUMBER(10,2)
-- );

DECLARE
    -- Accept Staff ID from user
    v_sid NUMBER := &SID;

    -- Variables to store staff details
    v_name STAFF.SName%TYPE;
    v_basic_pay STAFF.BasicPay%TYPE;

    -- Variables for salary components
    v_hra NUMBER;
    v_da NUMBER;
    v_medical NUMBER := 500;
    v_pf NUMBER;
    v_gross_pay NUMBER;

BEGIN
    -- Get staff name and basic pay using SID
    SELECT SName, BasicPay
    INTO v_name, v_basic_pay
    FROM STAFF
    WHERE SID = v_sid;

    -- Calculate HRA (15% of Basic Pay)
    v_hra := v_basic_pay * 0.15;

    -- Calculate DA (50% of Basic Pay)
    v_da := v_basic_pay * 0.50;

    -- Calculate PF (10% of Basic Pay)
    v_pf := v_basic_pay * 0.10;

    -- Calculate Gross Pay
    v_gross_pay :=
        v_basic_pay + (v_da + v_hra + v_medical) - v_pf;

    -- Display staff details
    DBMS_OUTPUT.PUT_LINE('Staff ID: ' || v_sid);
    DBMS_OUTPUT.PUT_LINE('Staff Name: ' || v_name);
    DBMS_OUTPUT.PUT_LINE('Basic Pay: ' || v_basic_pay);
    DBMS_OUTPUT.PUT_LINE('HRA: ' || v_hra);
    DBMS_OUTPUT.PUT_LINE('DA: ' || v_da);
    DBMS_OUTPUT.PUT_LINE('Medical: ' || v_medical);
    DBMS_OUTPUT.PUT_LINE('PF: ' || v_pf);
    DBMS_OUTPUT.PUT_LINE('Gross Pay: ' || v_gross_pay);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Staff ID not found.');

END;
/
