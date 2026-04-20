create database ELEARNING;
use ELEARNING;

create table student(
	student_id int auto_increment primary key,
    fullName varchar(100) not null,
    dob date not null,
    email varchar(50) unique 
);

create table teacher(
	teacher_id int auto_increment primary key,
	teacher_name varchar(100) not null,
    email varchar(50) unique
);

create table course (
	course_id int auto_increment primary key,
    course_name varchar(100) not null,
    description varchar(150),
    session int check (session >=0) default 0,
    teacher_id int,
    foreign key (teacher_id) references teacher (teacher_id)
);

create table ENROLLMENT(
	course_id int,
    student_id int,
    regis_date date default (current_date()),
    foreign key (student_id) references student(student_id),
    foreign key (course_id) references course(course_id),
    primary key(course_id, student_id)
);

create table score(
	course_id int,
    student_id int,
    foreign key (student_id) references student(student_id),
    foreign key (course_id) references course(course_id),
    mid_score decimal(4,2) check (mid_score between 0 and 10),
    final_score decimal(4,2) check (final_score between 0 and 10),
    primary key (course_id, student_id)
);

insert into student( fullname, dob, email)
values
	('Minh DUC', '2025-03-17', 'duck@gmail.com'),
    ('Khanh', '2009-03-26', 'khnh@gmail.com'),
    ('Hung', '2004-07-08', 'hng@gmail.com');
    
insert into teacher(teacher_name, email)
values 
	("Duong", 'duong@gmail.com'),
    ('an', 'an@gmail.com');
    
insert into course(course_name, description, session, teacher_id)
values 
	('Danh Dan', 'Hoc xong la danh hay', '12', 1),
	('saxophone', '', '20',2);
    
update student
set fullname = 'Minh' where student_id = 3;

delete from teacher
where teacher_id = 2