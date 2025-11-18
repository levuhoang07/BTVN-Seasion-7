/* --- BƯỚC 1: TẠO VÀ CHỌN DATABASE --- */
CREATE DATABASE IF NOT EXISTS thuc_hanh_sql;
USE thuc_hanh_sql;

/* --- BƯỚC 2: TẠO BẢNG VÀ DỮ LIỆU --- */

/* 1. BẢNG NHÂN VIÊN */
CREATE table nhanvien (
    id int PRIMARY key,
    ho_ten VARCHAR(50),
    phong_ban VARCHAR(50),
    luong int,
    nam_sinh int 
);

insert into nhanvien 
values 
(1, 'Nguyễn Văn An', 'Kỹ thuật', 25000000, 1990),
(2, 'Trần Thị Bình', 'Kinh doanh', 18000000, 1992),
(3, 'Lê Văn Cường', 'Kỹ thuật', 30000000, 1988),
(4, 'Phạm Thị Dung', 'Nhân sự', 16000000, 1995),
(5, 'Hoàng Văn Giang', 'Kỹ thuật', 22000000, 1991),
(6, 'Vũ Thị Hà', 'Kinh doanh', 19000000, 1996),
(7, 'Nguyễn Minh Hùng', 'Kỹ thuật', 35000000, 1989),
(8, 'Đặng Thu Lan', 'Marketing', 21000000, 1994),
(9, 'Bùi Văn Kiên', 'Nhân sự', 17000000, 1997),
(10, 'Ngô Bảo Ngọc', 'Kinh doanh', 20000000, 1993);

-- Lọc dữ liệu
select * from nhanvien where ho_ten like 'Nguyễn%';
select * from nhanvien where luong > 15000000 and luong < 20000000;
select * from nhanvien where phong_ban in ('Kinh doanh','Nhân sự');

-- Hàm tổng hợp
select count(*) as total_nhanvien from nhanvien;
select ho_ten, min(luong) as min_luong, max(luong) as max_luong from nhanvien group by ho_ten;
select ho_ten, avg(luong) as avg_luong from nhanvien group by ho_ten;

-- Nhóm và lọc nhóm
select phong_ban, count(ho_ten) as so_luong from nhanvien group by phong_ban;
select phong_ban, count(ho_ten) as so_luong from nhanvien group by phong_ban having count(ho_ten) > 3;
select HO_TEN, MAX(LUONG) FROM NHANVIEN GROUP BY ho_ten ORDER BY MAX(luong) DESC LIMIT 3;


/* 2. BẢNG SẢN PHẨM */
create table san_pham (
    id int PRIMARY key,
    ten_san_pham varchar(255),
    danh_muc VARCHAR(100),
    gia_ban int,
    so_luong_ton int 
);

insert into san_pham
values 
(1, 'Laptop Dell XPS 13', 'Laptop', 28000000, 15),
(2, 'iPhone 14 Pro Max', 'Điện thoại', 32000000, 30),
(3, 'Bàn phím cơ Logitech', 'Phụ kiện', 2500000, 50),
(4, 'Laptop MacBook Air M2', 'Laptop', 29500000, 20),
(5, 'Samsung Galaxy S23 Ultra', 'Điện thoại', 26000000, 25),
(6, 'Chuột không dây Fuhlen', 'Phụ kiện', 450000, 100),
(7, 'Tai nghe Sony WH-1000XM5', 'Phụ kiện', 8500000, 40),
(8, 'Laptop HP Envy 15', 'Laptop', 24000000, 18);

-- Câu hỏi thực hành
select * from san_pham where gia_ban between 20000000 and 30000000;
select * from san_pham where ten_san_pham like '%laptop%';
select danh_muc, count(ten_san_pham) as so_luong_phu_kien from san_pham group by danh_muc;
select ten_san_pham, max(gia_ban) as max_total from san_pham group by ten_san_pham order by max(gia_ban) desc LIMIT 3;


/* 3. QUẢN LÝ SÁCH */
create table sach (
    id int PRIMARY key,
    tieu_de VARCHAR(255),
    tac_gia VARCHAR(255),
    the_loai VARCHAR(100),
    nam_xuat_ban int,
    trang_thai VARCHAR(50)
);

insert into sach 
values 
(1, 'Dế Mèn phiêu lưu ký', 'Tô Hoài', 'Văn học', 1941, 'Có sẵn'),
(2, 'Cho tôi xin một vé đi tuổi thơ', 'Nguyễn Nhật Ánh', 'Văn học', 2008, 'Đã mượn'),
(3, 'Số đỏ', 'Vũ Trọng Phụng', 'Tiểu thuyết', 1936, 'Có sẵn'),
(4, 'Nhà giả kim', 'Paulo Coelho', 'Tiểu thuyết', 1988, 'Có sẵn'),
(5, 'Mắt biếc', 'Nguyễn Nhật Ánh', 'Văn học', 1990, 'Đã mượn'),
(6, 'Trên đường băng', 'Tony Buổi Sáng', 'Kỹ năng sống', 2015, 'Có sẵn'),
(7, 'Đắc nhân tâm', 'Dale Carnegie', 'Kỹ năng sống', 1936, 'Có sẵn');

-- Câu hỏi thực hành
select * from sach where tac_gia = 'Nguyễn Nhật Ánh';
select * from sach where the_loai in ('Văn học','Tiểu Thuyết');
select * from sach where trang_thai = 'Đã mượn';
select tieu_de, tac_gia, min(nam_xuat_ban) from sach group by tieu_de, tac_gia order by min(nam_xuat_ban) asc LIMIT 2;


/* 4. QUẢN LÝ PHIM */
create table phim(
    id int PRIMARY key,
    tieu_de VARCHAR(255),
    dao_dien VARCHAR(255),
    nam_phat_hanh int,
    the_loai varchar(100),
    diem_danh_gia DECIMAL(3,1)
);

insert into phim 
values 
(1, 'Inception', 'Christopher Nolan', 2010, 'Khoa học viễn tưởng', 8.8),
(2, 'The Dark Knight', 'Christopher Nolan', 2008, 'Hành động', 9.0),
(3, 'Parasite', 'Bong Joon Ho', 2019, 'Tâm lý', 8.5),
(4, 'Mắt Biếc', 'Victor Vũ', 2019, 'Lãng mạn', 7.8),
(5, 'Interstellar', 'Christopher Nolan', 2014, 'Khoa học viễn tưởng', 8.6),
(6, 'Avengers: Endgame', 'Anthony Russo', 2019, 'Hành động', 8.4),
(7, 'Joker', 'Todd Phillips', 2019, 'Tâm lý', 8.4);

-- Câu hỏi thực hành
select * from phim where dao_dien = 'christopher nolan';
select * from phim where nam_phat_hanh between 2010 and 2019;
select tieu_de, AVG(diem_danh_gia) as avg_danhgia from phim group by tieu_de;
select tieu_de, MIN(diem_danh_gia) MIN_danhgia from phim group by tieu_de order by MIN(diem_danh_gia) DESC LIMIT 3;


/* 5. QUẢN LÝ THỰC ĐƠN */
create table mon_an (
    id int PRIMARY key,
    ten_mon VARCHAR(255),
    danh_muc VARCHAR(100),
    gia_tien int,
    tranh_thai_phuc_vu VARCHAR(50)
);

INSERT into mon_an
values 
(1, 'Phở Bò Tái', 'Món chính', 50000, 'Đang phục vụ'),
(2, 'Cơm Gà Xối Mỡ', 'Món chính', 45000, 'Đang phục vụ'),
(3, 'Gỏi Cuốn Tôm Thịt', 'Khai vị', 30000, 'Đang phục vụ'),
(4, 'Bún Bò Huế', 'Món chính', 55000, 'Tạm ngưng'),
(5, 'Nước Cam Ép', 'Đồ uống', 25000, 'Đang phục vụ'),
(6, 'Chè Hạt Sen', 'Tráng miệng', 20000, 'Đang phục vụ'),
(7, 'Cà Phê Sữa Đá', 'Đồ uống', 22000, 'Đang phục vụ'),
(8, 'Bò Lúc Lắc', 'Món chính', 70000, 'Đang phục vụ');

-- Câu hỏi thực hành
select * from mon_an where danh_muc in ('Món chính','khai vị');
select ten_mon, MIN(gia_tien) as min_gia from mon_an where tranh_thai_phuc_vu = 'Đang phục vụ' group by ten_mon order by min(gia_tien) asc;
select ten_mon, gia_tien from mon_an order by gia_tien ASC LIMIT 3;


/* 6. ĐƠN HÀNG */
create table don_hang (
    id_don_hang int PRIMARY key,
    id_khach_hang int,
    danh_muc VARCHAR(100),
    tong_tien int,
    ngay_dat DATE,
    trang_thai VARCHAR(50)
);

insert into don_hang 
values 
(1, 101, 'Dien tu', 15000000, '2023-01-15', 'Hoan thanh'),
(2, 102, 'Thoi trang', 2500000, '2023-01-20', 'Hoan thanh'),
(3, 101, 'Dien tu', 8000000, '2023-02-10', 'Hoan thanh'),
(4, 103, 'Gia dung', 5000000, '2023-02-12', 'Da huy'),
(5, 102, 'Thoi trang', 3000000, '2023-03-05', 'Hoan thanh'),
(6, 101, 'Gia dung', 4500000, '2023-03-08', 'Hoan thanh'),
(7, 104, 'Dien tu', 22000000, '2023-04-18', 'Hoan thanh'),
(8, 103, 'Thoi trang', 1800000, '2023-04-22', 'Hoan thanh'),
(9, 102, 'Dien tu', 12000000, '2022-12-10', 'Hoan thanh');

-- Câu hỏi thực hành
select id_khach_hang, sum(tong_tien) as tong_chi_tieu from don_hang group by id_khach_hang order by sum(tong_tien) desc;
select danh_muc, count(id_don_hang) as so_luong_don from don_hang group by danh_muc;
select id_khach_hang, count(danh_muc) as count_danhmuc from don_hang group by id_khach_hang having count(danh_muc) > 1;
select danh_muc, trang_thai, sum(tong_tien) as tong_doanh_thu from don_hang where trang_thai = 'Hoan Thanh' group by danh_muc,trang_thai having sum(tong_tien) > 10000000;


/* 7. NHẬT KÝ NGƯỜI DÙNG */
create table nhat_ky_nguoi_dung(
    id_nhat_ky int PRIMARY key,
    id_nguoi_dung int,
    id_bai_viet int,
    chuyen_muc varchar(100),
    thoi_gian_doc_giay int,
    ngay_ghi_nhat_ky date 
);

insert into nhat_ky_nguoi_dung
values 
(1, 1, 101, 'Lap trinh', 300, '2023-10-01'),
(2, 2, 102, 'Thiet ke', 180, '2023-10-01'),
(3, 1, 103, 'Lap trinh', 450, '2023-10-02'),
(4, 3, 104, 'Bao mat', 600, '2023-10-03'),
(5, 2, 101, 'Lap trinh', 240, '2023-10-03'),
(6, 1, 104, 'Bao mat', 500, '2023-10-04'),
(7, 4, 102, 'Thiet ke', 120, '2023-10-04'),
(8, 3, 101, 'Lap trinh', 320, '2023-10-05'),
(9, 2, 105, 'Thiet ke', 200, '2023-10-05');

-- Câu hỏi thực hành
select id_nguoi_dung, sum(thoi_gian_doc_giay) as tong_thoi_gian_doc from nhat_ky_nguoi_dung group by id_nguoi_dung;
select chuyen_muc, count(id_bai_viet) as so_luot_doc from nhat_ky_nguoi_dung group by chuyen_muc;
SELECT id_bai_viet FROM nhat_ky_nguoi_dung GROUP BY id_bai_viet HAVING COUNT(DISTINCT id_nguoi_dung) > 1;
select id_nguoi_dung, avg(thoi_gian_doc_giay) as thoi_gian_trung_binh from nhat_ky_nguoi_dung group by id_nguoi_dung having avg(thoi_gian_doc_giay) > 350;


/* 8. GIAO DỊCH */
create table giao_dich (
    id_giao_dich int PRIMARY key,
    id_khach_hang int,
    id_san_pham int,
    ten_san_pham varchar(255),
    danh_muc varchar(100),
    so_luong int,
    don_gia int,
    ngay_giao_dich date,
    khu_vuc varchar(100)
);

insert into giao_dich
values 
(1, 101, 1, 'Laptop A', 'Dien tu', 1, 20000000, '2023-01-15', 'Ha Noi'),
(2, 102, 2, 'Dien thoai B', 'Dien tu', 2, 15000000, '2023-02-20', 'TP.HCM'),
(3, 101, 3, 'Ao so mi C', 'Thoi trang', 5, 500000, '2023-03-10', 'Ha Noi'),
(4, 103, 1, 'Laptop A', 'Dien tu', 1, 20000000, '2023-03-12', 'Da Nang'),
(5, 102, 4, 'Quan jean D', 'Thoi trang', 3, 700000, '2023-04-05', 'TP.HCM'),
(6, 101, 2, 'Dien thoai B', 'Dien tu', 1, 15000000, '2023-05-08', 'Ha Noi'),
(7, 104, 5, 'Noi com dien E', 'Gia dung', 2, 2000000, '2023-05-18', 'TP.HCM'),
(8, 103, 3, 'Ao so mi C', 'Thoi trang', 10, 500000, '2023-06-22', 'Da Nang'),
(9, 102, 1, 'Laptop A', 'Dien tu', 1, 21000000, '2023-07-10', 'TP.HCM'),
(10, 105, 6, 'May xay sinh to F', 'Gia dung', 1, 1500000, '2022-12-01', 'Ha Noi'),
(11, 101, 4, 'Quan jean D', 'Thoi trang', 2, 700000, '2023-08-15', 'Ha Noi');

-- Câu hỏi thực hành
select id_khach_hang, sum(don_gia) as tong_chi_tieu_2023 from giao_dich where year(ngay_giao_dich)=2023 group by id_khach_hang having sum(don_gia) > 30000000;
select khu_vuc, count(ten_san_pham) as tong_soluong, sum(don_gia) as tong_doanhthu from giao_dich where ten_san_pham ='laptop A' group by khu_vuc having count(ten_san_pham) >= 1;
SELECT danh_muc, AVG(so_luong * don_gia) AS gia_tri_trung_binh FROM giao_dich WHERE khu_vuc = 'TP.HCM' GROUP BY danh_muc HAVING AVG(so_luong * don_gia) > 5000000;
select id_khach_hang, COUNT(DISTINCT(danh_muc)) AS COUNT_DANHMUC from giao_dich where YEAR(ngay_giao_dich)=2023 group by id_khach_hang having COUNT(DISTINCT(danh_muc)) >= 2;


/* 9. GHI DANH */
create table ghi_danh (
    id_ghi_danh int primary key,
    id_hoc_vien int,
    id_khoa_hoc int,
    ten_khoa_hoc varchar(255),
    ten_giang_vien varchar(255),
    gia_tien int,
    ngay_ghi_danh date,
    tranh_thai_hoan_thanh varchar(50)
);

insert into ghi_danh 
values 
(1, 101, 1, 'SQL cho nguoi moi bat dau', 'Nguyen Van A', 500000, '2023-01-20', 'Da hoan thanh'),
(2, 102, 1, 'SQL cho nguoi moi bat dau', 'Nguyen Van A', 500000, '2023-02-15', 'Chua hoan thanh'),
(3, 103, 2, 'Python co ban', 'Tran Thi B', 700000, '2023-02-25', 'Da hoan thanh'),
(4, 101, 2, 'Python co ban', 'Tran Thi B', 700000, '2023-03-05', 'Da hoan thanh'),
(5, 104, 3, 'Thiet ke Web chuyen nghiep', 'Le Van C', 1200000, '2023-03-10', 'Chua hoan thanh'),
(6, 102, 3, 'Thiet ke Web chuyen nghiep', 'Le Van C', 1200000, '2023-04-12', 'Chua hoan thanh'),
(7, 105, 1, 'SQL cho nguoi moi bat dau', 'Nguyen Van A', 600000, '2023-05-15', 'Da hoan thanh'),
(8, 103, 3, 'Thiet ke Web chuyen nghiep', 'Le Van C', 1200000, '2023-05-20', 'Da hoan thanh'),
(9, 101, 4, 'Machine Learning ung dung', 'Nguyen Van A', 1500000, '2023-06-01', 'Chua hoan thanh'),
(10, 106, 2, 'Python co ban', 'Tran Thi B', 700000, '2022-11-30', 'Da hoan thanh'),
(11, 102, 2, 'Python co ban', 'Tran Thi B', 700000, '2023-07-01', 'Chua hoan thanh');

-- Câu hỏi thực hành
select 
    ten_giang_vien,
    sum(gia_tien) as tong_doanh_thu_q1
from ghi_danh 
where year(ngay_ghi_danh)=2023 and month(ngay_ghi_danh) in (1,2,3)
group by ten_giang_vien 
having sum(gia_tien) > 1000000;

select
    ten_khoa_hoc, 
    count(*) as so_luong_ghi_danh,
    sum(case when tranh_thai_hoan_thanh='Da hoan thanh' then 1 else 0 end) / count(*) * 100 as ty_le_hoan_thanh
from ghi_danh 
group by ten_khoa_hoc
having count(*) >= 2 and (sum(case when tranh_thai_hoan_thanh='Da hoan thanh' then 1 else 0 end) / count(*) * 100) < 50;

select 
    id_hoc_vien,
    count(distinct(id_khoa_hoc)) as so_khoa_hoc_da_dang_ky,
    sum(gia_tien) as tong_chi_tieu 
from ghi_danh
group by id_hoc_vien
having sum(gia_tien) > 1000000;

select
    month(ngay_ghi_danh) as thang_ghi_danh,
    sum(gia_tien) as tong
from ghi_danh
where year(ngay_ghi_danh) = 2023 
group by month(ngay_ghi_danh)
having SUM(gia_tien) > 1000000;