create database Quan_Ly_Cua_Hang;
use Quan_Ly_Cua_Hang;

create table Khach_Hang(
MaKH int primary key,
TenKH varchar(50),
NgaySinh date,
DiaChi varchar(100)
);

insert into Khach_Hang(MaKH,TenKH,NgaySinh,DiaChi) values
(1,'Nguyen Van A', '1999-11-23', 'HA NOI'),
(2,'Vu Van B', '1999-12-23', 'HO CHI MINH'),
(3,'Pham Van c', '1999-10-23', 'NHA TRANG');

select * FROM khach_hang;
