/*
use master;
go

create database course_registeration
ON
(NAME=course_data,
FILENAME='D:\SQL _SERVER\MSSQL17.MSSQLSERVER\MSSQL\DATA\coursedata.mdf',
SIZE=10 ,
MAXSIZE=50 ,
FILEGROWTH=5)
LOG ON
(NAME=course_log,
FILENAME='D:\SQL _SERVER\MSSQL17.MSSQLSERVER\MSSQL\DATA\courselog.ldf',
SIZE=10,
MAXSIZE=50,
FILEGROWTH=5)
*/


use course_registeration 
go

--create schema Courses_schema
--go
/*
create table Courses_schema.Courses
(
Course_ID int  ,
Course_Name varchar(20) not null ,
Instructor_ID int not null ,
credits int ,
department varchar(15),
constraint Courses_pk primary key (Course_ID),
constraint instructor_course_fk foreign key (Instructor_ID)
references Instructors_schema.Instructors (Instructor_ID)
)
go
*/

--create schema Students_schema
--go
/*
create table Students_schema.Students(
Student_ID int,
First_Name varchar(20) not null,
Last_Name varchar(20) not null,
Email varchar(50) ,
Phone_Number varchar(20) ,
Enrollment_Date date ,
constraint students_pk primary key (Student_ID)
);
go
*/
--create schema Enrollments_schema
--go
/*
create table Enrollments_schema.Enrollments(
Enrollement_ID int ,
Student_ID int not null,
Course_ID  int not null,
Enrollement_Date date ,
Status varchar(15)  ,
constraint enrollments_pk primary key (Enrollement_ID),
constraint students_enrollments_fk foreign key (Student_ID)
references Students_schema.Students (Student_ID)

);
go
*/

--create schema Instructors_schema
--go
/*
create table Instructors_schema.Instructors(
Instructor_ID int ,
Name varchar(20) not null ,
Department varchar(30) not null ,
Email varchar(50) ,
constraint instructors_pk primary key (Instructor_ID)

);
go
*/

--create schema Departments_schema
/*
create table Departments_schema.Departments(
Department_ID int  ,
Department_Name varchar(50) not null ,

constraint Departments_pk primary key (Department_ID)
);
*/
