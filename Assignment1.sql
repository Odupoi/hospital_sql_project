-- Assignment

--1. Retrieve the list of all male patients who were born after 1990, including their patient ID, first 
-- name, last name, and date of birth.  

select "PatientID", "FirstName", "LastName", "DateOfBirth"
from patients p 
where 	"Gender" = 'male'
	and	p."DateOfBirth" > DATE '1990-01-01';

-- 2. Produce a report showing the ten most recent appointments in the system, ordered from the 
-- newest to the oldest. 

select * 
from appointments a
order by a."AppointmentDate" desc
limit 10;

-- 3. Generate a report that shows all appointments along with the full names of the patients and 
-- doctors involved. 

select a."AppointmentID", a."PatientID", 
concat(p."FirstName", ' ' , p."LastName") as patientfullname,
concat(d."FirstName", ' ' , d."LastName") as doctorsname
from appointments a 
join patients p
on a."PatientID" = p."PatientID" 
join doctors d 
on a."DoctorID" = d."DoctorID";

-- 4. . Prepare a list that shows all patients together with any treatments they have received, ensuring 
-- that patients without treatments also appear in the results. 


select 
	p."PatientID",
    p."FirstName",
    p."LastName",
    a."AppointmentID",
    t."TreatmentID",
    t."TreatmentType",
    t."Outcome"
from patients p 
left join appointments a 
on a."PatientID" = p."PatientID" 
left join treatments t
on t."AppointmentID" = a."AppointmentID";

-- 5. Identify any treatments recorded in the system that do not have a matching appointment.

select t."TreatmentID", t."TreatmentType", t."AppointmentID"
from treatments t 
where t."AppointmentID" is NULL;


-- 6. Create a summary that shows how many appointments each doctor has handled, ordered from 
-- the highest to the lowest count.  

select 
	d."DoctorID",
	concat(d."FirstName", ' ' , d."LastName") as doctorsname,
	count(a."AppointmentID") as totalappointments
	from doctors d
	left join appointments a  
	on d."DoctorID" = a."DoctorID"
group by d."DoctorID", d."FirstName", d."LastName"
order by totalappointments desc;


-- 7. Produce a list of doctors who have handled more than twenty appointments, showing their 
-- doctor ID, specialization, and total appointment count.


select d."DoctorID" , d."Specialization",
concat(d."FirstName", ' ' , d."LastName" ) as doctorsname,
count(a."AppointmentID") as totalappointments
from doctors d 
left join appointments a 
on d."DoctorID" = a."DoctorID" 
group by d."DoctorID" , d."Specialization", d."FirstName", d."LastName"
having count(a."AppointmentID") > 20
order by totalappointments desc;



