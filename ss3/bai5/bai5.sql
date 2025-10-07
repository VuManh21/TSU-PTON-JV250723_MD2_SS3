create database Thuong_mai_dien_tu;

use Thuong_mai_dien_tu;

create table KhachHang(
MaKH int primary key,
TenKH varchar(255) ,
Email varchar(255)
);
alter table KhachHang
modify column TenKH varchar(255) not null ;

create table DonHang(
MaDH int primary key,
NgayDat date , 
MaKH int,
foreign key (MaKH) references KhachHang(MaKH)
);

create table SanPham(
MaSp int primary key,
 TenSp varchar(255),
 Gia decimal(10,2)
);
alter table SanPham
modify column tenSp varchar(255) not null; 

create table ChiTietDonHang(
MaDH int,
MaSp int,
foreign key (MaDH) references DonHang(MaDH),
foreign key (MaSp) references SanPham(MaSp)
);

alter table ChiTietDonHang
add SoLuong int;

select*from `KhachHang`;
insert into `KhachHang`(MaKH,TenKH,Email) values(1,'Nguyen Van A','nguyenvanA@gmail.com');
insert into `KhachHang`(MaKH,TenKH,Email) values(2,'Vu Van B','vuvanB@gmail.com');
insert into `KhachHang`(MaKH,TenKH,Email) values(3,'Pham Van C','phamvanC@gmail.com');

select*from `DonHang`;
insert into `DonHang`(MaDH,NgayDat,MaKH) values (1,'2025-11-1',1);
insert into `DonHang`(MaDH,NgayDat,MaKH) values (2,'2025-11-2',2);
insert into `DonHang`(MaDH,NgayDat,MaKH) values (3,'2025-11-2',3);

select*from `SanPham`;
insert into `SanPham`(MaSp,TenSp,Gia) values (1,'quan dui','50');
insert into `SanPham`(MaSp,TenSp,Gia) values (2,'ao dai','150');
insert into `SanPham`(MaSp,TenSp,Gia) values (3,'ao ngan tay','100');

select*from `KhachHang`;
select*from `DonHang`;
select*from `SanPham`;
select*from `ChiTietDonHang`;
insert into `ChiTietDonHang`(MaDH, MaSp,SoLuong)
values
(1, 1, 2),
(1, 3, 4),
(2, 2, 5);
