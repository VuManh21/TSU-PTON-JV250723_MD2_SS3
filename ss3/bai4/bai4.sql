create database TMDT;
use TMDT;

create table danh_muc(
	maDM int primary key auto_increment,
    tenDM varchar(100) not null unique
);

create table san_pham(
	ma_san_pham int primary key auto_increment,
    ten_san_pham varchar(100) not null unique,
    gia_san_pham float check (gia_san_pham >0),
    maDM int,
    foreign key (maDM) references danh_muc(maDM)
);

INSERT INTO danh_muc (tenDM) values 
('Ao'),
('Quan'); 
SELECT * FROM danh_muc;
INSERT INTO san_pham (ten_san_pham,gia_san_pham,maDM) value ('Ao Khoac dong xuan',100,1);
INSERT INTO san_pham (ten_san_pham,gia_san_pham,maDM) value ('Ao Balo',50,1);
INSERT INTO san_pham (ten_san_pham,gia_san_pham,maDM) value ('Quan',150,2);
-- lay tat ca san pham
SELECT * FROM san_pham;

SELECT * FROM san_pham WHERE maDM = 1;