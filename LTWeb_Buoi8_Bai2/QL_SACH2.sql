CREATE DATABASE QL_SACH2;
GO

USE QL_SACH2;
GO

-- 1. Bảng CHUDE
CREATE TABLE CHUDE (
    MaCD CHAR(10) PRIMARY KEY,
    TenChuDe NVARCHAR(100)
);

-- 2. Bảng NHAXUATBAN
CREATE TABLE NHAXUATBAN (
    MaNXB CHAR(10) PRIMARY KEY,
    TenNXB NVARCHAR(100),
    DiaChi NVARCHAR(200),
    DienThoai CHAR(15)
);

-- 3. Bảng TACGIA
CREATE TABLE TACGIA (
    MaTG CHAR(10) PRIMARY KEY,
    TenTG NVARCHAR(100),
    DiaChi NVARCHAR(200),
    TieuSu NVARCHAR(500),
    DienThoai CHAR(15)
);

-- 4. Bảng SACH
CREATE TABLE SACH (
    MaSach CHAR(10) PRIMARY KEY,
    TenSach NVARCHAR(200),
    GiaBan DECIMAL(12,2),
    MoTa NVARCHAR(500),
    AnhBia NVARCHAR(200),
    NgayCapNhat DATE,
    SoLuongTon INT,
    MaCD CHAR(10),
    MaNXB CHAR(10),
    FOREIGN KEY (MaCD) REFERENCES CHUDE(MaCD),
    FOREIGN KEY (MaNXB) REFERENCES NHAXUATBAN(MaNXB)
);

-- 5. Bảng VIETSACH (liên kết nhiều - nhiều giữa Sách và Tác giả)
CREATE TABLE VIETSACH (
    MaTG CHAR(10),
    MaSach CHAR(10),
    VaiTro NVARCHAR(50),
    ViTri NVARCHAR(50),
    PRIMARY KEY (MaTG, MaSach),
    FOREIGN KEY (MaTG) REFERENCES TACGIA(MaTG),
    FOREIGN KEY (MaSach) REFERENCES SACH(MaSach)
);

-- 6. Bảng KHACHHANG
CREATE TABLE KHACHHANG (
    MaKH CHAR(10) PRIMARY KEY,
    HoTen NVARCHAR(100),
    TaiKhoan NVARCHAR(50),
    MatKhau NVARCHAR(50),
    Email NVARCHAR(100),
    DiaChi NVARCHAR(200),
    DienThoai CHAR(15),
    NgaySinh DATE
);

-- 7. Bảng DONDATHANG
CREATE TABLE DONDATHANG (
    MaDonHang CHAR(10) PRIMARY KEY,
    DaThanhToan BIT,
    TinhTrangGiaoHang NVARCHAR(100),
    NgayDat DATE,
    NgayGiao DATE,
    MaKH CHAR(10),
    FOREIGN KEY (MaKH) REFERENCES KHACHHANG(MaKH)
);

-- 8. Bảng CHITIETDONDATHANG
CREATE TABLE CHITIETDONDATHANG (
    MaDonHang CHAR(10),
    MaSach CHAR(10),
    SoLuong INT,
    DonGia DECIMAL(12,2),
    PRIMARY KEY (MaDonHang, MaSach),
    FOREIGN KEY (MaDonHang) REFERENCES DONDATHANG(MaDonHang),
    FOREIGN KEY (MaSach) REFERENCES SACH(MaSach)
);
INSERT INTO CHUDE VALUES ('CD01', N'Lập Trình'), ('CD02', N'Thiếu Nhi');
INSERT INTO NHAXUATBAN VALUES ('NXB01', N'NXB Trẻ', N'Hà Nội', '0243856789');
INSERT INTO TACGIA VALUES ('TG01', N'Nguyễn Nhật Ánh', N'Đà Nẵng', N'Tác giả nổi tiếng', '0905123456');
INSERT INTO SACH VALUES ('S01', N'Tôi Thấy Hoa Vàng Trên Cỏ Xanh', 85000, N'Sách văn học Việt Nam', N'hoavang.jpg', '2025-10-18', 100, 'CD02', 'NXB01');
INSERT INTO VIETSACH VALUES ('TG01', 'S01', N'Tác giả chính', N'1');
INSERT INTO KHACHHANG VALUES ('KH01', N'Lê Thị B', N'b_le', '12345', N'b@gmail.com', N'Đà Nẵng', '0909988776', '2003-06-12');
INSERT INTO DONDATHANG VALUES ('DH01', 0, N'Đang xử lý', '2025-10-18', NULL, 'KH01');
INSERT INTO CHITIETDONDATHANG VALUES ('DH01', 'S01', 2, 85000);

-- Thêm thêm chủ đề và nhà xuất bản để đa dạng dữ liệu
INSERT INTO CHUDE VALUES ('CD03', N'Kinh Tế'), ('CD04', N'Truyện Tranh'), ('CD05', N'Tâm Lý - Kỹ Năng');
INSERT INTO NHAXUATBAN VALUES 
('NXB02', N'NXB Giáo Dục', N'Hồ Chí Minh', '0283765432'),
('NXB03', N'NXB Kim Đồng', N'Hà Nội', '0243945123'),
('NXB04', N'NXB Lao Động', N'Đà Nẵng', '0236789123');

INSERT INTO CHUDE VALUES 
('CD03', N'Kinh Tế'),
('CD04', N'Truyện Tranh'),
('CD05', N'Tâm Lý - Kỹ Năng');
INSERT INTO NHAXUATBAN VALUES 
('NXB02', N'NXB Giáo Dục', N'Hồ Chí Minh', '0283765432'),
('NXB03', N'NXB Kim Đồng', N'Hà Nội', '0243945123'),
('NXB04', N'NXB Lao Động', N'Đà Nẵng', '0236789123');

-- Thêm các quyển sách
INSERT INTO SACH VALUES 
('S02', N'Conan - Tập 1', 25000, N'Truyện trinh thám nổi tiếng', N'conan1.jpg', '2025-10-18', 200, 'CD04', 'NXB03'),
('S03', N'Dragon Ball - Tập 5', 30000, N'Truyện tranh hành động Nhật Bản', N'dragonball5.jpg', '2025-10-18', 150, 'CD04', 'NXB03'),
('S04', N'Lập Trình C# Cơ Bản', 120000, N'Sách học lập trình cơ bản cho sinh viên', N'laptrinhcsharp.jpg', '2025-10-18', 80, 'CD01', 'NXB02'),
('S05', N'Giải Thuật Và Lập Trình', 135000, N'Tài liệu chuyên sâu thuật toán và lập trình', N'gthuatlaptrinh.jpg', '2025-10-18', 50, 'CD01', 'NXB02'),
('S06', N'Tư Duy Tích Cực', 95000, N'Sách phát triển bản thân bán chạy nhất', N'tuduytichcuc.jpg', '2025-10-18', 120, 'CD05', 'NXB04'),
('S07', N'Đắc Nhân Tâm', 89000, N'Sách kinh điển về nghệ thuật giao tiếp', N'dacnhantam.jpg', '2025-10-18', 90, 'CD05', 'NXB04'),
('S08', N'Kinh Tế Học Dành Cho Mọi Người', 110000, N'Sách nhập môn kinh tế học dễ hiểu', N'kinhtehoc.jpg', '2025-10-18', 60, 'CD03', 'NXB02'),
('S09', N'One Piece - Tập 10', 27000, N'Hành trình của Luffy và đồng đội', N'onepiece10.jpg', '2025-10-18', 220, 'CD04', 'NXB03'),
('S10', N'Truyện Cổ Tích Việt Nam', 40000, N'Tuyển tập các truyện cổ tích dân gian', N'cotichvn.jpg', '2025-10-18', 300, 'CD02', 'NXB01');

SELECT * FROM SACH