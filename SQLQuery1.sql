use Class ;
select * from Studants;


insert into  Studants(ID , Name , Age ,Phone)
VALUES  ( 10 ,'sam' , 18  ,'241515' );



insert into OldStudants
SELECT *
INTO OldStudents
FROM Students
WHERE Age <= 18;