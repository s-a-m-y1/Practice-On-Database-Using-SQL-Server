select * from VehicleMasterDetails


-- select name make 
select Makes.Make, count(*)  as Total_Number_Of_makes from VehicleMasterDetails

inner join Makes on VehicleMasterDetails.MakeID = Makes.MakeID
where  VehicleMasterDetails.Year between 1950 and 2000
group by Makes.Make
having COUNT(*)>12000
order by Total_Number_Of_makes Desc;



create view VehicleMasterDetails  as
select   v.ID, v.MakeID, ma.Make,v.ModelID, m.ModelName, v.SubModelID, s.SubModelName, v.BodyID,b.BodyName,v.Vehicle_Display_Name,v.Year, v.DriveTypeID,d.DriveTypeName,v.Engine, v.Engine_CC, v.Engine_Cylinders, v.Engine_Liter_Display, v.FuelTypeID, f.FuelTypeName,v.NumDoors

from VehicleDetails v
join SubModels s
on s.SubModelID = v.SubModelID

join MakeModels m
on s.ModelID = m.ModelID

join Makes ma
on m.MakeID = ma.MakeID

left join Bodies b
on v.BodyID = b.BodyID

left join DriveTypes d
on d.DriveTypeID = v.DriveTypeID

left join FuelTypes f
on f.FuelTypeID = v.FuelTypeID;
-----------



CREATE TABLE DB_FULLY_PRACTS
(

ID_FULY INT PRIMARY KEY IDENTITY(1,1) NOT NULL ,





);

SELECT  VehicleDetails.Engine ,VehicleDetails.Engine_Cylinders , VehicleDetails.Engine_Liter_Display FROM VehicleDetails

INNER JOIN DB_FULLY_PRACTS

ON DB_FULLY_PRACTS.ID_FULY = VehicleDetails.BodyID;

SELECT * FROM DB_FULLY_PRACTS;
SELECT count(*) as numberOFV FROM VehicleDetails
where year <= 1990 and Year <= 2000 ;

Select Year,Count(*)as NumberOfCars from VehicleDetails VD
where VD.Year between 1950 and 2000
group by Year




select top 3  Makes.make , count(*) as number_VD
from VehicleDetails  inner join makes  on VehicleDetails.MakeID  =Makes .MakeID
where(VehicleDetails.Year between 1950 and 2000  )
group by Makes.Make
order by  number_VD Desc ;


select  Makes.make , count(*) as number_VD
from VehicleDetails  inner join makes  on VehicleDetails.MakeID  =Makes .MakeID

where(VehicleDetails.Year between 1950 and 2000  )
group by Makes.Make
having COUNT(*)>12000
order by  number_VD Desc ;


select * from
(
select Makes.make , count(*) as number_VD
from VehicleDetails  inner join makes  on VehicleDetails.MakeID  =Makes .MakeID

where(VehicleDetails.Year between 1950 and 2000  )
group by Makes.Make


)R1


where number_VD>12000





-- all makes 12,000 in yaers 1990 and 2000;


--FROM + JOIN → دمج الجداول
--WHERE → فلترة البيانات
--GROUP BY → تجميع
--HAVING → فلترة المجموعات
--SELECT → اختيار الأعمدة
--ORDER BY → ترتيب النتيجة

--select *,cast (number_VD as float ) / cast (Total as float ) as perc  from 
----(

--select Makes.Make, FuelTypes.FuelTypeName , COUNT(* )as koko from 

----select Makes.make , count(*) as number_VD , (select COUNT(*) from VehicleDetails  )as Total
----from VehicleDetails  inner join makes  on VehicleDetails.MakeID  =Makes .MakeID

--where(VehicleDetails.Year between 1950 and 2000  )
--group by Makes.Make , FuelTypes.FuelTypeName
--order by Makes.Make Desc


--)R1


select VEH.* , FuelTypes.FuelTypeName from VehicleDetails as VEH
inner join FuelTypes on 
VEH.FuelTypeID = FuelTypes.FuelTypeID
where FuelTypes.FuelTypeName = 'GAS'


select FU.*  , FuelTypes.FuelTypeName from VehicleDetails as FU
inner join FuelTypes on 
FU.FuelTypeID = FuelTypes.FuelTypeID
where FuelTypes.FuelTypeName = 'GAS'