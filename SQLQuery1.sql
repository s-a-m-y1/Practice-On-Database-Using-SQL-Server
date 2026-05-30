SELECT VehicleDetails.Engine, COUNT(*) FROM VehicleDetails
GROUP BY VehicleDetails.Engine

select * from VehicleDetails


SELECT VehicleDetails.Engine,  COUNT(*) as hh
FROM VehicleDetails

GROUP BY VehicleDetails.Engine;



SELECT Engine,Year,

COUNT(*) FROM VehicleDetails

GROUP BY Engine, Year;
select * from FuelTypes;

select count(*) as Total_Makes from
(

select distinct Makes.Make nmae ,  FuelTypes.FuelTypeName FType
 
 from Makes inner join VehicleDetails on  Makes.MakeID= VehicleDetails.MakeID  inner join  
 FuelTypes on VehicleDetails.FuelTypeID = FuelTypes.FuelTypeID
 where (FuelTypes.FuelTypeName='GAS')


)R1


SELECT  COUNT(DISTINCT Makes.Make) AS Total_Makes  , Makes.Make
from Makes

INNER JOIN VehicleDetails ON Makes.MakeID = VehicleDetails.MakeID   
INNER JOIN FuelTypes ON VehicleDetails.FuelTypeID = FuelTypes.FuelTypeID
WHERE FuelTypes.FuelTypeName = 'GAS' 
group by Makes.Make;


select DISTINCT  count( Makes.Make) as Total_Makes , Makes.Make as Name_Make , FuelTypes.FuelTypeName as typename

from Makes 

inner join VehicleDetails on Makes.MakeID = VehicleDetails.MakeID  

INNER JOIN FuelTypes ON VehicleDetails.FuelTypeID = FuelTypes.FuelTypeID 

group by   Makes.Make , FuelTypes.FuelTypeName


select * from VehicleDetails;

------------------
select  Makes.Make as Name_Ve , count(Makes.Make) as Total_Number

from Makes

inner join VehicleDetails on Makes.MakeID  = VehicleDetails.MakeID 

group by Makes.Make 
having count(Makes.Make)>20000
order by Total_Number DESC


---------------------------
select  Makes.Make as Name_Ve , count(*) as Total_Number
from Makes
inner join VehicleDetails on Makes.MakeID  = VehicleDetails.MakeID 
group by Makes.Make 
having count(*)>20000
order by Total_Number DESC



SELECT Makes.Make 
FROM  Makes
where Makes.Make like 'B%';

SELECT VehicleDetails.Vehicle_Display_Name
FROM VehicleDetails 
WHERE VehicleDetails.Vehicle_Display_Name LIKE 'A%';

SELECT Makes.Make from Makes
where Makes.Make like '%W';



select  * from DriveTypes
select distinct  Makes.Make , DriveTypes.DriveTypeName 
from DriveTypes  
inner join VehicleDetails on  DriveTypes.DriveTypeID = VehicleDetails.DriveTypeID
inner join Makes on Makes.MakeID = VehicleDetails.MakeID
where (DriveTypes.DriveTypeName ='FWD')




select  * from --  this is sub quary 
(

select distinct  Makes.Make , DriveTypes.DriveTypeName 
from DriveTypes  
inner join VehicleDetails on  DriveTypes.DriveTypeID = VehicleDetails.DriveTypeID
inner join Makes on Makes.MakeID = VehicleDetails.MakeID
where (DriveTypes.DriveTypeName ='FWD')

)RRT
--|-----------------------------|--
select * from VehicleDetails;
--|-----------------------------|--

--|-------------------------------------------------------------|--
 select Makes.Make , DriveTypes.DriveTypeName , COUNT(*) as total from DriveTypes

 inner join VehicleDetails on DriveTypes.DriveTypeID=VehicleDetails.DriveTypeID
 inner join Makes on VehicleDetails.MakeID = Makes.MakeID

 group by Makes.Make , DriveTypes.DriveTypeName 

 having COUNT(*)>10000

 order by Makes.Make ASC , total DESC 
--|-------------------------------------------------------------|--

--|-----------------------------------------|--
select * from VehicleDetails

where NumDoors is Null
--|-----------------------------------------|--

--|-----------------------------------------|--
select count(*) as TotalWithNoSpecifiedDoors from VehicleDetails

where NumDoors is Null
--|-----------------------------------------|--

--|-----------------------------------------------------------------------------------------------------------|--
select CAST(	(select count(*) as TotalWithNoSpecifiedDoors from VehicleDetails where NumDoors is Null) as float)
--|-----------------------------------------------------------------------------------------------------------|--

--|-----------------------------------------------------------------------------------------------------------|--
select (CAST(	(select count(*) as TotalWithNoSpecifiedDoors from VehicleDetails where NumDoors is Null) as float)
/Cast( (select count(*) from VehicleDetails as TotalVehicles) as float)) as PercOfNoSpecifiedDoors
--|-----------------------------------------------------------------------------------------------------------|--	

--|-----------------------------------------------------------------------------------------------------------|--
	SELECT (SELECT COUNT(*) * 1.0 FROM VehicleDetails WHERE NumDoors IS NULL) /
    (SELECT COUNT(*) FROM VehicleDetails) AS PercOfNoSpecifiedDoors
--|-----------------------------------------------------------------------------------------------------------|--

--|-----------------------------------------------------------------------------------------------------------|--
	select distinct VehicleDetails.MakeID  ID , Makes.Make Make  , SubModels.SubModelName Sub from VehicleDetails  

	inner join Makes on VehicleDetails.MakeID   = Makes.MakeID

	inner join  SubModels on VehicleDetails.SubModelID = SubModels.SubModelID

	 where SubModels.SubModelName ='Elite'
--|-----------------------------------------------------------------------------------------------------------|--



				
--000012111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000--


--|-----------------------------------------------------------------------------------------------------------|--
SELECT Makes.Make, VehicleDetails.*  FROM VehicleDetails 
INNER JOIN   Makes ON VehicleDetails.MakeID = Makes.MakeID
WHERE (VehicleDetails.Engine LIKE '%OHV%') AND (VehicleDetails.Engine_Cylinders = 4)

--|-----------------------------------------------------------------------------------------------------------|--
--|-----------------------------------------------------------------------------------------------------------|--
 select * from VehicleDetails 
 where Engine_Liter_Display > 3 and NumDoors =2
--|-----------------------------------------------------------------------------------------------------------|--
--|-----------------------------------------------------------------------------------------------------------|--
SELECT  BodyName,  VehicleDetails.* FROM  VehicleDetails
INNER JOIN Bodies ON VehicleDetails.BodyID = Bodies.BodyID
Where BodyName= 'Sport Utility' and Year > 2020
--|-----------------------------------------------------------------------------------------------------------|--
--|-----------------------------------------------------------------------------------------------------------|--
SELECT  bodyName, VehicleDetails.* FROM VehicleDetails 
INNER JOIN Bodies ON VehicleDetails.BodyID = Bodies.BodyID
Where BodyName in ('Coupe','Hatchback','Sedan')
--|-----------------------------------------------------------------------------------------------------------|--
--|-----------------------------------------------------------------------------------------------------------|--
SELECT  bodyName, VehicleDetails.* FROM VehicleDetails
INNER JOIN Bodies ON VehicleDetails.BodyID = Bodies.BodyID
Where BodyName in ('Coupe','Hatchback','Sedan') and Year in ( 2008, 2020, 2021)
--|-----------------------------------------------------------------------------------------------------------|--
--|-----------------------------------------------------------------------------------------------------------|--
select found=1 
where exists ( select top 1 * from VehicleDetails where Year =1950)
--|-----------------------------------------------------------------------------------------------------------|--
--|-----------------------------------------------------------------------------------------------------------|--
	  select distinct  VehicleDetails.Vehicle_Display_Name ,  VehicleDetails.NumDoors ,

	  case 
	  when NumDoors = 0 then 'ZERO'
	  when NumDoors = 1 then 'one'
	  when NumDoors = 2 then 'two'
	  when NumDoors = 3 then 'three'
	  when NumDoors = 4 then 'four'
	  when NumDoors = 5 then 'five'
	  when NumDoors = 6 then 'six'
	  when NumDoors = 8 then 'eight'
	  else 'UNknow'
	  end as SUBER 
	  from VehicleDetails
	  order by VehicleDetails.NumDoors DESC
--|-----------------------------------------------------------------------------------------------------------|--
	  Select VehicleDetails.Vehicle_Display_Name, Year, Age= YEAR(GetDate()) - VehicleDetails.year
      from VehicleDetails
      Order by Age Desc
--|-----------------------------------------------------------------------------------------------------------|--
--|-----------------------------------------------------------------------------------------------------------|--
select * from
( 
	Select VehicleDetails.Vehicle_Display_Name, Year, Age= YEAR(GetDate()) - VehicleDetails.year
	from VehicleDetails
) R1

Where Age between 15 and 25
--|-----------------------------------------------------------------------------------------------------------|--
--|-----------------------------------------------------------------------------------------------------------|--
-- Get Minimum Engine CC , Maximum Engine CC , and Average Engine CC of all Vehicles
select  Min(Engine_CC) as MinimimEngineCC,Max(Engine_CC) as MaximumEngineCC, AVG(Engine_CC)  as AverageEngineCC
from VehicleDetails
--|-----------------------------------------------------------------------------------------------------------|--
--|-----------------------------------------------------------------------------------------------------------|--
-- Get all vehicles that have the minimum Engine_CC
Select VehicleDetails.Vehicle_Display_Name from VehicleDetails
where Engine_CC = ( select  Min(Engine_CC) as MinEngineCC  from VehicleDetails )
--|-----------------------------------------------------------------------------------------------------------|--
--|-----------------------------------------------------------------------------------------------------------|--
-- Get all vehicles that have the Maximum Engin_CC
Select VehicleDetails.Vehicle_Display_Name from VehicleDetails
where Engine_CC = ( select  Max(Engine_CC) as MinEngineCC  from VehicleDetails )
--|-----------------------------------------------------------------------------------------------------------|--
--|-----------------------------------------------------------------------------------------------------------|--
-- Get all vehicles that have  Engin_CC below average
Select VehicleDetails.Vehicle_Display_Name from VehicleDetails
where Engine_CC < ( select  avg(Engine_CC) as MinEngineCC  from VehicleDetails )
--|-----------------------------------------------------------------------------------------------------------|--\
--|-----------------------------------------------------------------------------------------------------------|--
-- Get total vehicles that have  Engin_CC above average
select Count(*) as NumberOfVehiclesAboveAverageEngineCC from
(
Select ID,VehicleDetails.Vehicle_Display_Name from VehicleDetails
where Engine_CC > ( select  Avg(Engine_CC) as MinEngineCC  from VehicleDetails )
) R1
--|-----------------------------------------------------------------------------------------------------------|--
--|-----------------------------------------------------------------------------------------------------------|--
-- Get all unique  Engin_CC and sort them Desc
Select  distinct  Engine_CC from VehicleDetails
Order By Engine_CC Desc
--|-----------------------------------------------------------------------------------------------------------|--
--|-----------------------------------------------------------------------------------------------------------|--
-- Get the maximum 3 Engine CC
Select  distinct top 3 Engine_CC from VehicleDetails
Order By Engine_CC Desc
--|-----------------------------------------------------------------------------------------------------------|--


		
--|-----------------------------------------------------------------------------------------------------------|--
-- Get all vehicles that has one of the Max 3 Engine CC
Select Vehicle_Display_Name from VehicleDetails
where Engine_CC in 
(	
Select  distinct top 3 Engine_CC from VehicleDetails
Order By Engine_CC Desc
)
--|-----------------------------------------------------------------------------------------------------------|--
--|-----------------------------------------------------------------------------------------------------------|--
-- Get all Makes  that manufactures one of the Max 3 Engine CC

SELECT distinct Makes.Make FROM VehicleDetails
INNER JOIN Makes ON VehicleDetails.MakeID = Makes.MakeID

WHERE VehicleDetails.Engine_CC IN (
    SELECT DISTINCT TOP (3) Engine_CC 
    FROM VehicleDetails 
    ORDER BY Engine_CC DESC
)
--|-----------------------------------------------------------------------------------------------------------|--


--|-----------------------------------------------------------------------------------------------------------|--
select Engine_CC,CASE
		WHEN Engine_CC between 0 and 1000 THEN 100
		WHEN Engine_CC between 1001 and 2000 THEN 200
		WHEN Engine_CC between 2001 and 4000 THEN 300
		WHEN Engine_CC between 4001 and 6000 THEN 400
		WHEN Engine_CC between 6001 and 8000 THEN 500
		WHEN Engine_CC > 8000 THEN 600	
		ELSE 0 END as Tax

from (select distinct Engine_CC from VehicleDetails) R1
order by Engine_CC
--|-----------------------------------------------------------------------------------------------------------|--
--|-----------------------------------------------------------------------------------------------------------|--
SELECT   Makes.Make, Sum(VehicleDetails.NumDoors) AS TotalNumberOfDoors
FROM  VehicleDetails
INNER JOIN Makes ON VehicleDetails.MakeID = Makes.MakeID
Group By Make
Order By TotalNumberOfDoors desc
--|-----------------------------------------------------------------------------------------------------------|--
--|-----------------------------------------------------------------------------------------------------------|--
SELECT Makes.Make, Sum(VehicleDetails.NumDoors) AS TotalNumberOfDoors
FROM  VehicleDetails
INNER JOIN   Makes ON VehicleDetails.MakeID = Makes.MakeID
Group By Make
Having Make='Ford'
--|-----------------------------------------------------------------------------------------------------------|--
--|-----------------------------------------------------------------------------------------------------------|--
SELECT  Makes.Make, COUNT(*) AS NumberOfModels
FROM Makes 
INNER JOIN  MakeModels ON Makes.MakeID = MakeModels.MakeID
GROUP BY Makes.Make
Order By NumberOfModels Desc	
--|-----------------------------------------------------------------------------------------------------------|--
--|-----------------------------------------------------------------------------------------------------------|--
SELECT  top 3  Makes.Make, COUNT(*) AS NumberOfModels
FROM Makes 
INNER JOIN MakeModels ON Makes.MakeID = MakeModels.MakeID
GROUP BY Makes.Make
Order By NumberOfModels Desc
--|-----------------------------------------------------------------------------------------------------------|--
--|-----------------------------------------------------------------------------------------------------------|--
select Max(NumberOfModels) as MaxNumberOfModels
from
(
SELECT  Makes.Make, COUNT(*) AS NumberOfModels
FROM Makes 
INNER JOIN MakeModels ON Makes.MakeID = MakeModels.MakeID 
GROUP BY Makes.Make
) R1
--|-----------------------------------------------------------------------------------------------------------|--
--|-----------------------------------------------------------------------------------------------------------|--
SELECT Makes.Make, COUNT(*) AS NumberOfModels FROM Makes 
INNER join MakeModels ON Makes.MakeID = MakeModels.MakeID GROUP BY Makes.Make
having COUNT(*) =(select Max(NumberOfModels) as MaxNumberOfModels from(SELECT   MakeID, COUNT(*) AS NumberOfModels FROM MakeModels GROUP BY MakeID) R1)	
--|-----------------------------------------------------------------------------------------------------------|--
SELECT Makes.Make, COUNT(*) AS NumberOfModele FROM  Makes 
INNER JOIN MakeModels ON Makes.MakeID = MakeModels.MakeID GROUP BY Makes.Make having COUNT(*) = (select min(NumberOfModels) as MaxNumberOfModels from
(SELECT  MakeID, COUNT(*) AS NumberOfModels FROM MakeModels GROUP BY Makes.Make) R1 )
--|-----------------------------------------------------------------------------------------------------------|--

SELECT Engine,Year
FROM VehicleDetails

GROUP BY Engine
