
-- Unit 5: Triggers
-- Program 3: Store old STAFF records in NEWSTAFF during UPDATE

CREATE OR REPLACE TRIGGER BACKUP_OLD_STAFF
BEFORE UPDATE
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
        :OLD.SID,
        :OLD.SName,
        :OLD.Dno,
        :OLD.Dname,
        :OLD.Gender,
        :OLD.Age,
        :OLD.BasicPay
    );
END;
/
