-- Chay file nay trong SQL Server Management Studio de tao CSDL QLNV_GitDemo
IF DB_ID(N'QLNV_GitDemo') IS NULL
    CREATE DATABASE QLNV_GitDemo;
GO

USE QLNV_GitDemo;
GO

IF OBJECT_ID(N'dbo.NhanVien', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.NhanVien (
        MaNV     INT IDENTITY(1,1) PRIMARY KEY,
        HoTen    NVARCHAR(100) NOT NULL,
        PhongBan NVARCHAR(50)  NOT NULL,
        Luong    DECIMAL(18,0) NOT NULL DEFAULT 0
    );
END
GO

IF NOT EXISTS (SELECT 1 FROM dbo.NhanVien)
BEGIN
    INSERT INTO dbo.NhanVien (HoTen, PhongBan, Luong) VALUES
        (N'Nguyễn Văn An',  N'Kế toán',     9000000),
        (N'Trần Thị Bình',  N'Nhân sự',     8500000),
        (N'Lê Hoàng Cường', N'Kỹ thuật',   12000000),
        (N'Phạm Thu Dung',  N'Kinh doanh', 10000000),
        (N'Võ Minh Em',     N'Kỹ thuật',   11000000);
END
GO
