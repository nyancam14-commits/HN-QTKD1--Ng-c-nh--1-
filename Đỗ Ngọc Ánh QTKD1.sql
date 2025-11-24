create database studentscoremanagement3;
use studentscoremanagement3;
create table student(
 student_id varchar(10) primary key,
 full_name varchar(100) not null,
 date_of_birth date,
 gender enum('Nam','Nữ') default 'Nam',
 email varchar(100) unique);
 
create table subjects(
 subject_id varchar(10) primary key,
 subject_name varchar(100) unique,
 credit int not null);
 
create table result(
 student_id varchar(10),
 subject_id varchar(10),
 score decimal(4,2),
 primary key (student_id, subject_id),
 foreign key (student_id) references student(student_id),
 foreign key (subject_id)  references subjects(subject_id));
 
insert into student
values
('SV001', 'Nguyen Van A', '2000-01-15', 'Nam', 'a.nguyen@email.com'),
('SV002', 'Tran Thi B', '2001-05-20', 'Nu', 'b.tran@email.com'),
('SV003', 'Le Van C', '1999-11-02', 'Nam', 'c.le@email.com'),
('SV004', 'Pham Thi D', '2002-03-10', 'Nu', 'd.pham@email.com'),
('SV005', 'Hoang Van E', '2000-08-25', 'Nam', 'e.hoang@email.com');

insert into subjects
values
('MH01', 'Co So Du Lieu', 3),
('MH02', 'Lap Trinh Java', 4),
('MH03', 'Lap Trinh Web', 3);

insert into result
values
('SV001', 'MH01', 8.5),
('SV001', 'MH02', 7.0),
('SV002', 'MH01', 9.0),
('SV002', 'MH02', 6.5),
('SV003', 'MH01', 5.5),
('SV003', 'MH03', 8.0),
('SV004', 'MH02', 4.0);

-- Sửa tên môn học có mã 'MH01' thành 'Co So Du Lieu Nang Cao'.
update subjects
set subject_name = 'Co So Du Lieu Nang Cao'
where subject_id = 'MH01';

-- Cập nhật điểm thi của sinh viên có mã 'SV004' trong môn 'MH02' thành 5.5.
update result
set score = 5.5
where student_id = 'SV004' and subject_id = 'MH02';

-- Xóa kết quả thi của sinh viên có mã 'SV001' và mã môn 'MH02' khỏi bảng Result.
delete
from result 
where student_id = 'SV001' and subject_id = 'MH02';

-- Lấy ra toàn bộ thông tin (StudentId, FullName, DateOfBirth, Gender, Email) của các sinh viên có giới tính là 'Nu'.
select student_id, full_name, date_of_birth, gender, email
from student
where gender like 'nữ';

-- Lấy ra danh sách các môn học có số tín chỉ lớn hơn hoặc bằng 4, hiển thị các cột SubjectId, SubjectName, Credit.
select subject_id, subject_name, credit
from subjects
where credit >=4;

-- Lấy ra danh sách kết quả thi (StudentId, SubjectId, Score) của môn học có mã là 'MH01', sắp xếp theo điểm thi giảm dần.
select student_id, subject_id, score
from result
where subject_id = 'MH01'
order by score desc;

-- Lấy ra tất cả thông tin của các sinh viên có họ là "Nguyen".
select *
from student
where full_name like 'Nguyen';

-- Lấy ra danh sách kết quả thi gồm (StudentId, SubjectId, Score) của các sinh viên có điểm thi nằm trong khoảng từ 8.0 đến 10.0.
select student_id, subject_id, score
from result
where score between  8.0 and 10.0;

-- Lấy ra 3 sinh viên đầu tiên trong danh sách sinh viên, sắp xếp theo ngày sinh tăng dần.
select *
from student 
order by date_of_birth asc
limit 3;












