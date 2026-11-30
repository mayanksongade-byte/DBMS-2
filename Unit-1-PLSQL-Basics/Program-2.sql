
-- DBMS-2 Practical Assignment
-- Unit 1: PL/SQL Basics
-- Program 2: Calculate Student Total, Percentage and Grade

-- Create STUDENT_MARKS table
CREATE TABLE STUDENT_MARKS (
    Stud_ID NUMBER PRIMARY KEY,
    Stud_Name VARCHAR2(50),
    M1 NUMBER,
    M2 NUMBER,
    M3 NUMBER,
    M4 NUMBER,
    M5 NUMBER,
    Total NUMBER,
    Percentage NUMBER(5,2),
    Grade VARCHAR2(5)
);

-- Insert sample student record
INSERT INTO STUDENT_MARKS
(Stud_ID, Stud_Name, M1, M2, M3, M4, M5)
VALUES
(1, 'Mayank', 80, 75, 90, 85, 70);

-- Enable output
SET SERVEROUTPUT ON;

DECLARE
    -- Variable to accept student ID
    v_stud_id NUMBER := &Stud_ID;

    -- Variables to store student details
    v_name STUDENT_MARKS.Stud_Name%TYPE;
    v_total NUMBER;
    v_percentage NUMBER(5,2);
    v_grade VARCHAR2(5);

BEGIN
    -- Calculate total marks of the student
    SELECT Stud_Name, M1 + M2 + M3 + M4 + M5
    INTO v_name, v_total
    FROM STUDENT_MARKS
    WHERE Stud_ID = v_stud_id;

    -- Calculate percentage out of 500
    v_percentage := (v_total / 500) * 100;

    -- Calculate grade
    IF v_percentage >= 90 THEN
        v_grade := 'A+';
    ELSIF v_percentage >= 80 THEN
        v_grade := 'A';
    ELSIF v_percentage >= 70 THEN
        v_grade := 'B';
    ELSIF v_percentage >= 60 THEN
        v_grade := 'C';
    ELSIF v_percentage >= 50 THEN
        v_grade := 'D';
    ELSE
        v_grade := 'F';
    END IF;

    -- Update student marks table
    UPDATE STUDENT_MARKS
    SET Total = v_total,
        Percentage = v_percentage,
        Grade = v_grade
    WHERE Stud_ID = v_stud_id;

    -- Display student details
    DBMS_OUTPUT.PUT_LINE('Student Name: ' || v_name);
    DBMS_OUTPUT.PUT_LINE('Total Marks: ' || v_total);
    DBMS_OUTPUT.PUT_LINE('Percentage: ' || v_percentage);
    DBMS_OUTPUT.PUT_LINE('Grade: ' || v_grade);

    COMMIT;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Student ID not found.');

END;
/
