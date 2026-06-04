
CREATE DATABASE QLPG2;
GO

USE QLPG2;
GO

USE master;
GO

CREATE TABLE Users (
    UserID INT IDENTITY(1,1) PRIMARY KEY,
    Username VARCHAR(50) UNIQUE NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Password VARCHAR(255) NOT NULL,
    Role VARCHAR(20) DEFAULT 'Member',
    CreatedDate DATETIME DEFAULT GETDATE()
);
select * from Users
DROP TABLE IF EXISTS Members;
CREATE TABLE Members (
    MemberID VARCHAR(10) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    Package NVARCHAR(100),
    Phone VARCHAR(15),
    RegisterDate DATE DEFAULT GETDATE(),
    Status NVARCHAR(50)
);
INSERT INTO Members (MemberID, FullName) 
VALUES 
('HV001', N'Nguyễn Văn A'),
('HV002', N'Trần Thị B');
select * from Members
DELETE FROM Members;

CREATE TABLE Packages (
    PackageID INT IDENTITY(1,1) PRIMARY KEY,
    PackageName NVARCHAR(50),
    DurationMonth INT,
    Price DECIMAL(18,2)
);

INSERT INTO Packages
VALUES
(N'1 tháng',1,500000),
(N'3 tháng',3,1200000),
(N'6 tháng',6,2200000),
(N'12 tháng',12,4000000);


CREATE TABLE MemberPackages (
    ID INT IDENTITY(1,1) PRIMARY KEY,
    MemberID VARCHAR(10),
    PackageID INT,
    StartDate DATE,
    EndDate DATE,

    FOREIGN KEY (MemberID) REFERENCES Members(MemberID),
    FOREIGN KEY (PackageID) REFERENCES Packages(PackageID)
);

INSERT INTO MemberPackages
VALUES
('HV001',2,'2025-05-01','2025-08-01'),
('HV002',1,'2025-05-15','2025-06-15');


CREATE TABLE Payments (
    PaymentID INT IDENTITY(1,1) PRIMARY KEY,
    MemberID VARCHAR(10),
    Amount DECIMAL(18,2),
    PaymentDate DATETIME DEFAULT GETDATE(),

    FOREIGN KEY (MemberID) REFERENCES Members(MemberID)
);

INSERT INTO Payments(MemberID,Amount)
VALUES
('HV001',1200000),
('HV002',500000);
select * from Payments

CREATE TABLE Trainers (
    TrainerID INT IDENTITY(1,1) PRIMARY KEY,
    TrainerName NVARCHAR(100),
    Phone VARCHAR(15)
);


INSERT INTO Trainers (TrainerName, Phone)
VALUES 
(N'PT Minh', '0901111111'),
(N'PT Hùng', '0902222222');


CREATE TABLE Schedules (
    ScheduleID INT IDENTITY(1,1) PRIMARY KEY,
    MemberID VARCHAR(10),
    TrainerID INT,
    ScheduleTime NVARCHAR(100),

    FOREIGN KEY (MemberID) REFERENCES Members(MemberID),
    FOREIGN KEY (TrainerID) REFERENCES Trainers(TrainerID)
);


INSERT INTO Schedules
VALUES
('HV001',1,N'18:00 - Thứ 2,4,6'),
('HV002',2,N'19:00 - Thứ 3,5,7');
select * from Schedules

SELECT 
    MONTH(PaymentDate) AS Thang,
    YEAR(PaymentDate) AS Nam,
    COUNT(DISTINCT MemberID) AS SoHoiVien,
    SUM(Amount) AS DoanhThu
FROM Payments
GROUP BY YEAR(PaymentDate), MONTH(PaymentDate);

-- Lệnh này sẽ liệt kê tất cả các bảng đang liên kết với bảng Members
EXEC sp_fkeys 'Members';

-- Xóa dữ liệu con
DELETE FROM MemberPackages WHERE MemberID = 'HV001';
DELETE FROM Payments WHERE MemberID = 'HV001';
DELETE FROM Schedules WHERE MemberID = 'HV001';

-- Xóa hội viên
DELETE FROM Members WHERE MemberID = 'HV001';