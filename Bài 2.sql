use RikkeiClinicDB;

DELIMITER //
CREATE PROCEDURE AddInventory(IN p_item_id INT , IN p_quantity INT)
BEGIN
	IF p_quantity > 0 THEN
		UPDATE Inventory
		SET stock_quantity = stock_quantity + p_quantity
		WHERE item_id = p_item_id;
	END IF;
END //
DELIMITER ;

CALL AddInventory(10, 500);

-- kiểm thử lại bảng hàng trong kho
SELECT * FROM Inventory;

-- câu 2 
-- ta cần thêm điều kiện IF để cho số lượng hàng khi thêm vào phải lớn hơn 0 thì mới được phép thêm 
-- còn không thì không làm gì hết 
-- Nếu thiếu điều kiện IF đó thì không có rào chắn nào khi ta nhập thêm số lượng vào nó sẽ thêm không cần biết là số nào
-- kể cả số âm từ đó hàng trong kho sẽ bị trừ , thất thoát chỉ vì người dùng không may nhập sai từ 500 thành -500 
