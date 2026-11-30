
-- DBMS-2 Practical Assignment
-- Unit 4: Stored Procedures and Functions
-- Program 2: Search Staff Using IN and OUT Parameters

SET SERVEROUTPUT ON;

-- Create SEARCH_STAFF procedure
CREATE OR REPLACE PROCEDURE SEARCH_STAFF
(
    p_sid IN NUMBER,
    p_name OUT VARCHAR2
)
IS
BEGIN

    -- Search staff name using Staff ID
    SELECT SName
    INTO p_name
    FROM STAFF
    WHERE SID = p_sid;

EXCEPTION

    -- Handle staff ID not found
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            'Error: Staff ID not found.'
        );

END SEARCH_STAFF;
/

-- PL/SQL block to call the procedure
DECLARE

    -- Input staff ID
    v_sid NUMBER := &Staff_ID;

    -- Variable to receive output staff name
    v_name VARCHAR2(50);

BEGIN

    -- Call SEARCH_STAFF procedure
    SEARCH_STAFF(v_sid, v_name);

    -- Display staff details
    DBMS_OUTPUT.PUT_LINE('Staff ID: ' || v_sid);
    DBMS_OUTPUT.PUT_LINE('Staff Name: ' || v_name);

EXCEPTION

    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE(SQLERRM);

END;
/
