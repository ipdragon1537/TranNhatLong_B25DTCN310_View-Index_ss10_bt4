CREATE TABLE Pharmacy_Inventory (
Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,
Drug_Name VARCHAR(255),
Batch_Number VARCHAR(50),
Expiry_Date DATE,
Quantity INT

);
INSERT INTO Pharmacy_Inventory (Drug_Name, Batch_Number, Expiry_Date, Quantity) VALUES
('Paracetamol', 'B001', '2026-12-31', 100),
('Paracetamol', 'B002', '2025-06-01', 50),
('Aspirin', 'B003', '2025-09-15', 200),
('Aspirin', 'B004', '2024-12-20', 80),
('Vitamin C', 'B005', '2026-03-10', 150);
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol'
AND Expiry_Date >= CURDATE()
ORDER BY Expiry_Date ASC;
-- Cách 1: 2 Index đơn (không tối ưu)
CREATE INDEX idx_drug_name ON Pharmacy_Inventory(Drug_Name);
CREATE INDEX idx_expiry_date ON Pharmacy_Inventory(Expiry_Date);
-- Cách 2: Composite Index (tối ưu)
CREATE INDEX idx_drug_expiry 
ON Pharmacy_Inventory(Drug_Name, Expiry_Date);
