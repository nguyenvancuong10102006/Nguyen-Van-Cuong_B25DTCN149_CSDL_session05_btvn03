-- dữ liệu dâudf vào min_trust_score được lưu trong cấu hình là con số nằm trong lệnh WHERE SAO DẤU >=
-- restaurant_location DÙNG ĐỂ tính toán giá trị tọa độ khoảng cách cột distance_km

-- CHECK NULL kiểm tra khi dữ liệu đầu vào bị trống gắn giá trị mặc định vào để ko bị null
-- Chặn số âm: để chặn số k bị âm cần sd câu lệnh if(min_trust_scỏe < 0) nóa sẽ báo lỗi khi giá trị bé hơn 1
-- Kiểm tra dữ liệu đảm bảo tham số là số nguyên, thực để tránh lỗi, lỗi cú pháp 

CREATE DATABASE IF NOT EXISTS cuongCa_db;
USE cuongCa_db;

DROP TABLE IF EXISTS Drivers;

CREATE TABLE Drivers (
    driver_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    status VARCHAR(20),
    trust_score INT,
    distance_km DECIMAL(4,2)
);

INSERT INTO Drivers (driver_id, full_name, status, trust_score, distance_km) VALUES 
(1, 'Tài xế Cường', 'AVAILABLE', 85, 1.5),
(2, 'Tài xế Nam', 'BUSY', 95, 0.5),
(3, 'Tài xế Sơn', 'AVAILABLE', 90, 1.5),
(4, 'Tài xế Lâm', 'AVAILABLE', 75, 0.8),
(5, 'Tài xế Hô', 'AVAILABLE', 99, 2.0);

SELECT * FROM Drivers
WHERE status = 'AVAILABLE' AND trust_score >= 80
ORDER BY distance_km ASC, trust_score DESC;