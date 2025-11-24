-- =============================================
-- HỌ TÊN: [Nguyễn An Khánh]
-- LỚP: [qtkd2] 
-- MÃ ĐỀ: [4]
-- Phần 1
create database  HospitalManagement;
use HospitalManagement;
create table Patients (
    Patient_id varchar(10) primary key,
    Full_Name varchar(100) not null,
    DOB date,
    Gender enum('Nam', 'Nu') default 'Nam',
    Phone_Number varchar(15) unique
);
create table Doctors (
    Doctor_id varchar(10) primary key,
    Full_Name varchar(100) not null,
    Specialization varchar(50),
    Years_Of_Experience int
);
create table MedicalRecords (
    Patient_id varchar(10),
    Doctor_id varchar(10),
    Exam_Date date,
    Diagnosis varchar(255),
    Fee decimal(10, 2),
   primary key (Patient_id, Doctor_id),
    foreign key (Patient_id) references Patients(Patient_id),
   foreign key (Doctor_id) references Doctors(Doctor_id)
    );
    -- PHẦN 2
    insert into Patients (Patient_id, Full_Name, DOB, Gender, Phone_Number) values
('BN01', 'Nguyen Van An', '1990-01-01', 'Nam', '0901111111'),
('BN02', 'Tran Thi Binh', '1995-05-05', 'Nu', '0902222222'),
('BN03', 'Le Van Cuong', '1985-08-20', 'Nam', '0903333333'),
('BN04', 'Pham Thi Dung', '2000-12-10', 'Nu', '0904444444'),
('BN05', 'Hoang Van Em', '1998-02-28', 'Nam', '0905555555');

insert into Doctors (Doctor_id, Full_Name, Specialization, Years_Of_Experience) values
('BS01', 'Dr. House', 'Noi Khoa', 10),
('BS02', 'Dr. Strange', 'Ngoai Khoa', 15),
('BS03', 'Dr. Watson', 'Nhi Khoa', 5);

insert into MedicalRecords (Patient_id, Doctor_id, Exam_Date, Diagnosis, Fee) values
('BN01', 'BS01', '2023-05-01', 'Viem Hong', 500.00),
('BN01', 'BS02', '2023-05-05', 'Gay Xuong', 1500.00),
('BN02', 'BS01', '2023-06-10', 'Cam Cum', 300.00),
('BN02', 'BS03', '2023-06-12', 'Sot Xuat Huyet', 800.00),
('BN03', 'BS02', '2023-07-01', 'Dau Ruot Thua', 2000.00),
('BN04', 'BS01', '2023-07-05', 'Dau Dau', 400.00),
('BN05', 'BS01', '2023-07-10', 'Roi loan tieu hoa', 450.00);
--  PHẦN 3
update MedicalRecords 
set Diagnosis = 'Gay Xuong Tay' 
where Patient_id = 'BN01' and Doctor_id = 'BS02';

delete from MedicalRecords 
where Patient_id = 'BN05' and Doctor_id = 'BS01';

select Patient_id, Full_Name, DOB
from Patients
where Gender = 'Nam';

select Doctor_id, Full_Name, Specialization
from Doctors
where Specialization = 'Noi Khoa';

select Patient_id, Doctor_id, Fee
from MedicalRecords
where Fee > 1000;

select Patient_id, Full_Name, DOB, Gender
from Patients
where Full_Name like '%Thi%';

select Patient_id, Doctor_id, Exam_Date, Diagnosis, Fee
from MedicalRecords
order by Fee desc;

select Doctor_id, Full_Name, Specialization, Years_Of_Experience
from Doctors
order by Years_Of_Experience asc
limit 1;

select year(DOB) as NamSinh, COUNT(*) as SoLuong
from Patients
group by year(DOB)
order by NamSinh;
    