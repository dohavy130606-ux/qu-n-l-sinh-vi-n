
-- 1. Tạo cơ sở dữ liệu
CREATE DATABASE QLSinhVien;
GO

-- 2. Sử dụng cơ sở dữ liệu vừa tạo
USE QLSinhVien;

-- 3. Tạo bảng Lop
CREATE TABLE Lop (
    MaLop VARCHAR(10) PRIMARY KEY,
    TenLop VARCHAR(50) NOT NULL,
    Khoa VARCHAR(50) NOT NULL
);

-- 4. Tạo bảng SinhVien
CREATE TABLE SinhVien (
    MaSV VARCHAR(10) PRIMARY KEY,
    HoTen NVARCHAR(50) NOT NULL,
    NgaySinh DATE NOT NULL,
    GioiTinh NVARCHAR(5) CHECK (GioiTinh IN ('Nam', 'Nữ')),
    MaLop VARCHAR(10) NOT NULL,
    FOREIGN KEY (MaLop) REFERENCES Lop(MaLop)
);

-- 5. Tạo bảng MonHoc
CREATE TABLE MonHoc (
    MaMH VARCHAR(10) PRIMARY KEY,
    TenMH NVARCHAR(50) NOT NULL,
    SoTinChi INT CHECK (SoTinChi > 0)
);

-- 6. Tạo bảng Diem
CREATE TABLE Diem (
    MaSV VARCHAR(10),
    MaMH VARCHAR(10),
    Diem FLOAT CHECK (Diem BETWEEN 0 AND 10),
    PRIMARY KEY (MaSV, MaMH),
    FOREIGN KEY (MaSV) REFERENCES SinhVien(MaSV),
    FOREIGN KEY (MaMH) REFERENCES MonHoc(MaMH)
);

-- 7. Thêm dữ liệu mẫu vào bảng Lop
INSERT INTO Lop VALUES 
('L01', 'Công nghệ thông tin K45', 'CNTT'),
('L02', 'Khoa học máy tính K45', 'CNTT');

-- 8. Thêm dữ liệu mẫu vào bảng SinhVien
INSERT INTO SinhVien VALUES
('SV01', 'Nguyễn Văn A', '2003-05-10', 'Nam', 'L01'),
('SV02', 'Trần Thị B', '2003-06-15', 'Nữ', 'L01'),
('SV03', 'Lê Văn C', '2003-07-20', 'Nam', 'L02');

-- 9. Thêm dữ liệu mẫu vào bảng MonHoc
INSERT INTO MonHoc VALUES
('MH01', 'Cơ sở dữ liệu', 3),
('MH02', 'Lập trình C++', 4),
('MH03', 'Toán rời rạc', 2);

-- 10. Thêm dữ liệu mẫu vào bảng Diem
INSERT INTO Diem VALUES
('SV01', 'MH01', 8.5),
('SV01', 'MH02', 6.0),
('SV01', 'MH03', 7.5),
('SV02', 'MH01', 4.0),
('SV02', 'MH02', 5.5),
('SV03', 'MH01', 9.0),
('SV03', 'MH03', 6.5);

-- 11. Truy vấn: Xem danh sách sinh viên
SELECT * FROM SinhVien;

-- 12. Truy vấn: Danh sách sinh viên kèm tên lớp
SELECT SV.MaSV, SV.HoTen, L.TenLop
FROM SinhVien SV
JOIN Lop L ON SV.MaLop = L.MaLop;

-- 13. Truy vấn: Bảng điểm chi tiết
SELECT SV.MaSV, SV.HoTen, MH.TenMH, D.Diem
FROM Diem D
JOIN SinhVien SV ON D.MaSV = SV.MaSV
JOIN MonHoc MH ON D.MaMH = MH.MaMH;

-- 14. Truy vấn: Tính điểm trung bình theo sinh viên
SELECT SV.MaSV, SV.HoTen, ROUND(AVG(D.Diem), 2) AS DiemTrungBinh
FROM Diem D
JOIN SinhVien SV ON D.MaSV = SV.MaSV
GROUP BY SV.MaSV, SV.HoTen;

-- 15. Truy vấn: Tìm sinh viên bị rớt môn (điểm < 5)
SELECT SV.HoTen, MH.TenMH, D.Diem
FROM Diem D
JOIN SinhVien SV ON D.MaSV = SV.MaSV
JOIN MonHoc MH ON D.MaMH = MH.MaMH
WHERE D.Diem < 5;

-- 16. Truy vấn: Tìm sinh viên có điểm trung bình > 7
SELECT SV.MaSV, SV.HoTen, AVG(D.Diem) AS DiemTrungBinh
FROM Diem D
JOIN SinhVien SV ON D.MaSV = SV.MaSV
GROUP BY SV.MaSV, SV.HoTen
HAVING AVG(D.Diem) > 7;
