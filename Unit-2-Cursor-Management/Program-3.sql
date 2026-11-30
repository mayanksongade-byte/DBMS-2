
-- DBMS-2 Practical Assignment
-- Unit 2: Cursor Management
-- Program 3: Parameterized Cursor
-- Display Department-wise Basic Pay and Total Gross Pay

SET SERVEROUTPUT ON;

DECLARE

    -- Parameterized cursor to fetch staff of a department
    CURSOR staff_cursor(p_dno NUMBER) IS
        SELECT SID, SName, BasicPay
        FROM STAFF
        WHERE Dno = p_dno;

    v_total_gross NUMBER;

BEGIN

    -- Loop through all departments
    FOR dept_record IN (
        SELECT DISTINCT Dno, Dname
        FROM STAFF
        ORDER BY Dno
    )
    LOOP

        DBMS_OUTPUT.PUT_LINE('Department: ' || dept_record.Dname);
        DBMS_OUTPUT.PUT_LINE('Department Number: ' || dept_record.Dno);

        DBMS_OUTPUT.PUT_LINE('Staff Details:');

        -- Call parameterized cursor for current department
        FOR staff_record IN staff_cursor(dept_record.Dno)
        LOOP

            DBMS_OUTPUT.PUT_LINE(
                'Staff ID: ' || staff_record.SID ||
                ' | Name: ' || staff_record.SName ||
                ' | Basic Pay: ' || staff_record.BasicPay
            );

        END LOOP;

        -- Calculate department-wise total gross pay
        SELECT NVL(
            SUM(BasicPay + (BasicPay * 0.50)
                + (BasicPay * 0.15) + 500
                - (BasicPay * 0.10)), 0
        )
        INTO v_total_gross
        FROM STAFF
        WHERE Dno = dept_record.Dno;

        -- Display total gross pay
        DBMS_OUTPUT.PUT_LINE(
            'Department Total Gross Pay: ' || v_total_gross
        );

        DBMS_OUTPUT.PUT_LINE('-----------------------------');

    END LOOP;

END;
/
