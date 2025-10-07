create database Thu_Vien;
use Thu_Vien;

create table Sach(
MaSach int primary key,
TenSach varchar(100),
NamXuatBan year
);

create table TacGia(
MaTacGia int primary key,
TenTacGia varchar(255)
);

create table Sach_TacGia(
MaSach int,
MaTacGia int,
foreign key(MaSach) references Sach(MaSach),
foreign key(MaTacGia) references TacGia(MaTacGia)
);

insert into `Sach` values
 (1, 'nha ba nu' , '2024'),
  (2, 'mua do' , '2025'),
   (3, 'nguoi van chuyen ', '2023'),
  (4, 'hay la chinh minh ', '2023');
   
   select*from `sach`;
   
   DELETE FROM Sach;
   DELETE FROM Sach WHERE MaSach > 0;
   insert into `TacGia` values
 (1, 'Nguyen Van A'),
  (2, 'Pham  Thi B'),
   (3,'Nguyen Van D' ),
  (4, 'Vu Van C');
   select*from `TacGia`;
   
   DELETE FROM TacGia WHERE MaTacGia > 0;
   
   
  insert into `Sach_TacGia` values
 (1,1),
  (1,2),
   (2,3 ),
  (3, 4);
  select*from `sach`;
  select*from TacGia;
  select*from Sach_TacGia;
   