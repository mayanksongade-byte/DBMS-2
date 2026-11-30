
-- Unit 5: Triggers
-- Program 2: Insert new STAFF records into NEWSTAFF table

-- Create NEWSTAFF table if it does not already exist.
-- This table structure matches the STAFF table.

-- CREATE TABLE NEWSTAFF (
--     SID NUMBER,
--     SName VARCHAR2(100),
--     Dno NUMBER,
--     Dname VARCHAR2(100),
--     Gender VARCHAR2(10),
--     Age NUMBER,
--     BasicPay NUMBER
-- );

-- Create trigger to copy newly inserted STAFF records.

CREATE OR REPLACE TRIGGER COPY_NEW_STAFF
AFTER INSERT
ON STAFF
FOR EACH ROW
BEGIN
    INSERT INTO NEWSTAFF (
        SID,
        SName,
        Dno,
        Dname,
        Gender,
        Age,
        BasicPay
    )
    VALUES (
        :NEW.SID,
        :NEW.SName,
        :NEW.Dno,
        :NEW.Dname,
        :NEW.Gender,
        :NEW.Age,
        :NEW.BasicPay
    );
END;
/
