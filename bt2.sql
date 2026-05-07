CREATE DATABASE RikkeiClinicDB;
USE RikkeiClinicDB;

-- TẠO BẢNG INVENTORY

CREATE TABLE Inventory (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(100) NOT NULL,
    stock_quantity INT NOT NULL
);

-- DỮ LIỆU MẪU
INSERT INTO Inventory (
    item_id,
    item_name,
    stock_quantity
)
VALUES
(10, 'Medical Mask', 1000),
(11, 'Syringe', 500),
(12, 'Gloves', 800);

-- XEM DỮ LIỆU BAN ĐẦU

SELECT * FROM Inventory;

-- PROCEDURE CŨ GÂY LỖI
DELIMITER //

CREATE PROCEDURE AddInventory(
    IN p_item_id INT,
    IN p_quantity INT
)
BEGIN

    UPDATE Inventory
    SET stock_quantity = stock_quantity + p_quantity
    WHERE item_id = p_item_id;

END //

DELIMITER ;

-- PHẦN A : TÁI HIỆN LỖI

-- Nhân viên nhập nhầm số âm
CALL AddInventory(10, -500);

-- GIẢI THÍCH

-- Procedure cũ không kiểm tra dữ liệu đầu vào.
-- Khi truyền -500:
-- stock_quantity = stock_quantity + (-500)
-- sẽ làm tồn kho bị trừ đi 500 sản phẩm.

-- XEM KẾT QUẢ SAU KHI PHÁT SINH LỖI

SELECT * FROM Inventory;

-- XÓA PROCEDURE CŨ

DROP PROCEDURE IF EXISTS AddInventory;

-- TẠO PROCEDURE MỚI ĐÃ SỬA LỖI
DELIMITER //

CREATE PROCEDURE AddInventory(
    IN p_item_id INT,
    IN p_quantity INT
)
BEGIN

    -- Kiểm tra dữ liệu hợp lệ
    IF p_quantity <= 0 THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Quantity must be greater than 0';

    ELSE

        -- Nếu hợp lệ mới cho cộng kho
        UPDATE Inventory
        SET stock_quantity = stock_quantity + p_quantity
        WHERE item_id = p_item_id;

    END IF;

END //

DELIMITER ;

-- KIỂM THỬ PROCEDURE MỚI

-- 1. Nhập kho hợp lệ
CALL AddInventory(10, 200);

-- 2. Nhập số âm -> Báo lỗi
CALL AddInventory(10, -500);

-- 3. Nhập số 0 -> Báo lỗi
CALL AddInventory(10, 0);

-- XEM KẾT QUẢ CUỐI CÙNG
SELECT * FROM Inventory;