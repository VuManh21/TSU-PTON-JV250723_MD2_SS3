create database QuanLyBanHang ;
 use QuanLyBanHang ;
 
 create table QuanLyBanHang(
 MaSP int primary key ,
 TenSP VARCHAR(100) not null,
 Gia DECIMAL(10,2),
 SoLuongTon INT default 0
 );
 
  alter table QuanLyBanHang
  add Mota text;
  
  insert into `QuanLyBanHang` values
  (1,'quan dui',' 50','0',' short'),
  (2,'ao caro',' 100','0',' t-shirt'),
  (3,'quan dai ',' 50','10','long');
  
  
  select *from `QuanLyBanHang` where Gia > 50;