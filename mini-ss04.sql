-- tạo cơ sở dữ liệu
create database mini4;
use mini4;

-- bảng sinh viên
create table students (
    student_id int primary key auto_increment,
    student_name varchar(100) not null,
    date_of_birth date not null,
    email varchar(100) not null unique
);

-- bảng giảng viên
create table teacher (
    teacher_id int primary key auto_increment,
    teacher_name varchar(100) not null,
    email varchar(100) not null unique
);

-- bảng khóa học
create table course (
    course_id int primary key auto_increment,
    course_name varchar(100) not null,
    description text,
    sessions int not null,
    teacher_id int not null,
    foreign key (teacher_id) references teacher(teacher_id)
);

-- bảng đăng ký học
create table enrollment (
    enrollment_id int primary key auto_increment,
    student_id int not null,
    course_id int not null,
    enrollment_date date not null,
    foreign key (student_id) references students(student_id),
    foreign key (course_id) references course(course_id)
    
);

-- bảng kết quả học tập
create table score (
    score_id int primary key auto_increment,
    student_id int not null,
    course_id int not null,
    mid_score decimal(4,2) not null check (mid_score between 0 and 10),
    final_score decimal(4,2) not null check (final_score between 0 and 10),
    foreign key (student_id) references students(student_id),
    foreign key (course_id) references course(course_id)
);

-- thêm dữ liệu sinh viên
insert into students (student_name, date_of_birth, email) 
values	('nguyen van a', '2007-01-01', 'a@gmail.com'),
		('tran thi b', '2007-04-07', 'b@gmail.com'),
		('le van c', '2007-03-021', 'c@gmail.com'),
		('pham thi d', '2007-04-26', 'd@gmail.com'),
		('hoang van e', '2007-03-18', 'e@gmail.com');

-- thêm dữ liệu giảng viên
insert into teacher (teacher_name, email) 
values	('thay hai', 'hai@gmail.com'),
		('co trang', 'trang@gmail.com'),
		('thay hung', 'hung@gmail.com'),
		('co hoa', 'hoa@gmail.com'),
		('thay nam', 'nam@gmail.com');

-- thêm dữ liệu khóa học
insert into course (course_name, description, sessions, teacher_id) 
values	('sql co ban', 'hoc sql co ban', 20, 1),
		('java', 'lap trinh java', 25, 2),
		('python', 'lap trinh python', 30, 3),
		('web', 'html css js', 15, 4),
		('ai', 'tri tue nhan tao', 40, 5);

-- thêm dữ liệu đăng ký học
insert into enrollment (student_id, course_id, enrollment_date) 
values	(1, 1, '2026-01-01'),
		(1, 2, '2026-01-02'),
		(2, 1, '2026-01-03'),
		(3, 3, '2026-01-04'),
		(4, 4, '2026-01-05');

-- thêm dữ liệu kết quả học tập
insert into score (student_id, course_id, mid_score, final_score) 
values	(1, 1, 8, 9),
		(1, 2, 7, 8),
		(2, 1, 6, 7),
		(3, 3, 9, 9),
		(4, 4, 5, 6);

-- cập nhật email cho một sinh viên
update students
set email = 'newemail@gmail.com'
where student_id = 1;

-- cập nhật mô tả cho một khóa học
update course
set description = 'hoc sql tu co ban den nang cao'
where course_id = 1;

-- cập nhật điểm cuối kỳ cho một sinh viên
update score
set final_score = 10
where student_id = 1 and course_id = 1;

-- xóa một lượt đăng ký học không hợp lệ
delete from enrollment
where enrollment_id = 5;

-- xóa kết quả học tập tương ứng
delete from score
where student_id = 4 and course_id = 4;

-- lấy danh sách tất cả sinh viên
select * from students;

-- lấy danh sách giảng viên
select * from teacher;

-- lấy danh sách khóa học
select * from course;

-- lấy thông tin các lượt đăng ký khóa học
select * from enrollment;

-- lấy thông tin các lần đánh giá kết quả
select * from score;

drop database mini4;