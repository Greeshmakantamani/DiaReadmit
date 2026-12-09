create database admission;

use admission;

show tables;

rename table cleaned_diabatics_data_set to Patientrecords;

drop  table cleaned_diabatics_data_set;

select * from patientrecords limit 5;

select * from admission_data;

select * from admission_source_data;

select * from discharge_depsoition_data;

select count(*)  as totalpeople from patientrecords;

select gender,count(*)  as totalpeople from patientrecords group by gender;

select race,count(*)  as totalpeople from patientrecords group by race;

select age,count(*)  as totalpeople from patientrecords group by age;

select readmitted,count(*)  as totalpeople from patientrecords group by readmitted;

select avg(time_in_hospital)  as avgtimeinhospital from patientrecords;

select max(time_in_hospital)  as maxtimeinhospital, min(time_in_hospital)  as mintimeinhospital from patientrecords;

select * from patientrecords;

select medical_specialty,count(*) as totalpeople from patientrecords group by medical_specialty order by count(*) desc limit 10;

select avg(num_medications) as avgmedications from patientrecords;

select avg(num_lab_procedures) as avglabprocedures from patientrecords;

select count(p.admission_type_id) as count,a.description from patientrecords p join
admission_data a on p.admission_type_id = a.admission_type_id 
group by a.description;

select count(p.discharge_disposition_id) as count,d.description from patientrecords p join
discharge_depsoition_data d on p.discharge_disposition_id = d.discharge_disposition_id
group by d.description;

select count(*) as totalpeople from patientrecords where time_in_hospital > 10;

select age,count(*) as totalppl from patientrecords group by age order by count(*) desc limit 2;

select age,avg(readmitted) as readmissionstatus from patientrecords group by age order by count(readmitted) desc;

select gender,avg(readmitted) as readmissionstatus from patientrecords group by gender order by count(readmitted) desc;

select * from patientrecords;

select readmitted,avg(num_medications) as avaeragemedication from patientrecords group by readmitted;

select readmitted,avg(time_in_hospital) as avaeragemedication from patientrecords group by readmitted;

select patient_nbr,diag_1 from patientrecords where readmitted = 1;

select age,avg(readmitted) as readmiisions from patientrecords group by age order by avg(readmitted) desc limit 1;

select patient_nbr,dense_rank() over(partition by time_in_hospital order by age asc) as agernk from patientrecords;

select patient_nbr,
case when time_in_hospital >=1 and time_in_hospital <=3 then "Short"
	when time_in_hospital between 4 and 7 then "Medium Stay"
    else "Long stay"
    end as "STAY" 
from patientrecords;

select patient_nbr from patientrecords where time_in_hospital >  ( select avg(time_in_hospital) from patientrecords);


SELECT age,
       AVG(readmitted) AS readmission_rate,
       AVG(time_in_hospital) AS avg_stay,
       AVG(num_medications) AS avg_medications
FROM patientrecords
GROUP BY age;


WITH age_rates AS (
    SELECT age,
           AVG(readmitted) AS rate
    FROM patientrecords
    GROUP BY age
)
SELECT *
FROM age_rates
ORDER BY rate DESC
LIMIT 5;