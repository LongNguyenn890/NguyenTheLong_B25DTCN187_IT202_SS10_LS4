CREATE DATABASE pharmacy;
USE pharmacy;

CREATE TABLE Pharmacy_Inventory (
    Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,
    Drug_Name VARCHAR(255),
    Batch_Number VARCHAR(50),
    Expiry_Date DATE,
    Quantity INT
);

INSERT INTO Pharmacy_Inventory 
(Drug_Name, Batch_Number, Expiry_Date, Quantity)
VALUES
('Paracetamol', 'B001', '2026-05-10', 100),
('Amoxicillin', 'B002', '2025-11-15', 50),
('Vitamin C', 'B003', '2027-01-20', 200),
('Paracetamol Extra', 'B004', '2026-08-01', 80),
('Ibuprofen', 'B005', '2025-09-09', 60);

create index idx_drug_name 
on Pharmacy_Inventory(drug_name);

create index idx_Expiry_Date
on Pharmacy_Inventory(Expiry_Date);

create index idx_drug_expiry
on Pharmacy_Inventory(Drug_Name, Expiry_Date);

explain 
select *
from Pharmacy_Inventory
where Drug_Name = 'Vitamin C' and Expiry_Date = '2027-01-20';

-- hiện tượng Index bị "vô hiệu hóa" khi sử dụng LIKE '%keyword%' vì 
-- khi có % ở đầu chuỗi làm cho mySQL không xác định được điểm bắt đầu để tìm kiếm trong index do đó phải quét toàn bộ bảng
-- Cách khắc phục là: bỏ dấu % ở đầu chuỗi đi (LIKE 'keyword%')

