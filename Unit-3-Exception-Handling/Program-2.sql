
-- DBMS-2 Practical Assignment
-- Unit 3: Exception Handling
-- Program 2: User Defined Exception
-- Exception Name: DEPT_NOT_AVAILABLE

SET SERVEROUTPUT ON;

-- Create STAFF_BACKUP table once before running this program
-- CREATE TABLE STAFF_BACKUP AS
-- SELECT * FROM STAFF WHERE 1 = 0;

DECLARE

    -- Accept department number from user
    v_dno NUMBER := &DNO;

    -- Variable to count staff records
    v_count NUMBER := 0;

    -- Declare user-defined exception
    DEPT_NOT_AVAILABLE EXCEPTION;

    -- Declare cursor to fetch staff records
    CURSOR staff_cursor IS
        SELECT SID, SName, Dno, Dname, Gender, Age, BasicPay
        FROM STAFF
        WHERE Dno = v_dno;

BEGIN

    -- Fetch staff records using cursor FOR loop
    FOR staff_record IN staff_cursor
    LOOP

        -- Insert staff records into backup table
        INSERT INTO STAFF_BACKUP
        (SID, SName, Dno, Dname, Gender, Age, BasicPay)
        VALUES
        (staff_record.SID,
         staff_record.SName,
         staff_record.Dno,
         staff_record.Dname,
         staff_record.Gender,
         staff_record.Age,
         staff_record.BasicPay);

        -- Increase record count
        v_count := v_count + 1;

    END LOOP;

    -- Check whether department records exist
    IF v_count = 0 THEN
        RAISE DEPT_NOT_AVAILABLE;
    END IF;

    -- Save inserted records
    COMMIT;

    DBMS_OUTPUT.PUT_LINE(
        v_count || ' staff records inserted successfully.'
    );

EXCEPTION

    -- Handle user-defined exception
    WHEN DEPT_NOT_AVAILABLE THEN
        DBMS_OUTPUT.PUT_LINE(
            'Error: Department not available.'
        );

END;
/
