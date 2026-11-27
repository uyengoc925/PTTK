# TÀI LIỆU TOÀN DIỆN HỆ THỐNG QUẢN LÝ GARA (GARAMAN)
> **Môn học:** Phân tích & Thiết kế Hệ thống Thông tin (PTTK - BTL)  
> **Kiến trúc:** 3-Tier / MVC (Model - View - Controller / DAO)  
> **Công nghệ sử dụng:** Java 17, Jakarta EE / Servlet 6.0, JSP, MySQL, Apache Tomcat 10.1, Maven  

---

## MỤC LỤC
1. [Cấu Trúc Thư Mục Dự Án](#1-cấu-trúc-thư-mục-dự-án)
2. [Cơ Sở Dữ Liệu & Schema SQL](#2-cơ-sở-dữ-liệu--schema-sql)
3. [Cấu Hình Dự Án (Maven & Web)](#3-cấu-hình-dự-án-maven--web)
4. [Tầng Mô Hình Dữ Liệu (Model Entities)](#4-tầng-mô-hình-dữ-liệu-model-entities)
5. [Tầng Truy Xuất Dữ Liệu (DAO - Data Access Objects)](#5-tầng-truy-xuất-dữ-liệu-dao---data-access-objects)
6. [Tầng Giao Diện & Điều Hướng (Web Views / JSP)](#6-tầng-giao-diện--điều-hướng-web-views--jsp)
   - [6.1. Trang Điều Hướng Gốc](#61-trang-điều-hướng-gốc)
   - [6.2. Phân Hệ Khách Hàng (Customer Module)](#62-phân-hệ-khách-hàng-customer-module)
   - [6.3. Phân Hệ Xác Thực & Đăng Nhập (Login Module)](#63-phân-hệ-xác-thực--đăng-nhập-login-module)
   - [6.4. Phân Hệ Quản Lý (Manager Module)](#64-phân-hệ-quản-lý-manager-module)

---

## 1. CẤU TRÚC THƯ MỤC DỰ ÁN

```
GaraMan/
├── pom.xml                                      # Cấu hình dự án Maven & các dependencies
├── document.md                                  # Tài liệu tổng hợp mã nguồn & CSDL
├── src/
│   └── main/
│       ├── java/
│       │   ├── dao/                             # Tầng truy xuất dữ liệu (Data Access Objects)
│       │   │   ├── DAO.java                     # Lớp cha kết nối CSDL (JDBC Connection)
│       │   │   ├── Appointment2DAO.java         # Xử lý truy vấn khung giờ, đặt lịch, chi tiết lịch hẹn
│       │   │   ├── Customer2DAO.java            # Tra cứu & thêm mới khách hàng
│       │   │   ├── Employee2DAO.java            # Đăng nhập & xác thực nhân viên/quản lý
│       │   │   ├── Vehicle2DAO.java             # Tra cứu & thêm mới phương tiện
│       │   │   ├── Supplier2DAO.java            # Truy vấn thông tin nhà cung cấp
│       │   │   ├── SupplierStatistics2DAO.java  # Thống kê báo cáo nhập hàng từ nhà cung cấp
│       │   │   ├── ImportReceipt2DAO.java       # Truy vấn lịch sử phiếu nhập hàng
│       │   │   └── ImportReceiptDetai2DAO.java  # Truy vấn chi tiết các mặt hàng trong phiếu nhập
│       │   └── model/                           # Tầng mô hình đối tượng (Entities / DTOs)
│       │       ├── Person2.java                 # Lớp cha thông tin người dùng
│       │       ├── Customer2.java               # Đối tượng Khách hàng (kế thừa Person2)
│       │       ├── Employee2.java               # Đối tượng Nhân viên (kế thừa Person2)
│       │       ├── Manager2.java                # Đối tượng Quản lý (kế thừa Employee2)
│       │       ├── SalesStaff2.java             # Đối tượng Nhân viên kinh doanh (kế thừa Employee2)
│       │       ├── WarehouseStaff2.java         # Đối tượng Nhân viên kho (kế thừa Employee2)
│       │       ├── Vehicle2.java                # Đối tượng Phương tiện xe của khách
│       │       ├── Appointment2.java            # Đối tượng Lịch hẹn sửa chữa/bảo dưỡng
│       │       ├── PartCategory2.java           # Nhóm/chủng loại phụ tùng
│       │       ├── SparePart2.java              # Đối tượng Phụ tùng / linh kiện
│       │       ├── Supplier2.java               # Đối tượng Nhà cung cấp
│       │       ├── SupplierStatistics2.java     # Đối tượng thống kê nhà cung cấp (DTO)
│       │       ├── ImportReceipt2.java          # Đối tượng Hóa đơn / Phiếu nhập hàng
│       │       └── ImportReceiptDetail2.java    # Đối tượng Chi tiết phụ tùng trong phiếu nhập
│       ├── resources/
│       │   └── schema.sql                       # Lược đồ CSDL MySQL: DDL tạo bảng & DML dữ liệu mẫu
│       └── webapp/                              # Tầng giao diện người dùng (JSP Views & Controllers)
│           ├── index.jsp                        # Trang điều hướng chính của hệ thống
│           ├── Customer/                        # Phân hệ khách hàng: Đặt lịch hẹn trực tuyến
│           │   ├── ViewPublicHome2.jsp          # Trang chủ công cộng dành cho khách hàng
│           │   ├── ViewBookAppointment2.jsp     # Giao diện chọn ngày, chọn khung giờ & nhập thông tin
│           │   ├── doBookAppointment2.jsp       # Controller xử lý logic kiểm tra & lưu lịch hẹn
│           │   └── ViewConfirmAppointment2.jsp  # Giao diện xác nhận đặt lịch thành công
│           ├── Login/                           # Phân hệ xác thực người dùng
│           │   ├── login.jsp                    # Giao diện form đăng nhập hệ thống
│           │   └── doLogin.jsp                  # Controller xác thực tài khoản & phân quyền
│           ├── Manager/                         # Phân hệ quản lý: Thống kê & báo cáo
│           │   ├── ViewHome2.jsp                # Trang chủ phân hệ quản lý
│           │   ├── ViewReportMenu2.jsp          # Menu danh mục các loại báo cáo
│           │   ├── ViewSupplierStatistics2.jsp  # Báo cáo thống kê nhà cung cấp theo doanh thu & kỳ
│           │   ├── ViewSupplierImportHistory2.jsp # Danh sách lịch sử các lần nhập hàng của 1 NCC
│           │   └── ViewImportReceiptDetail2.jsp # Chi tiết danh sách phụ tùng trong 1 hóa đơn nhập
│           └── WEB-INF/
│               └── web.xml                      # Cấu hình Deployment Descriptor (Tomcat)
```

---

## 2. CƠ SỞ DỮ LIỆU & SCHEMA SQL

### 2.1. Tổng quan Lược đồ Quan hệ (ERD Overview)
Hệ thống sử dụng cơ sở dữ liệu `garaman_db` trên MySQL với các cụm bảng sau:
- **Cụm người dùng (Kế thừa Table-per-Type):**
  - `tblPerson2`: Bảng gốc chứa thông tin cá nhân (`id`, `fullName`, `gender`, `phoneNumber`, `email`, `address`).
  - `tblCustomer2`: Khách hàng, kế thừa `tblPerson2` qua khóa ngoại `tblPerson2id`.
  - `tblEmployee2`: Nhân viên, kế thừa `tblPerson2` qua `tblPerson2id`, có thêm `username`, `password`, `position`.
  - `tblSalesStaff2`: Nhân viên kinh doanh (kế thừa `tblEmployee2`).
  - `tblWarehouseStaff2`: Nhân viên kho (kế thừa `tblEmployee2`).
- **Cụm Phương tiện & Lịch hẹn:**
  - `tblVehicle2`: Xe thuộc sở hữu của khách hàng (`tblCustomer2id` -> `tblCustomer2(tblPerson2id)`).
  - `tblAppointment2`: Lịch hẹn đặt lịch trực tuyến (`tblVehicle2id` -> `tblVehicle2(id)`, `tblSalesStaff2id` -> `tblSalesStaff2(tblPerson2id)`).
- **Cụm Phụ tùng & Quản lý Kho:**
  - `tblPartCategory2`: Danh mục phụ tùng.
  - `tblSparePart2`: Phụ tùng linh kiện (`tblPartCategory2id` -> `tblPartCategory2(id)`).
  - `tblSupplier2`: Nhà cung cấp linh kiện/phụ tùng.
  - `tblImportReceipt2`: Phiếu nhập kho từ nhà cung cấp (`tblSupplier2id`, `tblWarehouseStaff2id`).
  - `tblImportReceiptDetail2`: Chi tiết số lượng và đơn giá nhập từng phụ tùng trong phiếu nhập (`tblImportReceipt2id`, `tblSparePart2id`).

### 2.2. Nội dung file `src/main/resources/schema.sql`

```sql
DROP DATABASE IF EXISTS garaman_db;
CREATE DATABASE garaman_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE garaman_db;

-- =====================================================================
-- PHẦN 1: DDL
-- =====================================================================

-- ---------- Nhóm người dùng (kế thừa Person2) ----------
CREATE TABLE tblPerson2 (
id          INT AUTO_INCREMENT PRIMARY KEY,
fullName    VARCHAR(255) NOT NULL,
gender      CHAR(5)      NULL,
phoneNumber VARCHAR(20)  NOT NULL UNIQUE,
email       VARCHAR(100) NULL,
address     VARCHAR(255) NULL
);

CREATE TABLE tblCustomer2 (
tblPerson2id INT PRIMARY KEY,
FOREIGN KEY (tblPerson2id) REFERENCES tblPerson2(id)
);

CREATE TABLE tblEmployee2 (
tblPerson2id INT PRIMARY KEY,
username     VARCHAR(255) NOT NULL UNIQUE,
`password`   VARCHAR(255) NOT NULL,
`position`   VARCHAR(255) NOT NULL,
FOREIGN KEY (tblPerson2id) REFERENCES tblPerson2(id)
);

CREATE TABLE tblSalesStaff2 (
tblPerson2id INT PRIMARY KEY,
FOREIGN KEY (tblPerson2id) REFERENCES tblEmployee2(tblPerson2id)
);

CREATE TABLE tblWarehouseStaff2 (
tblPerson2id INT PRIMARY KEY,
FOREIGN KEY (tblPerson2id) REFERENCES tblEmployee2(tblPerson2id)
);


-- ---------- Phương tiện & lịch hẹn ----------
CREATE TABLE tblVehicle2 (
id             INT AUTO_INCREMENT PRIMARY KEY,
licensePlate   VARCHAR(20)  NOT NULL UNIQUE ,
brand          VARCHAR(50)  NOT NULL,
vehicleType    VARCHAR(50)  NOT NULL,
color          VARCHAR(30)  NOT NULL,
description    VARCHAR(255) NULL,
tblCustomer2id INT NOT NULL,
FOREIGN KEY (tblCustomer2id) REFERENCES tblCustomer2(tblPerson2id)
);

CREATE TABLE tblAppointment2 (
id               INT AUTO_INCREMENT PRIMARY KEY,
`date`           DATE        NOT NULL,
`time`           TIME        NOT NULL,
status           VARCHAR(50) NOT NULL,
tblVehicle2id    INT NOT NULL,
tblSalesStaff2id INT NULL,
FOREIGN KEY (tblVehicle2id)    REFERENCES tblVehicle2(id),
FOREIGN KEY (tblSalesStaff2id) REFERENCES tblSalesStaff2(tblPerson2id)
);



-- ---------- Phụ tùng ----------
CREATE TABLE tblPartCategory2 (
id           INT AUTO_INCREMENT PRIMARY KEY,
categoryName VARCHAR(255) NOT NULL UNIQUE,
description  VARCHAR(255) NOT NULL,
status       VARCHAR(50)  NOT NULL
);

CREATE TABLE tblSparePart2 (
id                INT AUTO_INCREMENT PRIMARY KEY,
partName          VARCHAR(255)  NOT NULL UNIQUE,
unit              VARCHAR(50)   NOT NULL,
unitPrice         DECIMAL(18,2) NOT NULL,
minimumStock      INT           NOT NULL,
actualStock       INT           NOT NULL,
description       VARCHAR(255)  NOT NULL,
status            VARCHAR(50)   NOT NULL,
tblPartCategory2id INT NOT NULL,
FOREIGN KEY (tblPartCategory2id) REFERENCES tblPartCategory2(id)
);



-- ---------- Nhà cung cấp & nhập kho ----------
CREATE TABLE tblSupplier2 (
id            INT AUTO_INCREMENT PRIMARY KEY,
supplierName  VARCHAR(255) NOT NULL ,
phoneNumber   VARCHAR(20)  NOT NULL UNIQUE ,
contactPerson VARCHAR(255)  NOT NULL,
address       VARCHAR(255) NOT NULL ,
taxCode       VARCHAR(50) NOT NULL  UNIQUE ,
status        VARCHAR(50) NOT NULL
);

CREATE TABLE tblImportReceipt2 (
id                  INT AUTO_INCREMENT PRIMARY KEY,
importDateTime      date    NOT NULL,
status              VARCHAR(50) NOT NULL,
tblSupplier2id      INT NOT NULL,
tblWarehouseStaff2id INT NOT NULL,
FOREIGN KEY (tblSupplier2id)       REFERENCES tblSupplier2(id),
FOREIGN KEY (tblWarehouseStaff2id) REFERENCES tblWarehouseStaff2(tblPerson2id)
);

CREATE TABLE tblImportReceiptDetail2 (
id                  INT AUTO_INCREMENT PRIMARY KEY,
importQuantity      INT           NOT NULL,
importUnitPrice     DECIMAL(18,2) NOT NULL,
tblImportReceipt2id INT NOT NULL,
tblSparePart2id     INT NOT NULL,
FOREIGN KEY (tblImportReceipt2id) REFERENCES tblImportReceipt2(id),
FOREIGN KEY (tblSparePart2id)     REFERENCES tblSparePart2(id)
);

-- =====================================================================
-- PHẦN 2: Dữ liệu mẫu
-- =====================================================================
INSERT INTO tblPerson2 (fullName, gender, phoneNumber, email, address) VALUES
('Nguyễn Văn Khách', 'Nam', '0901111111', 'khach1@gmail.com', 'Hà Nội'),
('Trần Thị Hàng', 'Nữ', '0902222222', 'khach2@gmail.com', 'Hà Nội'),
('Lê Văn Mua', 'Nam', '0903333333', 'khach3@gmail.com', 'Hà Nội'),
('Phạm Thị Tiền', 'Nữ', '0904444444', 'khach4@gmail.com', 'Hà Nội'),
('Hoàng Văn Xa', 'Nam', '0905555555', 'khach5@gmail.com', 'Hà Nội'),
('Nguyễn Sale Một', 'Nam', '0911111111', 'sale1@garaman.com', 'Hà Nội'),
('Trần Sale Hai', 'Nữ', '0912222222', 'sale2@garaman.com', 'Hà Nội'),
('Lê Kho Một', 'Nam', '0921111111', 'kho1@garaman.com', 'Hà Nội'),
('Phạm Kho Hai', 'Nữ', '0922222222', 'quanly@garaman.com', 'Hà Nội');

-- 2. Thêm dữ liệu vào bảng tblCustomer2 (Lấy Person ID từ 1 đến 5)
INSERT INTO tblCustomer2 (tblPerson2id) VALUES
(1), (2), (3), (4), (5);

-- 3. Thêm dữ liệu vào bảng tblEmployee2 (Lấy Person ID từ 6 đến 9)
-- Giả sử mật khẩu mặc định là '123456'
INSERT INTO tblEmployee2 (tblPerson2id, username, password, position) VALUES
(6, 'sale1', '123456', 'Sales'),
(7, 'sale2', '123456', 'Sales'),
(8, 'kho1', '123456', 'Warehouse'),
(9, 'quanly', '123456', 'Manager');

-- 4. Thêm dữ liệu vào bảng tblSalesStaff2 (Lấy từ Employee ID 6, 7)
INSERT INTO tblSalesStaff2 (tblPerson2id) VALUES
(6), (7);

-- 5. Thêm dữ liệu vào bảng tblWarehouseStaff2 (Lấy từ Employee ID 8, 9)
INSERT INTO tblWarehouseStaff2 (tblPerson2id) VALUES
(8), (9);

-- 6. Thêm dữ liệu vào bảng tblVehicle2 (Thuộc về các Customer từ 1 đến 5)
INSERT INTO tblVehicle2 (licensePlate, brand, vehicleType, color, description, tblCustomer2id) VALUES
('30A-123.45', 'Toyota', 'Vios', 'Trắng', 'Xe gia đình', 1),
('30F-678.90', 'Honda', 'CR-V', 'Đen', 'Xe hay đi tỉnh', 2),
('29C-333.33', 'Ford', 'Ranger', 'Cam', 'Xe bán tải chở hàng', 3),
('30G-555.55', 'Hyundai', 'Accent', 'Đỏ', 'Bảo dưỡng định kỳ', 4),
('29D-999.99', 'Mazda', 'CX-5', 'Xanh', 'Trầy xước nhẹ cửa', 5),
('30K-111.22', 'Toyota', 'Camry', 'Đen', 'Xe dự phòng', 1);

-- 7. Thêm dữ liệu vào bảng tblAppointment2
-- Có lịch đã xác nhận (có Sales phụ trách) và lịch đặt online mới (Sales NULL)
INSERT INTO tblAppointment2 (`date`, `time`, status, tblVehicle2id, tblSalesStaff2id) VALUES
('2026-11-15', '08:30:00', 'Đã xác nhận', 1, 6),
('2026-11-15', '09:00:00', 'Đã xác nhận', 2, 7),
('2026-11-16', '10:00:00', 'Chờ xác nhận', 3, NULL),
('2026-11-16', '14:30:00', 'Chờ xác nhận', 4, NULL),
('2026-11-17', '15:00:00', 'Đã xác nhận', 5, 6);

-- 8. Thêm dữ liệu vào bảng tblPartCategory2
INSERT INTO tblPartCategory2 (categoryName, description, status) VALUES
('Dầu nhớt & Chất lỏng', 'Các loại dầu máy, nước làm mát, dầu phanh', 'Hoạt động'),
('Lốp xe', 'Các loại lốp thay thế cho ô tô', 'Hoạt động'),
('Hệ thống Phanh', 'Má phanh, đĩa phanh', 'Hoạt động'),
('Phụ kiện nội thất', 'Thảm trải sàn, bọc vô lăng, nước hoa', 'Hoạt động');

-- 9. Thêm dữ liệu vào bảng tblSparePart2
INSERT INTO tblSparePart2 (partName, unit, unitPrice, minimumStock, actualStock, description, status, tblPartCategory2id) VALUES
('Dầu nhớt Castrol GTX', 'Chai 4L', 450000.00, 10, 50, 'Dầu động cơ cao cấp', 'Đang bán', 1),
('Nước làm mát Prestone', 'Can 1L', 120000.00, 20, 100, 'Nước mát pha sẵn màu đỏ', 'Đang bán', 1),
('Lốp Michelin 235/55R19', 'Quả', 3500000.00, 8, 30, 'Lốp dùng cho SUV/Crossover', 'Đang bán', 2),
('Lốp Bridgestone 185/60R15', 'Quả', 1500000.00, 10, 40, 'Lốp dùng cho sedan', 'Đang bán', 2),
('Má phanh trước Toyota Vios', 'Bộ', 800000.00, 5, 15, 'Má phanh chính hãng Toyota', 'Đang bán', 3),
('Thảm lót sàn 6D', 'Bộ', 1200000.00, 5, 20, 'Thảm lót sàn ô tô cao cấp', 'Đang bán', 4);

-- 10. Thêm dữ liệu vào bảng tblSupplier2
INSERT INTO tblSupplier2 (supplierName, phoneNumber, contactPerson, address, taxCode, status) VALUES
('Công ty Phụ tùng ô tô Bosch VN', '0243111222', 'Anh Tùng', 'KCN Thăng Long, Hà Nội', '0101234567', 'Đang hợp tác'),
('Đại lý Lốp xe Dân Chủ', '0243999888', 'Chị Hoa', 'Hà Đông, Hà Nội', '0109876543', 'Đang hợp tác'),
('Công ty TNHH Dầu nhớt Castrol', '0283777666', 'Anh Hùng', 'Quận 1, TP. HCM', '0301112223', 'Đang hợp tác');

-- 11. Thêm dữ liệu vào bảng tblImportReceipt2
-- Lưu ý: field importDateTime được thiết kế kiểu `date` trong schema
INSERT INTO tblImportReceipt2 (importDateTime, status, tblSupplier2id, tblWarehouseStaff2id) VALUES
('2026-10-01', 'Đã nhập kho', 1, 8),
('2026-10-15', 'Đã nhập kho', 2, 8),
('2026-11-01', 'Đang giao hàng', 3, 8);

-- 12. Thêm dữ liệu vào bảng tblImportReceiptDetail2
-- Receipt 1 (Từ Bosch) nhập Má phanh (ID 5)
INSERT INTO tblImportReceiptDetail2 (importQuantity, importUnitPrice, tblImportReceipt2id, tblSparePart2id) VALUES
(20, 700000.00, 1, 5);

-- Receipt 2 (Từ Dân Chủ) nhập Lốp (ID 3, 4)
INSERT INTO tblImportReceiptDetail2 (importQuantity, importUnitPrice, tblImportReceipt2id, tblSparePart2id) VALUES
(40, 3200000.00, 2, 3),
(50, 1350000.00, 2, 4);

-- Receipt 3 (Từ Castrol) nhập Dầu nhớt & Nước mát (ID 1, 2)
INSERT INTO tblImportReceiptDetail2 (importQuantity, importUnitPrice, tblImportReceipt2id, tblSparePart2id) VALUES
(100, 400000.00, 3, 1),
(200, 100000.00, 3, 2);
-- 13. Thêm phiếu nhập (id 4 -> 12), nối tiếp 3 phiếu có sẵn
INSERT INTO tblImportReceipt2 (id, importDateTime, status, tblSupplier2id, tblWarehouseStaff2id) VALUES
(4,  '2026-08-03', 'Hoàn thành', 1, 8),
(5,  '2026-08-07', 'Hoàn thành', 2, 9),
(6,  '2026-08-12', 'Hoàn thành', 3, 8),
(7,  '2026-08-18', 'Hoàn thành', 1, 9),
(8,  '2026-08-22', 'Hoàn thành', 2, 8),
(9,  '2026-08-28', 'Hoàn thành', 3, 9),
(10, '2026-08-30', 'Hoàn thành', 1, 8),
(11, '2026-09-05', 'Hoàn thành', 2, 8),   -- ngoài khoảng tháng 8, dùng để test lọc ngày
(12, '2026-08-15', 'Đã hủy',     3, 9);   -- khác trạng thái, dùng để test lọc status

-- 14. Thêm chi tiết phiếu nhập
INSERT INTO tblImportReceiptDetail2 (importQuantity, importUnitPrice, tblImportReceipt2id, tblSparePart2id) VALUES
-- Phiếu 4 (Bosch): má phanh
(30, 720000.00, 4, 5),
-- Phiếu 5 (Dân Chủ): lốp
(20, 3250000.00, 5, 3),
(25, 1400000.00, 5, 4),
-- Phiếu 6 (Castrol): dầu nhớt, nước làm mát
(60, 410000.00, 6, 1),
(80, 105000.00, 6, 2),
-- Phiếu 7 (Bosch): má phanh, thảm lót sàn
(15, 710000.00, 7, 5),
(10, 1100000.00, 7, 6),
-- Phiếu 8 (Dân Chủ): lốp
(35, 3300000.00, 8, 3),
-- Phiếu 9 (Castrol): dầu nhớt
(120, 405000.00, 9, 1),
-- Phiếu 10 (Bosch): thảm lót sàn
(12, 1150000.00, 10, 6),
-- Phiếu 11 (Dân Chủ, tháng 9): lốp
(40, 1380000.00, 11, 4),
-- Phiếu 12 (Castrol, Đã hủy): nước làm mát
(50, 100000.00, 12, 2);
```

---

## 3. CẤU HÌNH DỰ ÁN (MAVEN & WEB)

### 3.1. File `pom.xml`
Cấu hình các dependency chính: Jakarta Servlet 6.0, Jakarta JSP 3.1, JSTL 3.0, MySQL Connector/J 8.0+.

```xml
<project xmlns="http://maven.apache.org/POM/4.0.0"
         xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:schemaLocation="http://maven.apache.org/POM/4.0.0
                             http://maven.apache.org/xsd/maven-4.0.0.xsd">
    <modelVersion>4.0.0</modelVersion>

    <groupId>org.example</groupId>
    <artifactId>GaraMan</artifactId>
    <version>1.0-SNAPSHOT</version>
    <packaging>war</packaging>

    <name>GaraMan</name>

    <properties>
        <maven.compiler.source>17</maven.compiler.source>
        <maven.compiler.target>17</maven.compiler.target>
        <project.build.sourceEncoding>UTF-8</project.build.sourceEncoding>
    </properties>

    <dependencies>
        <dependency>
            <groupId>org.glassfish.web</groupId>
            <artifactId>jakarta.servlet.jsp.jstl</artifactId>
            <version>2.0.0</version>
        </dependency>
        <dependency>
            <groupId>jakarta.servlet</groupId>
            <artifactId>jakarta.servlet-api</artifactId>
            <version>6.0.0</version>
            <scope>provided</scope>
        </dependency>
        <dependency>
            <groupId>jakarta.servlet.jsp</groupId>
            <artifactId>jakarta.servlet.jsp-api</artifactId>
            <version>3.1.0</version>
            <scope>provided</scope>
        </dependency>
        <dependency>
            <groupId>jakarta.servlet.jsp.jstl</groupId>
            <artifactId>jakarta.servlet.jsp.jstl-api</artifactId>
            <version>3.0.0</version>
        </dependency>
        <dependency>
            <groupId>com.mysql</groupId>
            <artifactId>mysql-connector-j</artifactId>
            <version>26.7.0</version>
        </dependency>
    </dependencies>

    <build>
        <finalName>GaraMan</finalName>
        <plugins>
            <plugin>
                <groupId>org.apache.maven.plugins</groupId>
                <artifactId>maven-compiler-plugin</artifactId>
                <version>3.11.0</version>
                <configuration>
                    <source>17</source>
                    <target>17</target>
                </configuration>
            </plugin>
        </plugins>
    </build>
</project>
```

### 3.2. File `src/main/webapp/WEB-INF/web.xml`
Cấu hình file chào mừng `index.jsp` khi người dùng truy cập context path của ứng dụng.

```xml
<?xml version="1.0" encoding="UTF-8"?>
<web-app xmlns="https://jakarta.ee/xml/ns/jakartaee"
         xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:schemaLocation="https://jakarta.ee/xml/ns/jakartaee
                             https://jakarta.ee/xml/ns/jakartaee/web-app_6_0.xsd"
         version="6.0">

    <welcome-file-list>
        <welcome-file>index.jsp</welcome-file>
    </welcome-file-list>

</web-app>
```

---

## 4. TẦNG MÔ HÌNH DỮ LIỆU (MODEL ENTITIES)
Các lớp Java đóng vai trò đại diện thực thể (Entity) và vận chuyển dữ liệu (DTO) giữa các tầng.

### 4.1. `model/Person2.java`
*Lớp cha lưu trữ thông tin định danh và liên lạc cá nhân*

```java
package model;

public class Person2 {
    private Integer id;
    private String fullName;
    private String gender;
    private String phoneNumber;
    private String email;
    private String address;

    public Person2() {}

    public Person2(Integer id, String fullName, String gender, String phoneNumber, String email, String address) {
        this.id = id;
        this.fullName = fullName;
        this.gender = gender;
        this.phoneNumber = phoneNumber;
        this.email = email;
        this.address = address;
    }

    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }

    public String getFullName() { return fullName; }
    public void setFullName(String fullName) { this.fullName = fullName; }

    public String getGender() { return gender; }
    public void setGender(String gender) { this.gender = gender; }

    public String getPhoneNumber() { return phoneNumber; }
    public void setPhoneNumber(String phoneNumber) { this.phoneNumber = phoneNumber; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }
}
```

### 4.2. `model/Customer2.java`
*Lớp đại diện cho Khách hàng (kế thừa Person2)*

```java
package model;

import java.util.List;

public class Customer2 extends Person2 {
    private List<Vehicle2> vehicles;

    public Customer2() {
        super();
    }

    public List<Vehicle2> getVehicles() { return vehicles; }
    public void setVehicles(List<Vehicle2> vehicles) { this.vehicles = vehicles; }
}
```

### 4.3. `model/Employee2.java`
*Lớp đại diện cho Nhân viên gara (kế thừa Person2)*

```java
package model;

public class Employee2 extends Person2 {
    private String username;
    private String password;
    private String position;

    public Employee2() {
        super();
    }

    public Employee2(Integer id, String fullName, String gender, String phoneNumber, String email, String address,
                     String username, String password, String position) {
        super(id, fullName, gender, phoneNumber, email, address);
        this.username = username;
        this.password = password;
        this.position = position;
    }

    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public String getPosition() { return position; }
    public void setPosition(String position) { this.position = position; }
}
```

### 4.4. `model/Manager2.java`
*Lớp đại diện cho Quản lý gara (kế thừa Employee2)*

```java
package model;

public class Manager2 extends Employee2 {
    public Manager2() {
        super();
    }
}
```

### 4.5. `model/SalesStaff2.java`
*Lớp đại diện cho Nhân viên kinh doanh/tiếp nhận (kế thừa Employee2)*

```java
package model;

public class SalesStaff2 extends Employee2 {
    public SalesStaff2() {
        super();
    }

    public SalesStaff2(Integer id, String fullName, String gender, String phoneNumber, String email, String address,
                       String username, String password, String position) {
        super(id, fullName, gender, phoneNumber, email, address, username, password, position);
    }
}
```

### 4.6. `model/WarehouseStaff2.java`
*Lớp đại diện cho Nhân viên quản lý kho (kế thừa Employee2)*

```java
package model;

public class WarehouseStaff2 extends Employee2 {
    public WarehouseStaff2() {
        super();
    }
}
```

### 4.7. `model/Vehicle2.java`
*Lớp đại diện cho Phương tiện xe của khách hàng*

```java
package model;

public class Vehicle2 {
    private int id;
    private String licensePlate;
    private String brand;
    private String vehicleType;
    private String color;
    private String description;

    public Vehicle2() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getLicensePlate() { return licensePlate; }
    public void setLicensePlate(String licensePlate) { this.licensePlate = licensePlate; }

    public String getBrand() { return brand; }
    public void setBrand(String brand) { this.brand = brand; }

    public String getVehicleType() { return vehicleType; }
    public void setVehicleType(String vehicleType) { this.vehicleType = vehicleType; }

    public String getColor() { return color; }
    public void setColor(String color) { this.color = color; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    // Trả về biển số chuẩn hóa dạng 30H-123.45, hoặc null nếu không hợp lệ
    public static String normalizeLicensePlate(String input) {
        if (input == null) return null;
        String s = input.replaceAll("[\\s.\\-]", "").toUpperCase(java.util.Locale.ROOT);
        java.util.regex.Matcher m = java.util.regex.Pattern
                .compile("^(\\d{2})([A-Z]{1,2})(\\d{3})(\\d{2})$").matcher(s);
        if (!m.matches()) return null;
        return m.group(1) + m.group(2) + "-" + m.group(3) + "." + m.group(4);
    }
}
```

### 4.8. `model/Appointment2.java`
*Lớp đại diện cho Chứng từ / Lịch hẹn dịch vụ*

```java
package model;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.Date;

public class Appointment2 {
    private int id;
    private Date date;
    private LocalTime time;
    private String status;
    private Customer2 customer;
    private Vehicle2 vehicle;
    private SalesStaff2 salesStaff;
    public Appointment2() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public Date getDate() { return date; }
    public void setDate(Date date) { this.date = date; }

    public LocalTime getTime() { return time; }
    public void setTime(LocalTime time) { this.time = time; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public Customer2 getCustomer() { return customer; }
    public void setCustomer(Customer2 customer) { this.customer = customer; }

    public Vehicle2 getVehicle() { return vehicle; }
    public void setVehicle(Vehicle2 vehicle) { this.vehicle = vehicle; }

    public SalesStaff2 getSalesStaff() { return salesStaff; }
    public void setSalesStaff(SalesStaff2 salesStaff) { this.salesStaff = salesStaff; }
}
```

### 4.9. `model/PartCategory2.java`
*Lớp đại diện cho Chủng loại / Danh mục phụ tùng*

```java
package model;

import java.util.List;

public class PartCategory2 {
    private Integer id;
    private String categoryName;
    private String description;
    private String status;
    private List<SparePart2> spareParts;

    public PartCategory2() {}

    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }

    public String getCategoryName() { return categoryName; }
    public void setCategoryName(String categoryName) { this.categoryName = categoryName; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public List<SparePart2> getSpareParts() { return spareParts; }
    public void setSpareParts(List<SparePart2> spareParts) { this.spareParts = spareParts; }
}
```

### 4.10. `model/SparePart2.java`
*Lớp đại diện cho Phụ tùng / Linh kiện thay thế*

```java
package model;

public class SparePart2 {
    private Integer id;
    private String partName;
    private String unit;
    private Double unitPrice;
    private Integer minimumStock;
    private Integer actualStock;
    private String description;
    private String status;

    public SparePart2() {}

    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }

    public String getPartName() { return partName; }
    public void setPartName(String partName) { this.partName = partName; }

    public String getUnit() { return unit; }
    public void setUnit(String unit) { this.unit = unit; }

    public Double getUnitPrice() { return unitPrice; }
    public void setUnitPrice(Double unitPrice) { this.unitPrice = unitPrice; }

    public Integer getMinimumStock() { return minimumStock; }
    public void setMinimumStock(Integer minimumStock) { this.minimumStock = minimumStock; }

    public Integer getActualStock() { return actualStock; }
    public void setActualStock(Integer actualStock) { this.actualStock = actualStock; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}
```

### 4.11. `model/Supplier2.java`
*Lớp đại diện cho Nhà cung cấp phụ tùng*

```java
package model;

import java.util.List;

public class Supplier2 {
    private Integer id;
    private String supplierName;
    private String phoneNumber;
    private String contactPerson;
    private String address;
    private String taxCode;
    private String status;
    private List<ImportReceipt2> importReceipts;

    public Supplier2() {}

    public Supplier2(Integer id, String supplierName, String phoneNumber, String contactPerson,
                     String address, String taxCode, String status) {
        this.id = id;
        this.supplierName = supplierName;
        this.phoneNumber = phoneNumber;
        this.contactPerson = contactPerson;
        this.address = address;
        this.taxCode = taxCode;
        this.status = status;
    }

    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }

    public String getSupplierName() { return supplierName; }
    public void setSupplierName(String supplierName) { this.supplierName = supplierName; }

    public String getPhoneNumber() { return phoneNumber; }
    public void setPhoneNumber(String phoneNumber) { this.phoneNumber = phoneNumber; }

    public String getContactPerson() { return contactPerson; }
    public void setContactPerson(String contactPerson) { this.contactPerson = contactPerson; }

    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }

    public String getTaxCode() { return taxCode; }
    public void setTaxCode(String taxCode) { this.taxCode = taxCode; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public List<ImportReceipt2> getImportReceipts() { return importReceipts; }
    public void setImportReceipts(List<ImportReceipt2> importReceipts) { this.importReceipts = importReceipts; }
}
```

### 4.12. `model/SupplierStatistics2.java`
*Lớp DTO phục vụ báo cáo thống kê nhà cung cấp theo doanh thu*

```java
package model;

import java.time.LocalDate;

public class SupplierStatistics2 extends Supplier2 {
    private LocalDate startDate;
    private LocalDate endDate;
    private Integer totalImportReceipts; // Tổng số lượt nhập hàng
    private Double totalImportValue;     // Tổng tiền nhập (VNĐ)
    private Integer totalImportQuantity;    // Số lượng linh kiện nhập

    public SupplierStatistics2() {
        super();
    }

    public LocalDate getStartDate() { return startDate; }
    public void setStartDate(LocalDate startDate) { this.startDate = startDate; }

    public LocalDate getEndDate() { return endDate; }
    public void setEndDate(LocalDate endDate) { this.endDate = endDate; }

    public Integer getTotalImportReceipts() { return totalImportReceipts; }
    public void setTotalImportReceipts(Integer totalImportQuantity) { this.totalImportReceipts = totalImportQuantity; }

    public Double getTotalImportValue() { return totalImportValue; }
    public void setTotalImportValue(Double totalImportValue) { this.totalImportValue = totalImportValue; }

    public Integer getTotalImportQuantity() { return totalImportQuantity; }
    public void setTotalImportQuantity(Integer totalImportQuantity) { this.totalImportQuantity = totalImportQuantity; }
}
```

### 4.13. `model/ImportReceipt2.java`
*Lớp đại diện cho Hóa đơn / Phiếu nhập kho phụ tùng*

```java
package model;

import java.time.LocalDateTime;
import java.util.List;

public class ImportReceipt2 {
    private Integer id;
    private LocalDateTime importDateTime;
    private Double totalImportAmount;
    private Integer totalQuantity;
    private String status;
    private Supplier2 supplier;
    private WarehouseStaff2 warehouseStaff;
    private List<ImportReceiptDetail2> importReceiptDetails;

    public ImportReceipt2() {}

    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }

    public LocalDateTime getImportDateTime() { return importDateTime; }
    public void setImportDateTime(LocalDateTime importDateTime) { this.importDateTime = importDateTime; }

    public Double getTotalImportAmount() { return totalImportAmount; }
    public void setTotalImportAmount(Double totalImportAmount) { this.totalImportAmount = totalImportAmount; }

    public Integer getTotalQuantity() { return totalQuantity; }
    public void setTotalQuantity(Integer totalQuantity) { this.totalQuantity = totalQuantity; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public Supplier2 getSupplier() { return supplier; }
    public void setSupplier(Supplier2 supplier) { this.supplier = supplier; }

    public WarehouseStaff2 getWarehouseStaff() { return warehouseStaff; }
    public void setWarehouseStaff(WarehouseStaff2 warehouseStaff) { this.warehouseStaff = warehouseStaff; }

    public List<ImportReceiptDetail2> getImportReceiptDetails() { return importReceiptDetails; }
    public void setImportReceiptDetails(List<ImportReceiptDetail2> importReceiptDetails) { this.importReceiptDetails = importReceiptDetails; }
}
```

### 4.14. `model/ImportReceiptDetail2.java`
*Lớp chi tiết số lượng, đơn giá phụ tùng của từng phiếu nhập*

```java
package model;

public class ImportReceiptDetail2 {
    private Integer id;
    private Integer importQuantity;
    private Double importUnitPrice;
    private SparePart2 sparePart;

    public ImportReceiptDetail2() {}

    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }

    public Integer getImportQuantity() { return importQuantity; }
    public void setImportQuantity(Integer importQuantity) { this.importQuantity = importQuantity; }

    public Double getImportUnitPrice() { return importUnitPrice; }
    public void setImportUnitPrice(Double importUnitPrice) { this.importUnitPrice = importUnitPrice; }

    public SparePart2 getSparePart() { return sparePart; }
    public void setSparePart(SparePart2 sparePart) { this.sparePart = sparePart; }
}
```


---

## 5. TẦNG TRUY XUẤT DỮ LIỆU (DAO - DATA ACCESS OBJECTS)
Tầng DAO chịu trách nhiệm thực thi các câu lệnh SQL (Prepared Statement / Callable Statement) thao tác với CSDL MySQL.

### 5.1. `dao/DAO.java`
*Lớp cơ sở thiết lập và giữ kết nối JDBC Connection*

```java
package dao;

import java.sql.Connection;
import java.sql.DriverManager;

public class DAO {
    protected Connection con;

    public DAO() {
        if (con == null) {
            String dbUrl = "jdbc:mysql://localhost:3306/garaman_db?useSSL=false&serverTimezone=UTC&characterEncoding=UTF-8";
            String dbUser = "root";
            String dbPassword = "123456";
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection(dbUrl, dbUser, dbPassword);
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}
```

### 5.2. `dao/Appointment2DAO.java`
*Truy vấn danh sách khung giờ trống, lưu lịch hẹn mới, xem thông tin chi tiết lịch hẹn*

```java
package dao;

import model.Appointment2;

import java.sql.*;
import java.sql.PreparedStatement;
import java.util.HashMap;

public class Appointment2DAO extends DAO {

    public Appointment2DAO() {
        super();
    }
    // lấy thông tin cac lich hen con trong theo khung gio
    public HashMap<String, Integer> getAvailableTimeSlot(Date date) throws SQLException {
        HashMap<String, Integer> booked = new HashMap<>();
        String sql = "SELECT `time` AS start_time, COUNT(*) AS booked "
                + "FROM tblAppointment2 "
                + "WHERE `date` = ? AND status <> 'Đã hủy' "
                + "GROUP BY `time`";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setDate(1, date);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    booked.put(rs.getTime("start_time").toString(), rs.getInt("booked"));
                }
            }
        }
        return booked;
    }

    // kiểm tra chỗ còn trống không - khi khach dat lich
    public boolean checkSlotAvailable(Date date, String  time) throws SQLException {
        String sql = "SELECT COUNT(*) FROM tblAppointment2 "
                + "WHERE `date` = ? AND `time` = ? AND status <> 'Đã hủy'";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setDate(1, date);
            ps.setTime(2, Time.valueOf(time));   // "08:00:00"00"
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() && rs.getInt(1) < 5;
            }
        }

    }
// tạo lịch hẹn
    public int createAppointment(Appointment2 appointment) {
        String sql = "INSERT INTO tblAppointment2(`date`, `time`, status, tblVehicle2id) VALUES(?, ?, ?, ?)";
        try {
            PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setDate(1, new java.sql.Date(appointment.getDate().getTime()));
            ps.setTime(2, Time.valueOf(appointment.getTime()));
            ps.setString(3, appointment.getStatus());
            ps.setInt(4, appointment.getVehicle().getId());

            int affectedRows = ps.executeUpdate();
            if (affectedRows > 0) {
                ResultSet keys = ps.getGeneratedKeys();
                if (keys.next()) {
                    appointment.setId(keys.getInt(1));
                }
                return appointment.getId();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    public Appointment2 getAppointment(int id) {
        String sql = "SELECT a.id, a.date, a.time, a.status, " +
                     "p.id AS customer_id, p.fullName, p.phoneNumber, p.gender, p.email, p.address, " +
                     "v.id AS vehicle_id, v.licensePlate, v.brand, v.vehicleType, v.color, v.description " +
                     "FROM tblAppointment2 a " +
                     "JOIN tblVehicle2 v ON a.tblVehicle2id = v.id " +
                     "JOIN tblPerson2 p ON v.tblCustomer2id = p.id " +
                     "WHERE a.id = ?";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Appointment2 appointment = new Appointment2();
                    appointment.setId(rs.getInt("id"));
                    appointment.setDate(rs.getDate("date"));
                    appointment.setTime(rs.getTime("time").toLocalTime());
                    appointment.setStatus(rs.getString("status"));

                    model.Customer2 customer = new model.Customer2();
                    customer.setId(rs.getInt("customer_id"));
                    customer.setFullName(rs.getString("fullName"));
                    customer.setPhoneNumber(rs.getString("phoneNumber"));
                    customer.setGender(rs.getString("gender"));
                    customer.setEmail(rs.getString("email"));
                    customer.setAddress(rs.getString("address"));
                    appointment.setCustomer(customer);

                    model.Vehicle2 vehicle = new model.Vehicle2();
                    vehicle.setId(rs.getInt("vehicle_id"));
                    vehicle.setLicensePlate(rs.getString("licensePlate"));
                    vehicle.setBrand(rs.getString("brand"));
                    vehicle.setVehicleType(rs.getString("vehicleType"));
                    vehicle.setColor(rs.getString("color"));
                    vehicle.setDescription(rs.getString("description"));
                    appointment.setVehicle(vehicle);

                    return appointment;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

}
```

### 5.3. `dao/Customer2DAO.java`
*Tìm kiếm khách hàng theo số điện thoại hoặc thêm mới khách hàng vào CSDL*

```java
package dao;

import model.Customer2;
import java.sql.*;

public class Customer2DAO extends DAO {

    public Customer2DAO() {
        super();
    }

    public Customer2 findCustomer(Customer2 customer) {
        String sqlSearch = "SELECT p.* FROM tblPerson2 p JOIN tblCustomer2 c " +
                "ON p.id = c.tblPerson2id WHERE p.phoneNumber = ?";
        try{
            PreparedStatement psSearch = con.prepareStatement(sqlSearch);
            psSearch.setString(1, customer.getPhoneNumber());
            ResultSet rs = psSearch.executeQuery();
            if(rs.next()){
                Customer2 found = new Customer2();
                found.setId(rs.getInt("id"));
                found.setFullName(rs.getString("fullName"));
                found.setGender(rs.getString("gender"));
                found.setPhoneNumber(rs.getString("phoneNumber"));
                found.setEmail(rs.getString("email"));
                found.setAddress(rs.getString("address"));
                return found;
            }
        }catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }
    public int createCustomer(Customer2 customer2) {
        String sqlInsertPerson = "INSERT INTO tblPerson2 (fullName, gender, phoneNumber, email, address) VALUES (?, ?, ?, ?, ?)";
        String sqlInsertCustomer = "INSERT INTO tblCustomer2 (tblPerson2id) VALUES (?)";

        try {
            con.setAutoCommit(false);

            // 1. Thêm vào bảng tblPerson2 và lấy ID tự tăng
            PreparedStatement psPerson = con.prepareStatement(sqlInsertPerson, Statement.RETURN_GENERATED_KEYS);
            psPerson.setString(1, customer2.getFullName());
            psPerson.setString(2, customer2.getGender());
            psPerson.setString(3, customer2.getPhoneNumber());
            psPerson.setString(4, customer2.getEmail());
            psPerson.setString(5, customer2.getAddress());
            psPerson.executeUpdate();

            ResultSet generatedKeys = psPerson.getGeneratedKeys();
            int personId = -1;
            if (generatedKeys.next()) {
                personId = generatedKeys.getInt(1);
                customer2.setId(personId);
            }

            if (personId != -1) {
                PreparedStatement psCustomer = con.prepareStatement(sqlInsertCustomer);
                psCustomer.setInt(1, personId);
                psCustomer.executeUpdate();
                con.commit();
                con.setAutoCommit(true);
                return personId;
            }
            con.rollback();
            con.setAutoCommit(true);
        } catch (SQLException e) {
            e.printStackTrace();
            try {
                con.rollback();
                con.setAutoCommit(true);
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
        }
        return 0;
    }
}
```

### 5.4. `dao/Employee2DAO.java`
*Xác thực thông tin đăng nhập và chức vụ nhân viên*

```java
package dao;
import model.Employee2;

import java.sql.CallableStatement;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
public class Employee2DAO extends DAO {
    public Employee2DAO(){
        super();

    }
    public boolean CheckLogin(Employee2 employee2){
       boolean result = false;
       if (employee2.getUsername() == null || employee2.getPassword() == null) return false;
       if(employee2.getUsername().contains("true") ||
           employee2.getUsername().contains("=")||
                  employee2.getPassword().contains("true")||
       employee2.getPassword().contains("=")) return false;
        String sql = "SELECT p.id, p.fullName, p.gender, p.phoneNumber, p.email, p.address, " +
                     "e.username, e.password, e.position " +
                     "FROM tblEmployee2 e " +
                     "JOIN tblPerson2 p ON e.tblPerson2id = p.id " +
                     "WHERE e.username = ? AND e.password = ?";
        try{
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, employee2.getUsername());
            ps.setString(2, employee2.getPassword());
            ResultSet rs = ps.executeQuery();
            if(rs.next()){
                employee2.setId(rs.getInt("id"));
                employee2.setFullName(rs.getString("fullName"));
                employee2.setGender(rs.getString("gender"));
                employee2.setPhoneNumber(rs.getString("phoneNumber"));
                employee2.setEmail(rs.getString("email"));
                employee2.setAddress(rs.getString("address"));
                employee2.setUsername(rs.getString("username"));
                employee2.setPassword(rs.getString("password"));
                employee2.setPosition(rs.getString("position"));
                result = true;
            }
        }catch (SQLException e){
            e.printStackTrace();
            result = false;
        }
        return result;
    }
}
```

### 5.5. `dao/Vehicle2DAO.java`
*Tìm kiếm phương tiện theo biển số và mã khách hàng, thêm mới phương tiện*

```java
package dao;

import model.Vehicle2;
import java.sql.*;

public class Vehicle2DAO extends DAO {

    public Vehicle2DAO() {
        super();
    }
    // 1. Tìm xe theo biển số
    public Vehicle2 findVehicle(Vehicle2 vehicle, int customerId) {
        Vehicle2 foundVehicle = null;
        String sql = "SELECT * FROM tblVehicle2 WHERE licensePlate = ? AND tblCustomer2id = ?";

        try {
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, vehicle.getLicensePlate());
            ps.setInt(2, customerId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                foundVehicle = new Vehicle2();
                foundVehicle.setId(rs.getInt("id"));
                foundVehicle.setLicensePlate(rs.getString("licensePlate"));
                foundVehicle.setVehicleType(rs.getString("vehicleType"));
                foundVehicle.setColor(rs.getString("color"));
                foundVehicle.setDescription(rs.getString("description"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return foundVehicle;
    }
    public int createVehicle(Vehicle2 vehicle, int customerId) {
        String sqlInsert = "INSERT INTO tblVehicle2 (licensePlate, brand, vehicleType, color, description, tblCustomer2id) VALUES (?, ?, ?, ?, ?, ?)";
        try {
            // Sử dụng RETURN_GENERATED_KEYS để lấy ID tự tăng
            PreparedStatement psInsert = con.prepareStatement(sqlInsert, Statement.RETURN_GENERATED_KEYS);
            psInsert.setString(1, vehicle.getLicensePlate());
            psInsert.setString(2, vehicle.getBrand());
            psInsert.setString(3, vehicle.getVehicleType());
            psInsert.setString(4, vehicle.getColor());
            psInsert.setString(5, vehicle.getDescription());
            psInsert.setInt(6, customerId);

            int affectedRows = psInsert.executeUpdate();
            if( affectedRows > 0){
                ResultSet generatedKeys = psInsert.getGeneratedKeys();
                if (generatedKeys.next()) {
                    vehicle.setId(generatedKeys.getInt(1));
                }
                return vehicle.getId();
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }


}
```

### 5.6. `dao/Supplier2DAO.java`
*Lấy thông tin chi tiết của một nhà cung cấp theo mã ID*

```java
package dao;

import model.Supplier2;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class Supplier2DAO extends DAO {

    public Supplier2DAO() {
        super();
    }

    public Supplier2 getSupplier(int idSupplier) {
        Supplier2 supplier = null;
        String sql = "SELECT * FROM tblSupplier2 WHERE id = ?";

        try {
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, idSupplier);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                supplier = new Supplier2();
                supplier.setId(rs.getInt("id"));
                supplier.setSupplierName(rs.getString("supplierName"));
                supplier.setPhoneNumber(rs.getString("phoneNumber"));
                supplier.setContactPerson(rs.getString("contactPerson"));
                supplier.setAddress(rs.getString("address"));
                supplier.setTaxCode(rs.getString("taxCode"));
                supplier.setStatus(rs.getString("status"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return supplier;
    }
}
```

### 5.7. `dao/SupplierStatistics2DAO.java`
*Thống kê tổng tiền nhập hàng theo từng nhà cung cấp trong khoảng thời gian*

```java
package dao;

import model.SupplierStatistics2;

import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

public class SupplierStatistics2DAO extends DAO {

    public SupplierStatistics2DAO() {
        super();
    }

    public List<SupplierStatistics2> getSupplierImportStatistics(LocalDate startDate, LocalDate endDate) {
        List<SupplierStatistics2> listStats = new ArrayList<>();

        String sql = "SELECT s.id, s.supplierName, s.phoneNumber, s.contactPerson, s.address, s.taxCode, s.status, " +
                "       COUNT(DISTINCT r.id) AS totalImportReceipts, " +
                "       COALESCE(SUM(d.importQuantity), 0) AS totalImportQuantity, " +
                "       COALESCE(SUM(d.importQuantity * d.importUnitPrice), 0) AS totalImportValue " +
                "FROM tblSupplier2 s " +
                "JOIN tblImportReceipt2 r ON s.id = r.tblSupplier2id " +
                "JOIN tblImportReceiptDetail2 d ON r.id = d.tblImportReceipt2id " +
                "WHERE r.status = 'Hoàn thành' " +
                "  AND r.importDateTime BETWEEN ? AND ? " +
                "GROUP BY s.id, s.supplierName, s.phoneNumber, s.contactPerson, s.address, s.taxCode, s.status " +
                "ORDER BY totalImportQuantity DESC";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setDate(1, Date.valueOf(startDate));
            ps.setDate(2, Date.valueOf(endDate));

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    SupplierStatistics2 stat = new SupplierStatistics2();
                    stat.setId(rs.getInt("id"));
                    stat.setSupplierName(rs.getString("supplierName"));
                    stat.setPhoneNumber(rs.getString("phoneNumber"));
                    stat.setContactPerson(rs.getString("contactPerson"));
                    stat.setAddress(rs.getString("address"));
                    stat.setTaxCode(rs.getString("taxCode"));
                    stat.setStatus(rs.getString("status"));

                    stat.setStartDate(startDate);
                    stat.setEndDate(endDate);
                    stat.setTotalImportReceipts(rs.getInt("totalImportReceipts"));
                    stat.setTotalImportQuantity(rs.getInt("totalImportQuantity"));
                    stat.setTotalImportValue(rs.getDouble("totalImportValue"));

                    listStats.add(stat);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return listStats;
    }
}
```

### 5.8. `dao/ImportReceipt2DAO.java`
*Truy vấn lịch sử các phiếu nhập của một nhà cung cấp cụ thể theo khoảng thời gian*

```java
package dao;

import model.ImportReceipt2;
import model.Supplier2;
import model.WarehouseStaff2;

import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

public class ImportReceipt2DAO extends DAO {

    public ImportReceipt2DAO() {
        super();
    }

    public List<ImportReceipt2> getImportReceiptsBySupplier(int idSupplier, LocalDate startDate, LocalDate endDate) {
        List<ImportReceipt2> listReceipts = new ArrayList<>();

        String sql = "SELECT r.id, r.importDateTime, r.status, " +
                "       COALESCE(SUM(d.importQuantity), 0) AS totalQuantity, " +
                "       COALESCE(SUM(d.importQuantity * d.importUnitPrice), 0) AS totalImportAmount, " +
                "       p.id AS staffId, p.fullName AS staffName " +
                "FROM tblImportReceipt2 r " +
                "JOIN tblWarehouseStaff2 ws ON r.tblWarehouseStaff2id = ws.tblPerson2id " +
                "JOIN tblPerson2 p ON ws.tblPerson2id = p.id " +
                "LEFT JOIN tblImportReceiptDetail2 d ON d.tblImportReceipt2id = r.id " +
                "WHERE r.tblSupplier2id = ? " +
                "  AND r.status = 'Hoàn thành' " +
                "  AND r.importDateTime BETWEEN ? AND ? " +
                "GROUP BY r.id, r.importDateTime, r.status, p.id, p.fullName " +
                "ORDER BY r.importDateTime ASC, r.id ASC";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idSupplier);
            ps.setDate(2, Date.valueOf(startDate));
            ps.setDate(3, Date.valueOf(endDate));

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ImportReceipt2 receipt = new ImportReceipt2();
                    receipt.setId(rs.getInt("id"));
                    receipt.setImportDateTime(rs.getDate("importDateTime").toLocalDate().atStartOfDay());
                    receipt.setTotalQuantity(rs.getInt("totalQuantity"));
                    receipt.setTotalImportAmount(rs.getDouble("totalImportAmount"));
                    receipt.setStatus(rs.getString("status"));

                    WarehouseStaff2 staff = new WarehouseStaff2();
                    staff.setId(rs.getInt("staffId"));
                    staff.setFullName(rs.getString("staffName"));
                    receipt.setWarehouseStaff(staff);

                    listReceipts.add(receipt);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return listReceipts;
    }

    public ImportReceipt2 getImportReceipt(int idImportReceipt) {
        ImportReceipt2 receipt = null;

        String sql = "SELECT r.id, r.importDateTime, r.status, " +
                "       COALESCE(SUM(d.importQuantity), 0) AS totalQuantity, " +
                "       COALESCE(SUM(d.importQuantity * d.importUnitPrice), 0) AS totalImportAmount, " +
                "       s.id AS supplierId, s.supplierName, s.address AS supplierAddress, " +
                "       s.phoneNumber AS supplierPhone, s.taxCode, " +
                "       p.id AS staffId, p.fullName AS staffName " +
                "FROM tblImportReceipt2 r " +
                "JOIN tblSupplier2 s ON r.tblSupplier2id = s.id " +
                "JOIN tblWarehouseStaff2 ws ON r.tblWarehouseStaff2id = ws.tblPerson2id " +
                "JOIN tblPerson2 p ON ws.tblPerson2id = p.id " +
                "LEFT JOIN tblImportReceiptDetail2 d ON d.tblImportReceipt2id = r.id " +
                "WHERE r.id = ? " +
                "GROUP BY r.id, r.importDateTime, r.status, " +
                "         s.id, s.supplierName, s.address, s.phoneNumber, s.taxCode, p.id, p.fullName";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idImportReceipt);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    receipt = new ImportReceipt2();
                    receipt.setId(rs.getInt("id"));
                    receipt.setImportDateTime(rs.getDate("importDateTime").toLocalDate().atStartOfDay());
                    receipt.setTotalQuantity(rs.getInt("totalQuantity"));
                    receipt.setTotalImportAmount(rs.getDouble("totalImportAmount"));
                    receipt.setStatus(rs.getString("status"));

                    Supplier2 supplier = new Supplier2();
                    supplier.setId(rs.getInt("supplierId"));
                    supplier.setSupplierName(rs.getString("supplierName"));
                    supplier.setAddress(rs.getString("supplierAddress"));
                    supplier.setPhoneNumber(rs.getString("supplierPhone"));
                    supplier.setTaxCode(rs.getString("taxCode"));
                    receipt.setSupplier(supplier);

                    WarehouseStaff2 staff = new WarehouseStaff2();
                    staff.setId(rs.getInt("staffId"));
                    staff.setFullName(rs.getString("staffName"));
                    receipt.setWarehouseStaff(staff);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return receipt;
    }
}
```

### 5.9. `dao/ImportReceiptDetai2DAO.java`
*Truy vấn danh sách các mặt hàng linh kiện trong một phiếu nhập cụ thể*

```java
package dao;

import model.ImportReceiptDetail2;
import model.SparePart2;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ImportReceiptDetai2DAO extends DAO {

    public ImportReceiptDetai2DAO() {
        super();
    }

    public List<ImportReceiptDetail2> getImportReceiptDetail(int idImportReceipt) {
        List<ImportReceiptDetail2> listDetails = new ArrayList<>();

        String sql = "SELECT d.id, d.importQuantity, d.importUnitPrice, " +
                "       sp.id AS partId, sp.partName, sp.unit " +
                "FROM tblImportReceiptDetail2 d " +
                "JOIN tblSparePart2 sp ON d.tblSparePart2id = sp.id " +
                "WHERE d.tblImportReceipt2id = ? " +
                "ORDER BY d.id";

        try {
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, idImportReceipt);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                ImportReceiptDetail2 detail = new ImportReceiptDetail2();
                detail.setId(rs.getInt("id"));
                detail.setImportQuantity(rs.getInt("importQuantity"));
                detail.setImportUnitPrice(rs.getDouble("importUnitPrice"));

                SparePart2 part = new SparePart2();
                part.setId(rs.getInt("partId"));
                part.setPartName(rs.getString("partName"));
                part.setUnit(rs.getString("unit"));

                detail.setSparePart(part);
                listDetails.add(detail);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return listDetails;
    }
}
```


---

## 6. TẦNG GIAO DIỆN & ĐIỀU HƯỚNG (WEB VIEWS / JSP)

### 6.1. Trang Điều Hướng Gốc
#### `src/main/webapp/index.jsp`
*Trang cửa ngõ ban đầu, cho phép lựa chọn đi vào phân hệ Quản lý (Login) hoặc phân hệ Khách hàng.*

```html
<%--
  Created by IntelliJ IDEA.
  User: Admin
  Date: 13/11/2026
  Time: 10:36 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Trang chủ - GaraMan</title>
    <style>
        *{
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: Arial, Helvetica, sans-serif;
        }
        body{
            background-color: #ffffff;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: flex-start;
            padding-top: 80px;
        }
        .container h1{
            color: #163b69;
            front-size: 28px;
            margin-bottom: 12px;
        }
        .container p{
            color: #444444;
            font-size: 16px;
            margin-bottom: 30px;
        }
        .menu{
            display: flex;
            justify-content: center;
            gap: 20px;
        }
        .btn-link{
            display: inline-block;
            background-color: #082356;
            color: #ffffff;
            text-decoration: none;
            font-size: 16px;
            font-weight: bold;
            padding: 10px 28px;
            border: 1px solid #000000;
            transition: background-color 0.2s;
        }
        .btn-link:hover{
            background-color: #0e3682;
        }

    </style>
</head>
<body>
<div class="container">
    <h1>Trang chủ GaraMan</h1>
    <p>Chào mừng bạn đến với hệ thống quản lý GaraMan!</p>

    <div class="menu">
        <a class = "btn-link" href="<%=request.getContextPath()%>/Login/login.jsp">Trang Quản lý</a>
        <a class = "btn-link" href="<%=request.getContextPath()%>/Customer/ViewPublicHome2.jsp">Trang Khách hàng</a>
    </div></div>
</body>
```

### 6.2. Phân Hệ Khách Hàng (Customer Module)
Bao gồm luồng người dùng:
1. `ViewPublicHome2.jsp`: Trang giới thiệu công cộng, có nút bắt đầu đặt lịch.
2. `ViewBookAppointment2.jsp`: Giao diện chính cho phép chọn ngày, xem số lượng xe đã đặt từng khung giờ (tối đa 5 xe/khung), nhập thông tin khách hàng và xe.
3. `doBookAppointment2.jsp`: Controller xử lý kiểm tra chỗ trống đồng thời (Concurrency check), tìm hoặc tạo Khách hàng & Phương tiện, khởi tạo Lịch hẹn trạng thái 'Chờ tiếp nhận'.
4. `ViewConfirmAppointment2.jsp`: Giao diện hiển thị biên nhận xác nhận đặt lịch hẹn thành công kèm mã lịch hẹn và thông tin chi tiết.

#### `Customer/ViewPublicHome2.jsp`
*Giao diện trang chủ khách hàng*

```html
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Trang Chủ - GaraMan</title>
    <style>
        *{
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: Arial, Helvetica, sans-serif;
        }
        body{
            height: 100%;
            background-color: #ffffff;
            display: flex;
            justify-content: center;
            align-items:center;
            min-height: 100vh;
        }
        .container{
            width: 420px;
            border: 2px solid #000000;
            padding: 35px 30px 45px 30px;
            text-align: center;
            background-color: #ffffff;
        }
        .container h1{
            color:#163b69;
            font-size: 28px;
            font-weight: bold;
            margin-bottom: 30px;
        }
        .btn-booking{
            display: inline-block;
            background-color: #082356;
            color: #ffffff;
            text-decoration: none;
            font-size: 16px;
            font-weight: bold;
            padding: 10px 28px;
            border: 1px solid #000000;
            transition: background-color 0.2s;
        }
        .btn-booking:hover {
            background-color: #0e3682;
        }
    </style>
</head>
<body>
<div class="container">
    <h1>Trang chủ</h1>
    <a href="ViewBookAppointment2.jsp" class="btn-booking">Đặt lịch hẹn</a>
</div>
</body>
</html>
```

#### `Customer/ViewBookAppointment2.jsp`
*Giao diện form đặt lịch hẹn trực tuyến*

```html
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="dao.Appointment2DAO" %>
<%@ page import="java.util.HashMap" %>
<%@ page import="java.sql.Date" %>
<%!
    // Escape giá trị điền lại vào thuộc tính HTML (tránh vỡ form / XSS)
    private String esc(String s) {
        if (s == null) return "";
        return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;");
    }
%>
<%
    request.setCharacterEncoding("UTF-8");
    String dateParam = request.getParameter("inSelectedDate");
    if (dateParam == null || dateParam.trim().isEmpty()) {
        dateParam = request.getParameter("date");
    }
    Date selectedDate;
    if (dateParam != null && !dateParam.trim().isEmpty() && !"null".equalsIgnoreCase(dateParam.trim())) {
        try {
            selectedDate = Date.valueOf(dateParam.trim());
        } catch (IllegalArgumentException e) {
            selectedDate = new Date(System.currentTimeMillis());
        }
    } else {
        selectedDate = new Date(System.currentTimeMillis());
    }
    String[][] SLOTS = {
            {"08:00:00", "10:00:00"},
            {"10:00:00", "11:30:00"},
            {"13:30:00", "15:30:00"},
            {"15:30:00", "17:00:00"}
    };
    int CAPACITY = 5;
    Appointment2DAO appointmentDAO = new Appointment2DAO();
    HashMap<String, Integer> booked = appointmentDAO.getAvailableTimeSlot(selectedDate);
    if (booked == null) {
        booked = new HashMap<>();
    }
    String errorMessage = (String) request.getAttribute("errorMessage");
    if (errorMessage == null) {
        errorMessage = request.getParameter("error");
    }

    // Dữ liệu đã nhập trước đó (khi quay lại sau lỗi hoặc khi đổi ngày)
    String vName   = request.getParameter("txtFullName");
    String vGender = request.getParameter("cboGender");
    String vPhone  = request.getParameter("txtPhoneNumber");
    String vPlate  = request.getParameter("txtLicensePlate");
    String vBrand  = request.getParameter("txtBrand");
    String vType   = request.getParameter("txtVehicleType");
    String vColor  = request.getParameter("txtColor");
    String vSlot   = request.getParameter("radTimeSlot");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Đặt Lịch Hẹn Trực Tuyến - GaraMan</title>
    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: Arial, Helvetica, sans-serif;
        }
        body {
            background-color: #ffffff;
            color: #222222;
            padding: 25px 15px;
            display: flex;
            justify-content: center;
        }
        .main-container {
            background-color: #ffffff;
            width: 100%;
            max-width: 780px;
            padding: 10px 20px;
        }
        h2.page-title {
            color: #143666;
            text-align: center;
            font-size: 24px;
            font-weight: bold;
            margin-bottom: 24px;
            text-transform: uppercase;
        }
        h3.section-title {
            color: #143666;
            font-size: 16px;
            font-weight: bold;
            text-transform: uppercase;
            margin: 20px 0 12px 0;
        }
        .alert-error {
            background-color: #ffebee;
            color: #c62828;
            border: 1px solid #ef9a9a;
            padding: 10px 14px;
            border-radius: 3px;
            margin-bottom: 15px;
            font-size: 14px;
        }
        .date-picker-row {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 16px;
            font-size: 14px;
        }
        .date-picker-row label {
            font-weight: bold;
            color: #111111;
            min-width: 115px;
        }
        .date-picker-row input[type="date"] {
            padding: 5px 12px;
            border: 1px solid #d0d7de;
            background-color: #e9f1fa;
            font-size: 14px;
            font-weight: bold;
            color: #111111;
            outline: none;
            cursor: pointer;
        }
        .date-picker-row button {
            padding: 6px 14px;
            background-color: #082356;
            color: #ffffff;
            border: none;
            cursor: pointer;
            font-size: 13px;
            font-weight: bold;
        }
        .date-picker-row button:hover {
            background-color: #143666;
        }

        /* Bảng khung giờ */
        table.slot-table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 26px;
            font-size: 14px;
        }
        table.slot-table th {
            background-color: #082356;
            color: #ffffff;
            font-weight: bold;
            text-align: center;
            padding: 8px;
            border: 1px solid #d9d9d9;
        }
        table.slot-table td {
            padding: 7px 8px;
            text-align: center;
            border: 1px solid #e0e0e0;
            vertical-align: middle;
        }
        /* Highlight nhẹ dòng đầu hoặc khi hover */
        table.slot-table tbody tr:hover:not(.disabled-row) {
            background-color: #eef6fc;
        }
        .status-available {
            color: #158066;
            font-weight: bold;
        }
        .status-full {
            color: #b71c1c;
            font-weight: bold;
        }
        .btn-lock {
            display: block;
            width: 100%;
            background-color: #a6a6a6;
            color: #ffffff;
            padding: 3px 0;
            font-size: 13px;
            font-weight: bold;
            cursor: not-allowed;
            user-select: none;
        }

        /* Form 2 cột thông tin khách hàng & xe */
        .form-grid {
            display: grid;
            grid-template-columns: 120px 1fr 140px 1fr;
            gap: 6px 14px;
            align-items: center;
            margin-bottom: 18px;
            font-size: 14px;
        }
        .form-grid label {
            font-weight: bold;
            color: #111111;
        }
        .form-grid input[type="text"],
        .form-grid input[type="tel"],
        .form-grid select {
            width: 100%;
            padding: 5px 8px;
            border: 1px solid #e0e0e0;
            font-size: 14px;
            color: #222222;
            background-color: #ffffff;
            outline: none;
        }
        .form-grid input:focus,
        .form-grid select:focus {
            border-color: #2c88d9;
        }

        /* Nút Xác nhận đặt lịch căn thẳng cột bên phải */
        .form-actions {
            display: grid;
            grid-template-columns: 120px 1fr 140px 1fr;
            gap: 0 14px;
            margin-top: 10px;
        }
        .btn-submit {
            grid-column: 3 / 5; /* Trải rộng từ cột Label 2 đến hết Input 2 */
            width: 100%;
            background-color: #2c91d6;
            color: #ffffff;
            padding: 9px 16px;
            font-size: 14px;
            font-weight: bold;
            border: none;
            cursor: pointer;
            text-transform: uppercase;
            transition: background-color 0.2s;
        }
        .btn-submit:hover {
            background-color: #1f78b4;
        }
    </style>
</head>
<body>

<div class="main-container">
    <h2 class="page-title">ĐẶT LỊCH HẸN TRỰC TUYẾN</h2>

    <% if (errorMessage != null && !errorMessage.isEmpty()) { %>
    <div class="alert-error"><%= esc(errorMessage) %></div>
    <% } %>

    <!-- MỘT form duy nhất: mặc định gửi về trang này (đổi ngày / Xem lịch),
         riêng nút Xác nhận dùng formaction để gửi sang doBookAppointment2.jsp -->
    <form method="POST" action="ViewBookAppointment2.jsp" id="bookForm">
        <h3 class="section-title">1. CHỌN THỜI GIAN HẸN</h3>

        <div class="date-picker-row">
            <label for="date">Ngày hẹn (*):</label>
            <input type="date" id="date" name="inSelectedDate" value="<%=selectedDate%>" min="<%=new Date(System.currentTimeMillis())%>" onchange="reloadSlots()"/>
            <button type="button" onclick="reloadSlots()">Xem lịch</button>
        </div>

        <table class="slot-table">
            <thead>
            <tr>
                <th style="width: 25%;">Khung giờ</th>
                <th style="width: 20%;">Số xe đã đặt</th>
                <th style="width: 15%;">Sức chứa</th>
                <th style="width: 20%;">Trạng thái</th>
                <th style="width: 20%;">Thao tác</th>
            </tr>
            </thead>
            <tbody>
            <%
                int index = 1;
                for (String[] s : SLOTS) {
                    String startTime = s[0];
                    String endTime = s[1];
                    int n = booked.getOrDefault(startTime, 0);
                    boolean full = n >= CAPACITY;
                    String label = startTime.substring(0, 5) + " - " + endTime.substring(0, 5);
            %>
            <tr class="<%= full ? "disabled-row" : "" %>">
                <td><%= label %></td>
                <td><%= n %></td>
                <td><%= CAPACITY %></td>
                <td>
                    <% if (full) { %>
                    <span class="status-full">Đã đầy</span>
                    <% } else { %>
                    <span class="status-available">Còn trống</span>
                    <% } %>
                </td>
                <td>
                    <% if (!full) { %>
                    <input type="radio" name="radTimeSlot" value="<%= label %>" <%= label.equals(vSlot) ? "checked" : "" %> required/>
                    <% } else { %>
                    <div class="btn-lock">Khóa</div>
                    <% } %>
                </td>
            </tr>
            <% } %>
            </tbody>
        </table>

        <h3 class="section-title">2. THÔNG TIN KHÁCH HÀNG & PHƯƠNG TIỆN</h3>

        <div class="form-grid">
            <label>Họ và tên *:</label>
            <input type="text" name="txtFullName" value="<%= esc(vName) %>" placeholder="Nguyễn Văn An" required/>

            <label>Giới tính:</label>
            <select name="cboGender">
                <option value="Nam"  <%= "Nam".equals(vGender)  ? "selected" : "" %>>Nam</option>
                <option value="Nữ"   <%= "Nữ".equals(vGender)   ? "selected" : "" %>>Nữ</option>
                <option value="Khác" <%= "Khác".equals(vGender) ? "selected" : "" %>>Khác</option>
            </select>

            <label>Số điện thoại *:</label>
            <input type="tel" name="txtPhoneNumber" value="<%= esc(vPhone) %>" pattern="[0-9]{10}" placeholder="0987654321" required/>

            <label>Biển số xe *:</label>
            <input type="text" name="txtLicensePlate" value="<%= esc(vPlate) %>" placeholder="30H-123.45" required/>

            <label>Hãng xe*:</label>
            <input type="text" name="txtBrand" value="<%= esc(vBrand) %>" placeholder="Toyota" required/>

            <label>Dòng xe / Loại xe:</label>
            <input type="text" name="txtVehicleType" value="<%= esc(vType) %>" placeholder="Cross" required/>

            <label>Màu xe*:</label>
            <input type="text" name="txtColor" value="<%= esc(vColor) %>" placeholder="Đỏ" required/>

            <div></div>
        </div>

        <div class="form-actions">
            <button type="submit" class="btn-submit" name="btnConfirmBooking" formaction="doBookAppointment2.jsp">XÁC NHẬN ĐẶT LỊCH</button>
        </div>
    </form>
</div>

<script>
    // Đổi ngày: bỏ chọn khung giờ cũ rồi tải lại trang (các ô thông tin được điền lại)
    function reloadSlots() {
        document.querySelectorAll('input[name="radTimeSlot"]').forEach(function (r) { r.checked = false; });
        document.getElementById('bookForm').submit();
    }
</script>

</body>
</html>
```

#### `Customer/doBookAppointment2.jsp`
*Controller xử lý nghiệp vụ đặt lịch hẹn*

```html
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="dao.Appointment2DAO, dao.Customer2DAO, dao.Vehicle2DAO" %>
<%@ page import="model.Appointment2, model.Customer2, model.Vehicle2" %>
<%@ page import="java.time.LocalDate, java.time.LocalTime" %>
<%@ page import="java.sql.Date" %>
<%!
    // Quay lại form đặt lịch, giữ nguyên dữ liệu đã nhập (forward cùng request)
    private void back(HttpServletRequest request, HttpServletResponse response, String msg) throws Exception {
        request.setAttribute("errorMessage", msg);
        request.getRequestDispatcher("ViewBookAppointment2.jsp").forward(request, response);
    }
%>
<%
    request.setCharacterEncoding("UTF-8");

    // Chỉ chấp nhận phương thức POST
    if (!"POST".equalsIgnoreCase(request.getMethod())) {
        response.sendRedirect("ViewBookAppointment2.jsp");
        return;
    }

    String strDate = null;
    try {
        // 1. Thu thập dữ liệu từ Form
        strDate = request.getParameter("inSelectedDate");
        if (strDate == null || strDate.trim().isEmpty() || "null".equalsIgnoreCase(strDate.trim())) {
            strDate = request.getParameter("date");
        }
        if (strDate == null || strDate.trim().isEmpty() || "null".equalsIgnoreCase(strDate.trim())) {
            strDate = LocalDate.now().toString();
        }
        strDate = strDate.trim();
        Date date = Date.valueOf(strDate);
        String strTimeSlot = request.getParameter("radTimeSlot");

        String fullName = request.getParameter("txtFullName");
        String gender = request.getParameter("cboGender");
        String phoneNumber = request.getParameter("txtPhoneNumber");
        String licensePlate = request.getParameter("txtLicensePlate");
        String brand = request.getParameter("txtBrand");
        String vehicleType = request.getParameter("txtVehicleType");
        String color = request.getParameter("txtColor");

        if (strDate == null || strTimeSlot == null || fullName == null || phoneNumber == null || licensePlate == null) {
            back(request, response, "Vui lòng điền đầy đủ các thông tin bắt buộc!");
            return;
        }
        if (!phoneNumber.matches("[0-9]{10}") || phoneNumber.charAt(0) != '0') {
            back(request, response, "Số điện thoại phải gồm 10 chữ số và bắt đầu bằng số 0!");
            return;
        }

        String plate = Vehicle2.normalizeLicensePlate(licensePlate);
        if (plate == null) {
            back(request, response, "Biển số xe không hợp lệ! Ví dụ đúng: 30H-123.45 hoặc 30LD-123.45");
            return;
        }
        String startTimeStr = strTimeSlot.split(" - ")[0] + ":00";
        LocalTime time = LocalTime.parse(startTimeStr);

        Appointment2DAO appointmentDAO = new Appointment2DAO();

        // 2. Kiểm tra sức chứa tại thời điểm bấm Xác nhận đặt lịch (Concurrency Check)
        boolean isSlotAvailable = appointmentDAO.checkSlotAvailable(date, startTimeStr);
        if (!isSlotAvailable) {
            back(request, response, "Rất tiếc! Khung giờ " + strTimeSlot + " ngày " + strDate
                    + " vừa được đăng ký hết chỗ. Vui lòng chọn khung giờ khác!");
            return;
        }

        // 3. Tìm hoặc Tạo mới Khách hàng
        Customer2DAO customerDAO = new Customer2DAO();
        Customer2 customerParam = new Customer2();
        customerParam.setFullName(fullName);
        customerParam.setGender(gender);
        customerParam.setPhoneNumber(phoneNumber);
        Customer2 customer = customerDAO.findCustomer(customerParam);

        if(customer == null) {
            customer = customerParam;
            int customerId = customerDAO.createCustomer(customer);
            if(customerId == 0){
                throw new Exception("Không thể tạo khách hàng");
            }
            else{
                customer.setId(customerId);
            }
        }
        // 4. Tìm hoặc Tạo mới Phương tiện
        Vehicle2 vehicle = new Vehicle2();
        vehicle.setLicensePlate(plate);          // dùng biển số đã chuẩn hóa
        vehicle.setBrand(brand);
        vehicle.setVehicleType(vehicleType);
        vehicle.setColor(color);

        Vehicle2DAO vehicleDAO = new Vehicle2DAO();
        Vehicle2 foundVehicle = vehicleDAO.findVehicle(vehicle, customer.getId());
        if(foundVehicle == null) {
            int vehicleId = vehicleDAO.createVehicle(vehicle, customer.getId());
            vehicle.setId(vehicleId);
        } else {
            vehicle = foundVehicle;
        }

        // 5. Khởi tạo đối tượng Lịch hẹn ở trạng thái "Chờ tiếp nhận"
        Appointment2 appointment = new Appointment2();
        appointment.setDate(date);
        appointment.setTime(time);
        appointment.setStatus("Chờ tiếp nhận");
        appointment.setCustomer(customer);
        appointment.setVehicle(vehicle);

        // 6. Thực hiện lưu chứng từ Lịch hẹn vào CSDL
        int isSuccess = appointmentDAO.createAppointment(appointment);

        if (isSuccess != 0) {
            session.setAttribute("createdAppointment", isSuccess); // appointmentId
            response.sendRedirect("ViewConfirmAppointment2.jsp");
        } else {
            back(request, response, "Lỗi hệ thống! Không thể khởi tạo lịch hẹn.");
        }

    } catch (Exception e) {
        e.printStackTrace();
        back(request, response, "Dữ liệu nhập vào không hợp lệ: " + e.getMessage());
    }
%>
```

#### `Customer/ViewConfirmAppointment2.jsp`
*Giao diện xác nhận đặt lịch thành công*

```html
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.Appointment2" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="dao.Appointment2DAO" %>
<%
    Object sessionAttr = session.getAttribute("createdAppointment");
    if (sessionAttr == null) {
        response.sendRedirect("ViewBookAppointment2.jsp");
        return;
    }
    int appointmentId = (Integer) sessionAttr;
    Appointment2DAO appointmentDAO = new Appointment2DAO();
    Appointment2 appointment = appointmentDAO.getAppointment(appointmentId);
    if (appointment == null) {
%>
        <div style="text-align: center; margin-top: 50px; font-family: Arial, sans-serif;">
            <h2>Không tìm thấy thông tin lịch hẹn #<%= appointmentId %></h2>
            <a href="ViewBookAppointment2.jsp">Quay lại trang đặt lịch</a>
        </div>
<%
        return;
    }

    // Định dạng mã lịch hẹn: YYYYMMDD + ID 3 chữ số (Ví dụ: 20261015001)
    String datePart = new SimpleDateFormat("yyyyMMdd").format(appointment.getDate());
    String appointmentCode = datePart + String.format("%03d", appointment.getId());

    // Định dạng thời gian hẹn: 08:00 - 10:00, ngày dd/MM/yyyy
    String[][] SLOTS = {
            {"08:00:00", "10:00:00"},
            {"10:00:00", "11:30:00"},
            {"13:30:00", "15:30:00"},
            {"15:30:00", "17:00:00"}
    };
    String slotRange = appointment.getTime().toString().substring(0, 5);
    for (String[] s : SLOTS) {
        if (s[0].startsWith(slotRange)) {
            slotRange = s[0].substring(0, 5) + " - " + s[1].substring(0, 5);
            break;
        }
    }
    String dateDisplay = new SimpleDateFormat("dd/MM/yyyy").format(appointment.getDate());
    String timeDisplay = slotRange + ", ngày " + dateDisplay;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Đặt Lịch Hẹn Thành Công - GaraMan</title>
    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: Arial, Helvetica, sans-serif;
        }
        body {
            background-color: #ffffff;
            color: #222222;
            padding: 35px 15px;
            display: flex;
            justify-content: center;
        }
        .confirm-container {
            width: 100%;
            max-width: 620px;
        }
        .success-title {
            color: #0e7c61;
            text-align: center;
            font-size: 24px;
            font-weight: bold;
            text-transform: uppercase;
            margin-bottom: 8px;
        }
        .subtitle {
            text-align: center;
            font-style: italic;
            color: #666666;
            font-size: 14px;
            margin-bottom: 24px;
        }

        /* Bảng chi tiết lịch hẹn */
        table.detail-table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 22px;
            font-size: 14px;
        }
        table.detail-table th {
            background-color: #263645;
            color: #ffffff;
            font-weight: bold;
            text-align: center;
            padding: 9px 12px;
            border: 1px solid #d9d9d9;
        }
        table.detail-table td {
            padding: 7px 12px;
            border: 1px solid #e0e0e0;
        }
        table.detail-table td.col-label {
            width: 38%;
            font-weight: bold;
            color: #111111;
        }
        table.detail-table td.col-value {
            width: 62%;
            color: #222222;
        }
        /* Tô màu xanh đậm cho mã lịch hẹn */
        table.detail-table tbody tr:first-child td.col-value strong {
            color: #143666;
            font-size: 15px;
        }
        .status-radio {
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }

        /* Nút Về trang chủ căn thẳng với cột Dữ liệu bên phải */
        .action-row {
            display: flex;
            justify-content: flex-end;
        }
        .btn-home {
            width: 62%; /* Bằng đúng chiều rộng cột Dữ liệu */
            background-color: #152b54;
            color: #ffffff;
            border: none;
            padding: 9px 16px;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
            transition: background-color 0.2s;
        }
        .btn-home:hover {
            background-color: #0e1e3d;
        }
    </style>
</head>
<body>

<div class="confirm-container">
    <h2 class="success-title">ĐẶT LỊCH HẸN THÀNH CÔNG!</h2>
    <p class="subtitle">Cảm ơn quý khách. Lịch hẹn của quý khách đã được lưu vào hệ thống.</p>

    <table class="detail-table" name="tblAppointment">
        <thead>
        <tr>
            <th>Trường thông tin</th>
            <th>Dữ liệu</th>
        </tr>
        </thead>
        <tbody>
        <tr>
            <td class="col-label">Mã lịch hẹn</td>
            <td class="col-value"><strong><%= appointmentCode %></strong></td>
        </tr>
        <tr>
            <td class="col-label">Trạng thái</td>
            <td class="col-value">
                <span class="status-radio">
                    <input type="radio" checked readonly/>
                    <%= appointment.getStatus() != null ? appointment.getStatus() : "Chờ xác nhận" %>
                </span>
            </td>
        </tr>
        <tr>
            <td class="col-label">Họ và tên khách hàng</td>
            <td class="col-value"><%= appointment.getCustomer().getFullName() %></td>
        </tr>
        <tr>
            <td class="col-label">Số điện thoại</td>
            <td class="col-value"><%= appointment.getCustomer().getPhoneNumber() %></td>
        </tr>
        <tr>
            <td class="col-label">Biển số xe</td>
            <td class="col-value"><%= appointment.getVehicle().getLicensePlate() %></td>
        </tr>
        <tr>
            <td class="col-label">Hãng xe</td>
            <td class="col-value"><%= appointment.getVehicle().getBrand() %></td>
        </tr>
        <tr>
            <td class="col-label">Dòng xe</td>
            <td class="col-value"><%= appointment.getVehicle().getVehicleType() %></td>
        </tr>
        <tr>
            <td class="col-label">Màu xe</td>
            <td class="col-value"><%= appointment.getVehicle().getColor() %></td>
        </tr>
        <tr>
            <td class="col-label">Thời gian hẹn</td>
            <td class="col-value"><strong><%= timeDisplay %></strong></td>
        </tr>
        </tbody>
    </table>

    <form action="ViewPublicHome2.jsp" method="GET">
        <%
            // Xóa thông tin khỏi Session sau khi hiển thị xong để tránh trùng lặp khi F5
            session.removeAttribute("createdAppointment");
        %>
        <div class="action-row">
            <button type="submit" class="btn-home" name="btnHome">Về trang chủ</button>
        </div>
    </form>
</div>

</body>
</html>
```

### 6.3. Phân Hệ Xác Thực & Đăng Nhập (Login Module)
Bao gồm:
1. `login.jsp`: Giao diện đăng nhập tài khoản nhân viên / quản lý.
2. `doLogin.jsp`: Controller kiểm tra username, password và phân quyền điều hướng đến trang quản lý.

#### `Login/login.jsp`
*Giao diện form đăng nhập*

```html
<%--
  Created by IntelliJ IDEA.
  User: Admin
  Date: 13/11/2026
  Time: 10:39 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8" import="java.util.ArrayList,dao.*,model.*"%>
<!DOCTYPE html>

<html>
<head>
    <meta charset="UTF-8">
    <title>Đăng nhập hệ thống GaraMan</title>
    <style>
        *{
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: Arial, Helvetica, sans-serif;
        }
        body{
            height: 100%;
            background-color: #ffffff;
            display: flex;
            justify-content: center;
            align-items:flex-start;
            min-height: 100vh;
        }
        .container{
            width: 420px;
            border: 2px solid #000000;
            padding: 35px 30px 45px 30px;
            text-align: center;
            background-color: #ffffff;
            margin-top: 100px;

        }
        .container h2{
            color:#163b69;
            font-size: 28px;
            font-weight: bold;
            margin-bottom: 30px;
        }
        .container h4{
            color:#ef9a9a;
            font-size: 16px;
            margin-bottom: 30px;
        }
        table{
            width: 100%;
        }
        td{
            padding: 10px;
        }
        input[type="text"], input[type="password"]{
            width: 100%;
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }
        input[type="submit"]{
            background-color: #082356;
            color: #ffffff;
            border: none;
            padding: 10px 28px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            border-radius: 4px;
        }
        input[type="submit"]:hover{
            background-color: #0e3682;
        }
    </style>
</head>
<body>
<div class="container">
    <h2> Đăng nhập</h2>
    <% if(request.getParameter("err") != null &&
            request.getParameter("err").equalsIgnoreCase("timeout")) {
    %> <h4> Hết phiên làm việc. Vui lòng đăng nhập lại!</h4>
    <% } else if(request.getParameter("err") !=null && request.getParameter("err").equalsIgnoreCase("fail")){ %>
    <h4 style="color: red;"> Sai tên đăng nhập/ mật khẩu!</h4>
    <% } %>

    <form name="dangnhap" action="doLogin.jsp" method="post">
        <table>
            <tr>
                <td>Tên đăng nhập:</td>
                <td><input type="text" name="username" id="username" ></td>
            </tr>
            <tr>
                <td>Mật khẩu:</td>
                <td><input type="password" name="password" id="password" ></td>
            </tr>
            <tr>
                <td colspan="2">
                    <input type="submit" value="Đăng nhập">
                </td>
            </tr>
        </table>
    </form>
</div>

</body>
</html>
```

#### `Login/doLogin.jsp`
*Controller xử lý đăng nhập và phân quyền*

```html
<%--
  Created by IntelliJ IDEA.
  User: Admin
  Date: 13/11/2026
  Time: 11:25 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" import="java.util.ArrayList,dao.*,model.*"%>
<% String username = (String) request.getParameter("username");
String password = (String) request.getParameter("password");
Employee2 employee2 = new Employee2();
employee2.setUsername(username);
employee2.setPassword(password);
Employee2DAO dao = new Employee2DAO();
boolean isValid = dao.CheckLogin(employee2);
boolean isManager = employee2.getPosition() != null && 
    (employee2.getPosition().equalsIgnoreCase("Manager") || 
     employee2.getPosition().equalsIgnoreCase("Quản lý") || 
     employee2.getPosition().equalsIgnoreCase("Quan ly"));

if (isValid && isManager) {
    // Lưu thông tin người dùng vào session
    request.getSession().setAttribute("username", username);
    request.getSession().setAttribute("user", employee2);
    // Chuyển hướng đến trang chính của ứng dụng
    response.sendRedirect(request.getContextPath() + "/Manager/ViewHome2.jsp");
} else {
    // Nếu đăng nhập thất bại, chuyển hướng trở lại trang đăng nhập với thông báo lỗi
    response.sendRedirect("login.jsp?err=fail");
}
%>
```

### 6.4. Phân Hệ Quản Lý (Manager Module)
Bao gồm quy trình xem báo cáo quản lý:
1. `ViewHome2.jsp`: Trang chủ dành cho Quản lý sau khi đăng nhập thành công.
2. `ViewReportMenu2.jsp`: Menu lựa chọn loại báo cáo (Báo cáo Nhà cung cấp).
3. `ViewSupplierStatistics2.jsp`: Form lọc khoảng ngày (startDate - endDate) và bảng thống kê tổng tiền nhập hàng của từng nhà cung cấp.
4. `ViewSupplierImportHistory2.jsp`: Xem lịch sử các hóa đơn nhập hàng của một nhà cung cấp cụ thể trong khoảng ngày đã chọn.
5. `ViewImportReceiptDetail2.jsp`: Xem chi tiết các phụ tùng, số lượng nhập, đơn giá và thành tiền của một hóa đơn nhập cụ thể.

#### `Manager/ViewHome2.jsp`
*Trang chủ quản lý*

```html
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Trang chủ - GaraMan</title>
    <style>
        body { font-family: Arial, sans-serif; text-align: center; margin-top: 100px; background-color: #f8f9fa; }
        h1 { color: #002B66; font-size: 36px; margin-bottom: 40px; }
        .btn-main {
            background-color: #002B66; color: white; border: none; padding: 15px 40px;
            font-size: 18px; font-weight: bold; cursor: pointer; border-radius: 4px; text-decoration: none;
        }
        .btn-main:hover { background-color: #001f4d; }
    </style>
</head>
<body>
<h1>TRANG CHỦ</h1>
<a href="ViewReportMenu2.jsp" class="btn-main">Xem báo cáo</a>
</body>
</html>
```

#### `Manager/ViewReportMenu2.jsp`
*Menu danh mục báo cáo*

```html
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Xem Báo Cáo - GaraMan</title>
    <style>
        body { font-family: Arial, sans-serif; text-align: center; margin-top: 80px; background-color: #f8f9fa; }
        h1 { color: #002B66; font-size: 32px; margin-bottom: 40px; }
        .btn-group { display: flex; flex-direction: column; align-items: center; gap: 15px; }
        .btn-primary {
            background-color: #002B66; color: white; border: none; padding: 12px 30px;
            font-size: 16px; font-weight: bold; width: 200px; text-decoration: none; border-radius: 4px;
        }
        .btn-secondary {
            background-color: #5B9BD5; color: white; border: none; padding: 12px 30px;
            font-size: 16px; font-weight: bold; width: 200px; text-decoration: none; border-radius: 4px;
        }
    </style>
</head>
<body>
<h1>XEM BÁO CÁO</h1>
<div class="btn-group">
    <a href="ViewSupplierStatistics2.jsp" class="btn-primary">Nhà cung cấp</a>
    <a href="ViewHome2.jsp" class="btn-secondary">Quay lại</a>
</div>
</body>
</html>
```

#### `Manager/ViewSupplierStatistics2.jsp`
*Báo cáo thống kê nhà cung cấp theo doanh thu*

```html
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.SupplierStatistics2DAO, model.SupplierStatistics2, java.util.List, java.time.LocalDate, java.util.ArrayList" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%
    String startDateStr = request.getParameter("startDate");
    String endDateStr = request.getParameter("endDate");
    if (startDateStr == null) startDateStr = "";
    if (endDateStr == null) endDateStr = "";




    List<SupplierStatistics2> listStats = new java.util.ArrayList<>();
       int totalCountAll = 0;
    int totalQuantityAll = 0;
    double totalValueAll = 0;
    String errorMessage = null;
    boolean searched = !startDateStr.trim().isEmpty() && !endDateStr.trim().isEmpty();
    if (searched) {
        try {
            LocalDate startDate = LocalDate.parse(startDateStr.trim());
            LocalDate endDate = LocalDate.parse(endDateStr.trim());

            if (endDate.isBefore(startDate)) {
                errorMessage = "Ngày kết thúc phải sau hoặc bằng ngày bắt đầu.";
            } else {
                SupplierStatistics2DAO dao = new SupplierStatistics2DAO();
                listStats = dao.getSupplierImportStatistics(startDate, endDate);

                for (SupplierStatistics2 s : listStats) {
                    totalCountAll += s.getTotalImportReceipts();
                    totalQuantityAll += s.getTotalImportQuantity();
                    totalValueAll += s.getTotalImportValue();
                }
            }
        } catch (java.time.format.DateTimeParseException e) {
            errorMessage = "Ngày không hợp lệ.";
            searched = false;
        }
    }

    request.setAttribute("listStats", listStats);
    request.setAttribute("startDate", startDateStr);
    request.setAttribute("endDate", endDateStr);
    request.setAttribute("totalCountAll", totalCountAll);
    request.setAttribute("totalQuantityAll", totalQuantityAll);
    request.setAttribute("totalValueAll", totalValueAll);
    request.setAttribute("errorMessage", errorMessage);
    request.setAttribute("searched", searched);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Thống kê nhà cung cấp theo lượng hàng nhập</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px 40px; color: #333; }
        h2 { color: #002B66; text-align: center; text-transform: uppercase; margin-bottom: 25px; }
        .filter-box { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; }
        .filter-inputs { font-weight: bold; color: #002B66; }
        .filter-inputs input[type="date"] { padding: 5px; font-size: 14px; margin: 0 10px; }
        .action-btns { display: flex; flex-direction: column; gap: 8px; }
        .btn-action { background-color: #5B9BD5; color: white; border: none; padding: 8px 20px; font-weight: bold; text-decoration: none; border-radius: 3px; text-align: center; }
        .btn-submit { background-color: #2F5597; color: white; border: none; padding: 8px 20px; font-weight: bold; cursor: pointer; border-radius: 3px; }
        table { width: 100%; border-collapse: collapse; margin-top: 10px; }
        th { background-color: #002B66; color: white; padding: 10px; border: 1px solid #ccc; font-size: 14px; }
        td { padding: 10px; border: 1px solid #ccc; text-align: center; font-size: 14px; }
        tr:nth-child(even) { background-color: #f2f2f2; }
        .total-row { font-weight: bold; background-color: #e6f0ff !important; }
        a.link-detail { color: #002B66; text-decoration: underline; font-weight: bold; }
        td.num { text-align: right; padding-right: 20px; }
    </style>
</head>

<body>
<h2>THỐNG KÊ NHÀ CUNG CẤP THEO LƯỢNG HÀNG NHẬP</h2>
<c:if test="${not empty errorMessage}">
    <p style="color: red; font-weight: bold;">${errorMessage}</p>
</c:if>
<form method="GET" action="ViewSupplierStatistics2.jsp">
    <div class="filter-box">
        <div class="filter-inputs">
            <span>CHỌN KHOẢNG THỜI GIAN TRA CỨU</span><br><br>
            Từ ngày (*): <input type="date" id="startDate" name="startDate" value="${startDate}" required>
            Đến ngày (*): <input type="date" id="endDate" name="endDate" value="${endDate}" min="${startDate}" required>
        </div>
        <div class="action-btns">
            <a href="ViewReportMenu2.jsp" class="btn-action">Quay lại</a>
            <button type="submit" class="btn-submit">Xem thống kê</button>
        </div>
    </div>
</form>

<table>
    <thead>
    <tr>
        <th>STT</th>
        <th>Mã NCC</th>
        <th>Tên nhà cung cấp</th>
        <th>Số lượt nhập</th>
        <th>Tổng SL phụ tùng</th>
        <th>Tổng tiền nhập (VNĐ)</th>
        <th>Thao tác</th>
    </tr>
    </thead>
    <tbody>
    <c:choose>
        <c:when test="${not searched}">
            <tr><td colspan="7">Vui lòng chọn khoảng thời gian rồi bấm "Xem thống kê".</td></tr>
        </c:when>
        <c:otherwise>
            <c:forEach var="stat" items="${listStats}" varStatus="loop">
                <tr>
                    <td>${loop.index + 1}</td>
                    <td>NCC<fmt:formatNumber value="${stat.id}" pattern="000000"/></td>
                    <td style="text-align: left;">${stat.supplierName}</td>
                    <td  class="num"> ${stat.totalImportReceipts}</td>
                    <td  class="num">${stat.totalImportQuantity}</td>
                    <td class="num"><fmt:formatNumber value="${stat.totalImportValue}" type="number" groupingUsed="true"/></td>
                    <td>
                        <a class="link-detail" href="ViewSupplierImportHistory2.jsp?idSupplier=${stat.id}&startDate=${startDate}&endDate=${endDate}">Xem chi tiết</a>
                    </td>
                </tr>
            </c:forEach>

            <c:if test="${empty listStats}">
                <tr><td colspan="7">Không có dữ liệu trong khoảng thời gian này.</td></tr>
            </c:if>

            <tr class="total-row">
                <td colspan="3" style="text-align: left; font-weight: bold;">TỔNG CỘNG</td>
                <td  class="num">${totalCountAll}</td>
                <td  class="num">${totalQuantityAll}</td>
                <td class="num"><fmt:formatNumber value="${totalValueAll}" type="number" groupingUsed="true"/></td>
                <td></td>
            </tr>
        </c:otherwise>
    </c:choose>
    </tbody>
</table>
<script>
    var startInput = document.getElementById('startDate');
    var endInput = document.getElementById('endDate');
    startInput.addEventListener('change', function () {
        endInput.min = startInput.value;
        if (endInput.value && startInput.value && endInput.value < startInput.value) {
            endInput.value = startInput.value;
        }
    });
</script>
</body>
</html>
```

#### `Manager/ViewSupplierImportHistory2.jsp`
*Lịch sử các lần nhập hàng của nhà cung cấp*

```html
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.Supplier2DAO, dao.ImportReceipt2DAO, model.Supplier2, model.ImportReceipt2, java.util.List, java.time.LocalDate, java.time.format.DateTimeFormatter" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%
    int idSupplier = Integer.parseInt(request.getParameter("idSupplier"));
    String startDateStr = request.getParameter("startDate");
    String endDateStr = request.getParameter("endDate");

    LocalDate startDate = LocalDate.parse(startDateStr);
    LocalDate endDate = LocalDate.parse(endDateStr);

    Supplier2DAO supplierDAO = new Supplier2DAO();
    Supplier2 supplier = supplierDAO.getSupplier(idSupplier);

    ImportReceipt2DAO receiptDAO = new ImportReceipt2DAO();
    List<ImportReceipt2> listReceipts = receiptDAO.getImportReceiptsBySupplier(idSupplier, startDate, endDate);

    double grandTotalValue = 0;
    int grandTotalQty = 0;
    for (ImportReceipt2 r : listReceipts) {
        grandTotalValue += r.getTotalImportAmount();
        grandTotalQty += r.getTotalQuantity();
    }

    // Đổi định dạng hiển thị khoảng thời gian dd/MM/yyyy
    DateTimeFormatter dtf = DateTimeFormatter.ofPattern("dd/MM/yyyy");
    String displayDateRange = startDate.format(dtf) + " – " + endDate.format(dtf);

    request.setAttribute("supplier", supplier);
    request.setAttribute("listReceipts", listReceipts);
    request.setAttribute("displayDateRange", displayDateRange);
    request.setAttribute("startDate", startDateStr);
    request.setAttribute("endDate", endDateStr);
    request.setAttribute("grandTotalValue", grandTotalValue);
    request.setAttribute("grandTotalQty", grandTotalQty);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Chi tiết lịch sử nhập hàng theo nhà cung cấp</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px 40px; color: #333; }
        h2 { color: #002B66; text-align: center; text-transform: uppercase; margin-bottom: 20px; }
        .header-section { display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 20px; }
        .info-box p { margin: 5px 0; font-size: 14px; }
        .info-box strong { color: #002B66; }
        .btn-back { background-color: #5B9BD5; color: white; border: none; padding: 8px 25px; font-weight: bold; text-decoration: none; border-radius: 3px; }
        table { width: 100%; border-collapse: collapse; margin-top: 10px; }
        th { background-color: #002B66; color: white; padding: 10px; border: 1px solid #ccc; font-size: 14px; }
        td { padding: 10px; border: 1px solid #ccc; text-align: center; font-size: 14px; }
        tr:nth-child(even) { background-color: #f2f2f2; }
        .total-row { font-weight: bold; background-color: #e6f0ff !important; }
        a.link-detail { color: #002B66; text-decoration: underline; font-weight: bold; }
    </style>
</head>
<body>
<h2>CHI TIẾT LỊCH SỬ NHẬP HÀNG THEO NHÀ CUNG CẤP</h2>

<div class="header-section">
    <div class="info-box">
        <p><strong>THÔNG TIN NHÀ CUNG CẤP:</strong></p>
        <p><strong>Mã nhà cung cấp:</strong> NCC<fmt:formatNumber value="${supplier.id}" pattern="000000"/></p>
        <p><strong>Khoảng thời gian:</strong> ${displayDateRange}</p>
        <p><strong>Tên nhà cung cấp:</strong> ${supplier.supplierName}</p>
    </div>
    <div>
        <a href="ViewSupplierStatistics2.jsp?startDate=${startDate}&endDate=${endDate}" class="btn-back">Quay lại</a>
    </div>
</div>

<table>
    <thead>
    <tr>
        <th>STT</th>
        <th>Mã phiếu nhập</th>
        <th>Ngày giờ nhập kho</th>
        <th>Mã NV kho</th>
        <th>Tổng SL nhập</th>
        <th>Tổng tiền(VNĐ)</th>
        <th>Thao tác</th>
    </tr>
    </thead>
    <tbody>
    <c:set var="totalQty" value="0" />
    <c:forEach var="receipt" items="${listReceipts}" varStatus="loop">
        <tr>
            <td>${loop.index + 1}</td>
            <td>PN<fmt:formatNumber value="${receipt.id}" pattern="000000"/></td>
            <td><fmt:parseDate value="${receipt.importDateTime}" pattern="yyyy-MM-dd'T'HH:mm" var="pDate" /><fmt:formatDate value="${pDate}" pattern="dd/MM/yyyy HH:mm:ss" /></td>
            <td>NV<fmt:formatNumber value="${receipt.warehouseStaff.id}" pattern="000000"/></td>
            <td style="text-align: right;" >${receipt.totalQuantity}</td>
            <td style="text-align: right;"><fmt:formatNumber value="${receipt.totalImportAmount}" type="number" groupingUsed="true"/></td>
            <td>
                <a class="link-detail" href="ViewImportReceiptDetail2.jsp?idReceipt=${receipt.id}&idSupplier=${supplier.id}&startDate=${startDate}&endDate=${endDate}">Xem hóa đơn</a>
            </td>
        </tr>
    </c:forEach>
    <tr class="total-row">
        <td colspan="4" style="text-align: left;">Tổng cộng</td>
        <td style="text-align: right;" >${grandTotalQty}</td>
        <td style="text-align: right;"><fmt:formatNumber value="${grandTotalValue}" type="number" groupingUsed="true"/></td>
        <td></td>
    </tr>
    </tbody>
</table>
</body>
</html>
```

#### `Manager/ViewImportReceiptDetail2.jsp`
*Chi tiết hóa đơn nhập hàng*

```html
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.ImportReceipt2DAO, dao.ImportReceiptDetai2DAO, model.ImportReceipt2, model.ImportReceiptDetail2, java.util.List, java.time.format.DateTimeFormatter" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%
    int idReceipt = Integer.parseInt(request.getParameter("idReceipt"));
    int idSupplier = Integer.parseInt(request.getParameter("idSupplier"));
    String startDateStr = request.getParameter("startDate");
    String endDateStr = request.getParameter("endDate");

    ImportReceipt2DAO receiptDAO = new ImportReceipt2DAO();
    ImportReceipt2 receipt = receiptDAO.getImportReceipt(idReceipt);

    ImportReceiptDetai2DAO detailDAO = new ImportReceiptDetai2DAO();
    List<ImportReceiptDetail2> listDetails = detailDAO.getImportReceiptDetail(idReceipt);

    int totalQuantity = 0;
    double grandTotal = 0;
    for (ImportReceiptDetail2 d : listDetails) {
        totalQuantity += d.getImportQuantity();
        grandTotal += d.getImportQuantity() * d.getImportUnitPrice();

    }

    DateTimeFormatter dtf = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm:ss");
    String formattedDateTime = receipt.getImportDateTime().format(dtf);
    String receiptCode = "PN" + String.format("%06d", receipt.getId());
    request.setAttribute("receiptCode", receiptCode);

    request.setAttribute("receipt", receipt);
    request.setAttribute("listDetails", listDetails);
    request.setAttribute("formattedDateTime", formattedDateTime);
    request.setAttribute("totalQuantity", totalQuantity);
    request.setAttribute("grandTotal", grandTotal);
    request.setAttribute("idSupplier", idSupplier);
    request.setAttribute("startDate", startDateStr);
    request.setAttribute("endDate", endDateStr);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Hóa đơn nhập kho chi tiết</title>
    <style>
        /*<!-- padding: cach ở strong */
        /*margin: cách ở người */
        /*color: màu chữ */
        /*background-color: màu nền */
        /*justify-content: space-between  : để căn chỉnh giữa
        */

        body { font-family: Arial, sans-serif; margin: 20px 40px; color: #333; }
        h2 { color: #002B66; text-align: center; text-transform: uppercase; margin-bottom: 25px; }
        .invoice-info { display: flex; justify-content: space-between; gap: 20px; margin-bottom: 20px; clear: both; }
        .info-box { width: 50%; }
        .info-box h3 { margin: 0 0 8px 0; font-size: 15px; color: #002B66; text-transform: uppercase; }
        .info-table { width: 100%; border-collapse: collapse; border: none; }
        .info-table th { background-color: #FFF; color: #002B66; padding: 2px 10px 2px 0; font-size: 14px; text-align: left; width: 38%; border: none; line-height: 1.4; }
        .info-table td { padding: 2px 0; font-size: 14px; text-align: left; background-color: #fff; border: none; line-height: 1.4; }
        .info-table tr:nth-child(even) { background-color: transparent; }
        .btn-back { background-color: #5B9BD5; color: white; border: none; padding: 8px 25px; font-weight: bold; text-decoration: none; border-radius: 3px; float: right; margin-bottom: 15px; }
        table { width: 100%; border-collapse: collapse; clear: both; }
        th { background-color: #002B66; color: white; padding: 10px; border: 1px solid #ccc; font-size: 14px; }
        td { padding: 10px; border: 1px solid #ccc; text-align: center; font-size: 14px; }
        tr:nth-child(even) { background-color: #f2f2f2; }
        .total-row { font-weight: bold; background-color: #e6f0ff !important; }
    </style>
</head>
<body>
<h2>HÓA ĐƠN NHẬP KHO CHI TIẾT</h2>

<a href="ViewSupplierImportHistory2.jsp?idSupplier=${idSupplier}&startDate=${startDate}&endDate=${endDate}" class="btn-back">Quay lại</a>

<div class="invoice-info">
    <!-- Bảng thông tin nhà cung cấp -->
    <div class="info-box">
        <h3>Thông tin nhà cung cấp</h3>
        <table class="info-table">
            <tr>
                <th>Mã nhà cung cấp</th>
                <td>NCC<fmt:formatNumber value="${receipt.supplier.id}" pattern="000000"/></td>
            </tr>
            <tr>
                <th>Tên nhà cung cấp</th>
                <td>${receipt.supplier.supplierName}</td>
            </tr>
            <tr>
                <th>Địa chỉ</th>
                <td>${receipt.supplier.address}</td>
            </tr>
            <tr>
                <th>Mã số thuế</th>
                <td>${receipt.supplier.taxCode}</td>
            </tr>
            <tr>
                <th>Số điện thoại</th>
                <td>${receipt.supplier.phoneNumber}</td>
            </tr>
        </table>
    </div>

    <!-- Bảng thông tin phiếu nhập -->
    <div class="info-box">
        <h3>Thông tin phiếu nhập</h3>
        <table class="info-table">
            <tr>
                <th>Mã phiếu nhập</th>
                <td>${receiptCode}</td>
            </tr>
            <tr>
                <th>Thời gian nhập kho</th>
                <td>${formattedDateTime}</td>
            </tr>
            <tr>
                <th>Nhân viên nhập kho</th>
                <td>${receipt.warehouseStaff.fullName} (NV<fmt:formatNumber value="${receipt.warehouseStaff.id}" pattern="000000"/>)</td>
            </tr>
        </table>
    </div>
</div>

<table>
    <thead>
    <tr>
        <th>STT</th>
        <th>Mã phụ tùng</th>
        <th>Tên phụ tùng</th>
        <th>Đơn vị tính</th>
        <th>SL nhập</th>
        <th>Đơn giá nhập (VNĐ)</th>
        <th>Thành tiền (VNĐ)</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach var="detail" items="${listDetails}" varStatus="loop">
        <tr>
            <td>${loop.index + 1}</td>
            <td>PT<fmt:formatNumber value="${detail.sparePart.id}" pattern="0000000"/></td>
            <td style="text-align: left;">${detail.sparePart.partName}</td>
            <td>${detail.sparePart.unit}</td>
            <td>${detail.importQuantity}</td>
            <td style="text-align: right;"><fmt:formatNumber value="${detail.importUnitPrice}" type="number" groupingUsed="true"/></td>
            <td style="text-align: right;"><fmt:formatNumber value="${detail.importQuantity * detail.importUnitPrice}" type="number" groupingUsed="true"/></td>      </tr>
    </c:forEach>
    <tr class="total-row">
        <td colspan="4" style="text-align: left;">TỔNG CỘNG</td>
        <td>${totalQuantity}</td>
        <td></td>
        <td style="text-align: right;"><fmt:formatNumber value="${grandTotal}" type="number" groupingUsed="true"/></td>
    </tr>
    </tbody>
</table>
</body>
</html>
```
