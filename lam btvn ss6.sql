create database QuanLyThuVien;
USE QuanLyThuVien;
CREATE TABLE TacGia (
    MaTacGia INT PRIMARY KEY AUTO_INCREMENT,
    TenTacGia VARCHAR(100) NOT NULL,
    QuocTich VARCHAR(50)
);
CREATE TABLE DocGia (
    MaDocGia INT PRIMARY KEY AUTO_INCREMENT,
    TenDocGia VARCHAR(100) NOT NULL,
    DiaChi VARCHAR(255),
    SoDienThoai VARCHAR(15) UNIQUE
);


Bài 2
CREATE DATABASE QuanLyThuVien;
USE QuanLyThuVien;
 Create TABLE TacGia (
    MaTacGia INT AUTO_INCREMENT PRIMARY KEY,
    TenTacGia VARCHAR(100) NOT NULL,
    QuocTich VARCHAR(50)
);
CREATE TABLE DocGia (
    MaDocGia INT AUTO_INCREMENT PRIMARY KEY,
    TenDocGia VARCHAR(100) NOT NULL,
    DiaChi VARCHAR(255),
    SDT VARCHAR(20)
);
INSERT INTO TacGia (TenTacGia, QuocTich)
VALUES
('Nguyễn Nhật Ánh', 'Việt Nam'),
('J.K. Rowling', 'Anh'),
('Haruki Murakami', 'Nhật Bản'),
('Dale Carnegie', 'Mỹ');
INSERT INTO DocGia (TenDocGia, DiaChi, SDT)
VALUES
('Nguyễn Văn A', '123 Đường ABC, Hà Nội', '0901234567'),
('Trần Thị B', '456 Đường XYZ, TP.HCM', '0912345678'),
('Lê Văn C', '789 Đường LMN, Đà Nẵng', '0923456789'),
('Phạm Thị D', '101 Đường QRS, Hà Nội', '0934567890'),
('Hoàng Văn E', '202 Đường UVW, Cần Thơ', '0945678901');


bài 3
 -- 1. Lấy danh sách tất cả các tác giả có quốc tịch "Việt Nam"
SELECT *
FROM TacGia
WHERE QuocTich like 'Việt Nam';

-- 2. Lấy danh sách các độc giả có địa chỉ ở "Hà Nội"
SELECT *
FROM DocGia
WHERE DiaChi LIKE '%Hà Nội%';

-- 3. Hiển thị TenDocGia và SDT của tất cả độc giả
SELECT TenDocGia, SDT
FROM DocGia;


bài 4
-- 1. Cập nhật địa chỉ cho độc giả Trần Thị B (MaDocGia = 2)
UPDATE DocGia
SET DiaChi = '200 Đường XYZ, TP. Thủ Đức'
WHERE MaDocGia = 2;

-- 2. Xóa tác giả Haruki Murakami (MaTacGia = 3)
DELETE FROM TacGia
WHERE MaTacGia = 3;

bài 5
--  Tạo bảng Sach với khóa ngoại
CREATE TABLE Sach (
    MaSach INT AUTO_INCREMENT PRIMARY KEY,
    TenSach VARCHAR(200) NOT NULL,
    NamXuatBan INT,
    MaTacGia INT,
    FOREIGN KEY (MaTacGia) REFERENCES TacGia(MaTacGia)
);

--  Chèn dữ liệu vào bảng TacGia
INSERT INTO TacGia (TenTacGia, QuocTich)
VALUES
('Nguyễn Nhật Ánh', 'Việt Nam'),
('J.K. Rowling', 'Anh'),
('Haruki Murakami', 'Nhật Bản'),
('Dale Carnegie', 'Mỹ');

--  Chèn dữ liệu vào bảng DocGia
INSERT INTO DocGia (TenDocGia, DiaChi, SDT)
VALUES
('Nguyễn Văn A', '123 Đường ABC, Hà Nội', '0901234567'),
('Trần Thị B', '456 Đường XYZ, TP.HCM', '0912345678'),
('Lê Văn C', '789 Đường LMN, Đà Nẵng', '0923456789'),
('Phạm Thị D', '101 Đường QRS, Hà Nội', '0934567890'),
('Hoàng Văn E', '202 Đường UVW, Cần Thơ', '0945678901');

-- Chèn dữ liệu vào bảng Sach
INSERT INTO Sach (TenSach, NamXuatBan, MaTacGia)
VALUES
('Cho tôi xin một vé đi tuổi thơ', 2008, 1),
('Mắt biếc', 1990, 1),
('Harry Potter và Hòn đá Phù thủy', 1997, 2),
('Harry Potter và Phòng chứa Bí mật', 1998, 2),
('Đắc nhân tâm', 1936, 4);

--  Truy vấn SELECT
-- a) Tác giả Việt Nam
SELECT * FROM TacGia WHERE QuocTich = 'Việt Nam';

-- b) Độc giả ở Hà Nội
SELECT * FROM DocGia WHERE DiaChi LIKE '%Hà Nội%';

-- c) Hiển thị tên và số điện thoại của tất cả độc giả
SELECT TenDocGia, SDT FROM DocGia;

--  Cập nhật địa chỉ cho độc giả Trần Thị B (MaDocGia = 2)
UPDATE DocGia
SET DiaChi = '200 Đường XYZ, TP. Thủ Đức'
WHERE MaDocGia = 2;

-- Xóa tác giả Haruki Murakami (MaTacGia = 3)
DELETE FROM TacGia
WHERE MaTacGia = 3;


bài 6
-- 1. Sách xuất bản từ năm 1990 đến 2000
SELECT *
FROM Sach
WHERE NamXuatBan BETWEEN 1990 AND 2000;

-- 2. Sách có tên chính xác là 'Harry Potter và Hòn đá Phù thủy' HOẶC 'Harry Potter và Phòng chứa Bí mật'
SELECT *
FROM Sach
WHERE TenSach IN ('Harry Potter và Hòn đá Phù thủy', 'Harry Potter và Phòng chứa Bí mật');

-- 3. Sách của tác giả MaTacGia = 1 và xuất bản sau năm 2000
SELECT *
FROM Sach
WHERE MaTacGia = 1 AND NamXuatBan > 2000;


bài 7
CREATE TABLE PhieuMuon (
    MaPhieuMuon INT AUTO_INCREMENT PRIMARY KEY,
    NgayMuon DATE NOT NULL,
    NgayTra DATE,
    MaDocGia INT,
    MaSach INT,
    FOREIGN KEY (MaDocGia) REFERENCES DocGia(MaDocGia),
    FOREIGN KEY (MaSach) REFERENCES Sach(MaSach)
);
INSERT INTO TacGia (TenTacGia, QuocTich)
VALUES
('Nguyễn Nhật Ánh', 'Việt Nam'),
('J.K. Rowling', 'Anh'),
('Haruki Murakami', 'Nhật Bản'),
('Dale Carnegie', 'Mỹ');

INSERT INTO DocGia (TenDocGia, DiaChi, SDT)
VALUES
('Nguyễn Văn A', '123 Đường ABC, Hà Nội', '0901234567'),
('Trần Thị B', '456 Đường XYZ, TP.HCM', '0912345678'),
('Lê Văn C', '789 Đường LMN, Đà Nẵng', '0923456789'),
('Phạm Thị D', '101 Đường QRS, Hà Nội', '0934567890'),
('Hoàng Văn E', '202 Đường UVW, Cần Thơ', '0945678901');

INSERT INTO Sach (TenSach, NamXuatBan, MaTacGia)
VALUES
('Cho tôi xin một vé đi tuổi thơ', 2008, 1),
('Mắt biếc', 1990, 1),
('Harry Potter và Hòn đá Phù thủy', 1997, 2),
('Harry Potter và Phòng chứa Bí mật', 1998, 2),
('Đắc nhân tâm', 1936, 4);


-- a) Tác giả Việt Nam
SELECT * FROM TacGia WHERE QuocTich = 'Việt Nam';

-- b) Độc giả ở Hà Nội
SELECT * FROM DocGia WHERE DiaChi LIKE '%Hà Nội%';

-- c) Hiển thị tên và số điện thoại của tất cả độc giả
SELECT TenDocGia, SDT FROM DocGia;


UPDATE DocGia
SET DiaChi = '200 Đường XYZ, TP. Thủ Đức'
WHERE MaDocGia = 2;

DELETE FROM TacGia
WHERE MaTacGia = 3;


SELECT *
FROM Sach
WHERE NamXuatBan BETWEEN 1990 AND 2000;

SELECT *
FROM Sach
WHERE TenSach IN ('Harry Potter và Hòn đá Phù thủy', 'Harry Potter và Phòng chứa Bí mật');


SELECT *
FROM Sach
WHERE MaTacGia = 1 AND NamXuatBan > 2000;


SELECT *
FROM Sach
ORDER BY NamXuatBan DESC;

SELECT *
FROM DocGia
ORDER BY TenDocGia ASC;


bài 8
-- 1. Thêm cột TrangThai vào bảng Sach
ALTER TABLE Sach
ADD COLUMN TrangThai VARCHAR(50);

-- 2. Cập nhật TrangThai = 'Còn hàng' cho sách xuất bản trước năm 2000
UPDATE Sach
SET TrangThai = 'Còn hàng'
WHERE NamXuatBan < 2000;

-- 3. Cập nhật TrangThai = 'Mới nhập' cho sách xuất bản từ năm 2000 trở đi
UPDATE Sach
SET TrangThai = 'Mới nhập'
WHERE NamXuatBan >= 2000;

bài 9
-- 1. Tạo cơ sở dữ liệu
CREATE DATABASE QuanLyThuVien;

-- 2. Sử dụng cơ sở dữ liệu
USE QuanLyThuVien;

-- 3. Tạo bảng TacGia
CREATE TABLE TacGia (
    MaTacGia INT AUTO_INCREMENT PRIMARY KEY,
    TenTacGia VARCHAR(100) NOT NULL,
    QuocTich VARCHAR(50)
);

-- 4. Tạo bảng DocGia
CREATE TABLE DocGia (
    MaDocGia INT AUTO_INCREMENT PRIMARY KEY,
    TenDocGia VARCHAR(100) NOT NULL,
    DiaChi VARCHAR(255),
    SDT VARCHAR(20)
);

-- 5. Tạo bảng Sach với khóa ngoại
CREATE TABLE Sach (
    MaSach INT AUTO_INCREMENT PRIMARY KEY,
    TenSach VARCHAR(200) NOT NULL,
    NamXuatBan INT,
    MaTacGia INT,
    FOREIGN KEY (MaTacGia) REFERENCES TacGia(MaTacGia)
);

-- 6. Tạo bảng PhieuMuon với khóa ngoại
CREATE TABLE PhieuMuon (
    MaPhieuMuon INT AUTO_INCREMENT PRIMARY KEY,
    NgayMuon DATE NOT NULL,
    NgayTra DATE,
    MaDocGia INT,
    MaSach INT,
    FOREIGN KEY (MaDocGia) REFERENCES DocGia(MaDocGia),
    FOREIGN KEY (MaSach) REFERENCES Sach(MaSach)
);

-- 7. Chèn dữ liệu vào bảng TacGia
INSERT INTO TacGia (TenTacGia, QuocTich)
VALUES
('Nguyễn Nhật Ánh', 'Việt Nam'),
('J.K. Rowling', 'Anh'),
('Haruki Murakami', 'Nhật Bản'),
('Dale Carnegie', 'Mỹ');

-- 8. Chèn dữ liệu vào bảng DocGia
INSERT INTO DocGia (TenDocGia, DiaChi, SDT)
VALUES
('Nguyễn Văn A', '123 Đường ABC, Hà Nội', '0901234567'),
('Trần Thị B', '456 Đường XYZ, TP.HCM', '0912345678'),
('Lê Văn C', '789 Đường LMN, Đà Nẵng', '0923456789'),
('Phạm Thị D', '101 Đường QRS, Hà Nội', '0934567890'),
('Hoàng Văn E', '202 Đường UVW, Cần Thơ', '0945678901');

-- 9. Chèn dữ liệu vào bảng Sach
INSERT INTO Sach (TenSach, NamXuatBan, MaTacGia)
VALUES
('Cho tôi xin một vé đi tuổi thơ', 2008, 1),
('Mắt biếc', 1990, 1),
('Harry Potter và Hòn đá Phù thủy', 1997, 2),
('Harry Potter và Phòng chứa Bí mật', 1998, 2),
('Đắc nhân tâm', 1936, 4);

-- 10. Truy vấn SELECT
-- a) Tác giả Việt Nam
SELECT * FROM TacGia WHERE QuocTich = 'Việt Nam';

-- b) Độc giả ở Hà Nội
SELECT * FROM DocGia WHERE DiaChi LIKE '%Hà Nội%';

-- c) Hiển thị tên và số điện thoại của tất cả độc giả
SELECT TenDocGia, SDT FROM DocGia;

-- 11. Cập nhật địa chỉ cho độc giả Trần Thị B (MaDocGia = 2)
UPDATE DocGia
SET DiaChi = '200 Đường XYZ, TP. Thủ Đức'
WHERE MaDocGia = 2;

-- 12. Xóa tác giả Haruki Murakami (MaTacGia = 3)
DELETE FROM TacGia
WHERE MaTacGia = 3;

-- 13. Truy vấn sách theo năm xuất bản (1990-2000)
SELECT *
FROM Sach
WHERE NamXuatBan BETWEEN 1990 AND 2000;

-- 14. Truy vấn sách theo tên chính xác
SELECT *
FROM Sach
WHERE TenSach IN ('Harry Potter và Hòn đá Phù thủy', 'Harry Potter và Phòng chứa Bí mật');

-- 15. Sách của tác giả MaTacGia = 1 và xuất bản sau năm 2000
SELECT *
FROM Sach
WHERE MaTacGia = 1 AND NamXuatBan > 2000;

-- 16. Sắp xếp sách theo NamXuatBan DESC
SELECT *
FROM Sach
ORDER BY NamXuatBan DESC;

-- 17. Sắp xếp độc giả theo TenDocGia ASC
SELECT *
FROM DocGia
ORDER BY TenDocGia ASC;

-- 18. Thêm cột TrangThai vào bảng Sach
ALTER TABLE Sach
ADD COLUMN TrangThai VARCHAR(50);

-- 19. Cập nhật TrangThai = 'Còn hàng' cho sách xuất bản trước năm 2000
UPDATE Sach
SET TrangThai = 'Còn hàng'
WHERE NamXuatBan < 2000;

-- 20. Cập nhật TrangThai = 'Mới nhập' cho sách xuất bản từ năm 2000 trở đi
UPDATE Sach
SET TrangThai = 'Mới nhập'
WHERE NamXuatBan >= 2000;

-- 21. Chèn dữ liệu vào bảng PhieuMuon
INSERT INTO PhieuMuon (MaDocGia, MaSach, NgayMuon, NgayTra)
VALUES
(1, 1, '2024-01-10', '2024-01-25'),
(2, 3, '2024-02-15', NULL),
(1, 2, '2024-03-01', '2024-03-15'),
(3, 4, '2024-03-05', NULL),
(5, 5, '2024-04-20', '2024-05-01');

-- 22. Tìm tất cả phiếu mượn của độc giả MaDocGia = 1
SELECT *
FROM PhieuMuon
WHERE MaDocGia = 1;

-- 23. Liệt kê tất cả phiếu mượn sách chưa được trả (NgayTra IS NULL)
SELECT *
FROM PhieuMuon
WHERE NgayTra IS NULL;


 bài 10
-- 1. Tạo cơ sở dữ liệu
CREATE DATABASE QuanLyThuVien;

-- 2. Sử dụng cơ sở dữ liệu
USE QuanLyThuVien;

-- 3. Tạo bảng TacGia
CREATE TABLE TacGia (
    MaTacGia INT AUTO_INCREMENT PRIMARY KEY,
    TenTacGia VARCHAR(100) NOT NULL,
    QuocTich VARCHAR(50)
);

-- 4. Tạo bảng DocGia
CREATE TABLE DocGia (
    MaDocGia INT AUTO_INCREMENT PRIMARY KEY,
    TenDocGia VARCHAR(100) NOT NULL,
    DiaChi VARCHAR(255),
    SDT VARCHAR(20)
);

-- 5. Tạo bảng Sach với khóa ngoại
CREATE TABLE Sach (
    MaSach INT AUTO_INCREMENT PRIMARY KEY,
    TenSach VARCHAR(200) NOT NULL,
    NamXuatBan INT,
    MaTacGia INT,
    FOREIGN KEY (MaTacGia) REFERENCES TacGia(MaTacGia)
);

-- 6. Tạo bảng PhieuMuon với khóa ngoại
CREATE TABLE PhieuMuon (
    MaPhieuMuon INT AUTO_INCREMENT PRIMARY KEY,
    NgayMuon DATE NOT NULL,
    NgayTra DATE,
    MaDocGia INT,
    MaSach INT,
    FOREIGN KEY (MaDocGia) REFERENCES DocGia(MaDocGia),
    FOREIGN KEY (MaSach) REFERENCES Sach(MaSach)
);

-- 7. Chèn dữ liệu vào bảng TacGia
INSERT INTO TacGia (TenTacGia, QuocTich)
VALUES
('Nguyễn Nhật Ánh', 'Việt Nam'),
('J.K. Rowling', 'Anh'),
('Haruki Murakami', 'Nhật Bản'),
('Dale Carnegie', 'Mỹ');

-- 8. Chèn dữ liệu vào bảng DocGia
INSERT INTO DocGia (TenDocGia, DiaChi, SDT)
VALUES
('Nguyễn Văn A', '123 Đường ABC, Hà Nội', '0901234567'),
('Trần Thị B', '456 Đường XYZ, TP.HCM', '0912345678'),
('Lê Văn C', '789 Đường LMN, Đà Nẵng', '0923456789'),
('Phạm Thị D', '101 Đường QRS, Hà Nội', '0934567890'),
('Hoàng Văn E', '202 Đường UVW, Cần Thơ', '0945678901');

-- 9. Chèn dữ liệu vào bảng Sach
INSERT INTO Sach (TenSach, NamXuatBan, MaTacGia)
VALUES
('Cho tôi xin một vé đi tuổi thơ', 2008, 1),
('Mắt biếc', 1990, 1),
('Harry Potter và Hòn đá Phù thủy', 1997, 2),
('Harry Potter và Phòng chứa Bí mật', 1998, 2),
('Đắc nhân tâm', 1936, 4);

-- 10. Truy vấn SELECT
-- a) Tác giả Việt Nam
SELECT * FROM TacGia WHERE QuocTich = 'Việt Nam';

-- b) Độc giả ở Hà Nội
SELECT * FROM DocGia WHERE DiaChi LIKE '%Hà Nội%';

-- c) Hiển thị tên và số điện thoại của tất cả độc giả
SELECT TenDocGia, SDT FROM DocGia;

-- 11. Cập nhật địa chỉ cho độc giả Trần Thị B (MaDocGia = 2)
UPDATE DocGia
SET DiaChi = '200 Đường XYZ, TP. Thủ Đức'
WHERE MaDocGia = 2;

-- 12. Xóa tác giả Haruki Murakami (MaTacGia = 3)
DELETE FROM TacGia
WHERE MaTacGia = 3;

-- 13. Truy vấn sách theo năm xuất bản (1990-2000)
SELECT *
FROM Sach
WHERE NamXuatBan BETWEEN 1990 AND 2000;

-- 14. Truy vấn sách theo tên chính xác
SELECT *
FROM Sach
WHERE TenSach IN ('Harry Potter và Hòn đá Phù thủy', 'Harry Potter và Phòng chứa Bí mật');

-- 15. Sách của tác giả MaTacGia = 1 và xuất bản sau năm 2000
SELECT *
FROM Sach
WHERE MaTacGia = 1 AND NamXuatBan > 2000;

-- 16. Sắp xếp sách theo NamXuatBan DESC
SELECT *
FROM Sach
ORDER BY NamXuatBan DESC;

-- 17. Sắp xếp độc giả theo TenDocGia ASC
SELECT *
FROM DocGia
ORDER BY TenDocGia ASC;

-- 18. Thêm cột TrangThai vào bảng Sach
ALTER TABLE Sach
ADD COLUMN TrangThai VARCHAR(50);

-- 19. Cập nhật TrangThai = 'Còn hàng' cho sách xuất bản trước năm 2000
UPDATE Sach
SET TrangThai = 'Còn hàng'
WHERE NamXuatBan < 2000;

-- 20. Cập nhật TrangThai = 'Mới nhập' cho sách xuất bản từ năm 2000 trở đi
UPDATE Sach
SET TrangThai = 'Mới nhập'
WHERE NamXuatBan >= 2000;

-- 21. Chèn dữ liệu vào bảng PhieuMuon
INSERT INTO PhieuMuon (MaDocGia, MaSach, NgayMuon, NgayTra)
VALUES
(1, 1, '2024-01-10', '2024-01-25'),
(2, 3, '2024-02-15', NULL),
(1, 2, '2024-03-01', '2024-03-15'),
(3, 4, '2024-03-05', NULL),
(5, 5, '2024-04-20', '2024-05-01');

-- 22. Tìm tất cả phiếu mượn của độc giả MaDocGia = 1
SELECT *
FROM PhieuMuon
WHERE MaDocGia = 1;

-- 23. Liệt kê tất cả phiếu mượn sách chưa được trả (NgayTra IS NULL)
SELECT *
FROM PhieuMuon
WHERE NgayTra IS NULL;

-- 24. Kiểm tra độc giả MaDocGia = 1 có phiếu mượn chưa trả
SELECT *
FROM PhieuMuon
WHERE MaDocGia = 1 AND NgayTra IS NULL;

-- 25. Xóa tất cả phiếu mượn của độc giả MaDocGia = 1
DELETE FROM PhieuMuon
WHERE MaDocGia = 1;

-- 26. Xóa độc giả MaDocGia = 1 khỏi bảng DocGia
DELETE FROM DocGia
WHERE MaDocGia = 1;


