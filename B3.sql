CREATE DATABASE homework2_ss14;
USE homework2_ss14;

-- PHẦN 1: KHỞI TẠO CẤU TRÚC BẢNG 

-- 1. Bảng Bệnh nhân (Patients)
CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL,
    date_of_birth DATE
);

-- 2. Bảng Nhân sự / Bác sĩ (Employees)
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    position VARCHAR(50) NOT NULL,
    salary DECIMAL(18,2) NOT NULL
);

-- 3. Bảng Khoa (Departments)
CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL
);

-- 4. Bảng Giường bệnh (Beds)
CREATE TABLE Beds (
    bed_id INT PRIMARY KEY,
    dept_id INT NOT NULL,
    patient_id INT DEFAULT NULL, -- NULL nghĩa là giường trống
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

-- 5. Bảng Lịch khám (Appointments)
CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATETIME NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Pending', -- 'Pending', 'Completed', 'Cancelled'
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Employees(employee_id)
);

-- 6. Bảng Kho Vật tư Y tế (Inventory)
CREATE TABLE Inventory (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(100) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0
);

-- 7. Bảng Kho Thuốc (Medicines)
CREATE TABLE Medicines (
    medicine_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(18,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0
);

-- 8. Bảng Công nợ Bệnh nhân (Patient_Invoices)
CREATE TABLE Patient_Invoices (
    patient_id INT PRIMARY KEY,
    total_due DECIMAL(18,2) NOT NULL DEFAULT 0,
    last_updated DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

-- 9. Bảng Sản phẩm (Products)
CREATE TABLE Products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    price DECIMAL(18,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0
);

-- 10. Bảng Dịch vụ khám (Services) 
CREATE TABLE Services (
    service_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(18,2) NOT NULL
);

-- 11. Bảng Ví điện tử (Wallets) 
CREATE TABLE Wallets (
    patient_id INT PRIMARY KEY,
    balance DECIMAL(18,2) NOT NULL DEFAULT 0,
    status VARCHAR(20) NOT NULL DEFAULT 'Active', -- 'Active', 'Inactive'
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

-- 12. Bảng Lịch sử sử dụng dịch vụ (Service_Usages) 
CREATE TABLE Service_Usages (
    usage_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    service_id INT NOT NULL,
    actual_price DECIMAL(18,2) DEFAULT 0,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (service_id) REFERENCES Services(service_id)
);

-- PHẦN 2: CHÈN DỮ LIỆU MẪU (TEST CASES)
-- Chèn Bệnh nhân
INSERT INTO Patients (patient_id, full_name, phone, date_of_birth) VALUES
(1, 'Nguyen Van An', '0901111222', '1990-05-15'),
(2, 'Tran Thi Binh', '0912222333', '1985-08-20'),
(3, 'Le Hoang Cuong', '0923333444', '2000-12-01');

-- Chèn Nhân sự 
INSERT INTO Employees (employee_id, full_name, position, salary) VALUES
(101, 'Dr. Hoang Minh', 'Doctor', 20000.00),
(102, 'Dr. Lan Anh', 'Doctor', 25000.00),
(103, 'Nurse Thu Ha', 'Nurse', 12000.00);

-- Chèn Khoa
INSERT INTO Departments (dept_id, dept_name) VALUES
(1, 'Khoa Ngoai'),
(2, 'Khoa Noi'),
(3, 'Khoa ICU');

-- Chèn Giường bệnh
INSERT INTO Beds (bed_id, dept_id, patient_id) VALUES
(101, 1, 1),    -- Bệnh nhân 1 đang nằm giường 101 Khoa Ngoại
(201, 2, NULL), -- Giường 201 Khoa Nội đang trống
(301, 3, 2);    -- Bệnh nhân 2 đang nằm ICU

-- Chèn Lịch khám 
INSERT INTO Appointments (appointment_id, patient_id, doctor_id, appointment_date, status) VALUES
(104, 1, 101, '2026-06-10 08:30:00', 'Pending'),
(105, 2, 102, '2026-05-01 09:00:00', 'Completed'),
(106, 3, 101, '2026-05-02 10:00:00', 'Cancelled');

-- Chèn Vật tư 
INSERT INTO Inventory (item_id, item_name, stock_quantity) VALUES
(10, 'Khau trang y te N95', 1000),
(11, 'Gang tay vo trung', 500),
(12, 'Dung dich sat khuan', 200);

-- Chèn Thuốc
INSERT INTO Medicines (medicine_id, name, price, stock) VALUES
(1, 'Amoxicillin 500mg', 15000, 100),  -- Tồn kho nhiều
(2, 'Panadol Extra', 5000, 5);         -- Tồn kho ít

-- Chèn Công nợ Bệnh nhân
INSERT INTO Patient_Invoices (patient_id, total_due) VALUES
(1, 1500000.00), -- Đã sửa: Nợ 1.5tr để test bài Giải phóng giường bệnh
(2, 0),
(3, 0);

-- Chèn Sản phẩm E-commerce 
INSERT INTO Products (name, price, stock) VALUES
('May do huyet ap Omron', 850000.00, 20),
('May do duong huyet', 450000.00, 15);

-- Chèn Dịch vụ
INSERT INTO Services (service_id, name, price) VALUES
(1, 'Sieu am o bung', 200000.00),
(2, 'Xet nghiem mau', 150000.00),
(3, 'Chup X-Quang', 250000.00);

-- Chèn Ví điện tử
INSERT INTO Wallets (patient_id, balance, status) VALUES
(1, 500000.00, 'Active'),    -- Test Case 1: Đủ tiền thanh toán
(2, 50000.00, 'Active'),     -- Test Case 3: Cháy ví (Chỉ có 50k, không đủ khám 200k)
(3, 1000000.00, 'Inactive'); -- Test Case 2: Nhiều tiền nhưng thẻ bị khóa

-- Tham số đầu vào (IN): 

-- p_patient_id: Mã bệnh nhân nhận thuốc.

-- p_medicine_id: Mã thuốc được cấp phát.

-- p_quantity: Số lượng thuốc yêu cầu cấp phát.

-- Tham số đầu ra (OUT):

-- p_status_message: Thông báo kết quả.

-- GIẢI PHÁP: sử dụng Stored Procedure bao bọc trong một Transaction.

-- Các bước thực hiện trong Procedure:
-- Khai báo biến cục bộ: Biến lưu số lượng tồn kho hiện tại (v_stock) và đơn giá thuốc (v_price).

-- Bắt đầu Giao dịch: Đảm bảo tính an toàn dữ liệu.

-- Kiểm tra tồn kho và lấy giá thuốc: Sử dụng SELECT FOR UPDATE để khóa dòng dữ liệu thuốc, tránh xung đột dữ liệu khi nhiều người cùng thao tác một lúc.

-- Kiểm tra điều kiện:

-- Nếu thuốc không tồn tại hoặc v_stock < p_quantity: Set thông báo lỗi và gọi ROLLBACK.

-- Nếu thỏa mãn: Tiếp tục bước tiếp theo.

-- Cập nhật Kho thuốc: Trừ số lượng tồn kho trong bảng Medicines.

-- Cập nhật Công nợ: Tính số tiền (p_quantity * v_price) và cộng dồn vào total_due của bệnh nhân trong bảng Patient_Invoices.

-- Xác nhận Giao dịch (COMMIT): Lưu vĩnh viễn các thay đổi và trả về thông báo "Đã cấp phát thành công".

DELIMITER //

CREATE PROCEDURE sp_IssueMedicine (
    IN p_patient_id INT,
    IN p_medicine_id INT,
    IN p_quantity INT,
    OUT p_status_message VARCHAR(255)
)
BEGIN
    -- Khai báo các biến cục bộ
    DECLARE v_stock INT;
    DECLARE v_price DECIMAL(18,2);
    
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SET p_status_message = 'Lỗi: Hệ thống gặp sự cố không thể hoàn thành giao dịch.';
    END;

    -- 1. Bắt đầu transaction
    START TRANSACTION;
    
    -- 2. Lấy thông tin tồn kho và đơn giá thuốc (Khóa dòng dữ liệu để đảm bảo chính xác)
    SELECT stock, price INTO v_stock, v_price 
    FROM Medicines 
    WHERE medicine_id = p_medicine_id
    FOR UPDATE;
    
    -- 3. Kiểm tra tính hợp lệ của dữ liệu đầu vào
    IF v_stock IS NULL THEN
        ROLLBACK;
        SET p_status_message = 'Lỗi: Mã thuốc không tồn tại trong hệ thống.';
        
    -- Kiểm tra quy tắc nghiệp vụ: Tồn kho thực tế có đủ không
    ELSEIF v_stock < p_quantity THEN
        ROLLBACK;
        SET p_status_message = 'Lỗi: Số lượng tồn kho không đủ';
        
    ELSE
        -- 4. Thực hiện Thao tác 1: Trừ kho thuốc
        UPDATE Medicines 
        SET stock = stock - p_quantity
        WHERE medicine_id = p_medicine_id;
        
        -- 5. Thực hiện Thao tác 2: Cộng dồn công nợ bệnh nhân
        -- Sử dụng INSERT ON DUPLICATE KEY UPDATE phòng trường hợp bệnh nhân chưa có dòng công nợ trước đó
        INSERT INTO Patient_Invoices (patient_id, total_due, last_updated)
        VALUES (p_patient_id, (p_quantity * v_price), NOW())
        ON DUPLICATE KEY UPDATE 
		total_due = total_due + (p_quantity * v_price),
		last_updated = NOW();
            
        -- 6. Xác nhận thành công và COMMIT
        COMMIT;
        SET p_status_message = 'Đã cấp phát thành công';
    END IF;
END //
DELIMITER ;

-- Khai báo biến để nhận thông báo trạng thái
SET @out_message = '';

-- Gọi Procedure cấp phát 3 viên Panadol (ID: 2) cho Bệnh nhân (ID: 1)
CALL sp_IssueMedicine(1, 2, 3, @out_message);

SELECT @out_message AS 'Trạng thái kết quả';

-- Kiểm tra dữ liệu thực tế sau khi chạy thành công
SELECT 'Bảng Thuốc (Giảm từ 5 xuống 2)' AS Tình_Trạng;
SELECT * FROM Medicines WHERE medicine_id = 2;

SELECT 'Bảng Công nợ (Tăng thêm 3 * 5000 = 15,000)' AS Tình_Trạng;
SELECT * FROM Patient_Invoices WHERE patient_id = 1;

