create database thuchanh;
use thuchanh;

create table students(
	studentId int primary key auto_increment,
    fullName varchar(50) not null,
    email varchar(50) not null unique,
    phone varchar(20) not null unique
);

create table courses(
	courseId int primary key auto_increment,
    courseName varchar(50) not null,
    credits int,
    
    check(credits > 0)
);

create table enrollment(
	studentId int not null,
    courseId int not null,
    grade decimal(4, 2) not null default("0"),
    
    primary key (studentId, courseId),
	foreign key (studentId) references students(studentId),
    foreign key (courseId) references courses(courseId),
    check(grade >= 0)
);

insert into students(fullName, email, phone)
values 
	("Nguyễn Thị Phương", "phuong1@gmail.com", "0329950482"),
    ("Nguyễn Tiến Minh", "minh@gmail.com", "0987786767"),
    ("Nguyễn Việt Nam", "nam@gmail.com", "0908876767"),
    ("Nguyễn Văn A", "a@gmail.com", "07864537816"),
    ("Nguyễn văn B", "B@gmail.com", "09264738933");

insert into courses(courseName, credits)
values 
	("Lập trình C", 1),
    ("Lập trình Java", "2"),
    ("Lập trình Python", 4),
    ("Lập trình mạng", 3),
    ("Lập trình Web", 3);
    
select * from students;

insert into enrollment(studentId, courseId, grade)
values 
	("1", "1", "5"),
	(1, 2, 8),
    (2, 3, 5),
    (3, 5, 10),
    (4, 4, 9);
    
update enrollment
set grade = 9
where studentId = 2 and courseId = 3;

delete from courses
where courseId = 1;
-- Do bảng Enrollment đang có khóa ngoại tham chiếu đến Courses nên không thể xóa 

select * from enrollment;
