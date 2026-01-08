Create database healthcare_db;
use healthcare_db;
select * from patient;
select * from doctors;
select * from visits;
select * from treatment;
select * from lab_result;

-- KPI 1 Total patient
create table KPI_1 select count(`Patient ID`) as Total_Patients FROM patient;
SELECT * FROM KPI_1;

-- KPI 2 Total Doctor
create table KPI_2 select count(`DOCTOR ID`) as Total_doctors from doctors;
SELECT * FROM KPI_2;

-- KPI 3 Total visits
create table KPI_3 select count( `VISIT ID`) as Total_visits from visits;
SELECT * FROM KPI_3;

-- KPI 4 Average Age of patients
create table KPI_4 select round(avg(age),2) as Average_Age_of_patients from patient;
SELECT * FROM KPI_4;

-- KPI 5 Top 5 Diagnosed condition
create table KPI_5 SELECT ifnull((diagnosis),"Total"),
       COUNT(*) AS diagnosis_count
FROM visits
GROUP BY diagnosis with rollup
ORDER BY diagnosis_count DESC
LIMIT 6;
SELECT * FROM KPI_5;

-- KPI 6 Follow up Rate
create table KPI_6 SELECT 
    concat(round((SUM(`Follow Up Required` = 'Yes') / COUNT(*)) * 100,2),"%") AS follow_up_rate
FROM visits;
SELECT * FROM KPI_6;

-- KPI 7 Average treatment cost per visit
create table KPI_7 select CONCAT('$',round(avg(`Treatment Cost`),2)) as Average_reatment_cost_per_visit from treatment;
SELECT * FROM KPI_7;

-- KPI 8 Total Lab test conducted
create table KPI_8 select count(`Lab Result ID`) as Total_Lab_test_conducted from lab_result;
SELECT * FROM KPI_8;

-- KPI 9 Percentage of Abnormal lab results
create table KPI_9 SELECT 
    concat(round((SUM(`Test Result` = 'Abnormal') / COUNT(*)) * 100,2),"%") AS Abnormal_lab_results
FROM lab_result;
SELECT * FROM KPI_9;

-- KPI 10 Doctor workload (Average patient per doctor)
create table KPI_10 select round(count(distinct `Patient ID`)/count(distinct `DOCTOR ID`),0) as Doctor_workload from visits;
SELECT * FROM KPI_10;

-- KPI 11 Use join and create table
create table KPI_11 SELECT 
    patient.`First Name`,
    patient.lastName,
    visits.`Visit Date`,
    visits.`Reason for visit`,
    treatment.`Medication Prescribed`,
    lab_result.`Test Name`,
    lab_result.`Test Result`
FROM patient
JOIN visits 
    ON patient.`Patient ID` = visits.`Patient ID`
LEFT JOIN treatment 
    ON visits.`Visit ID` = treatment.`Visit ID`
LEFT JOIN lab_result 
    ON visits.`Visit ID` = lab_result.`Visit ID`;
SELECT * FROM KPI_11;


