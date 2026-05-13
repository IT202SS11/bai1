-- Phần A: Tái hiện lỗi
CALL CancelAppointment(123);
-- Phần B1: Xóa thủ tục cũ
DROP PROCEDURE IF EXISTS CancelAppointment;

-- Phần B2: Tạo lại thủ tục đã sửa logic
DELIMITER //

CREATE PROCEDURE CancelAppointment(IN p_appointment_id INT)
BEGIN
    DECLARE v_status VARCHAR(20);

    SELECT status
    INTO v_status
    FROM Appointments
    WHERE appointment_id = p_appointment_id;

    IF v_status IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Khong tim thay lich kham.';
    ELSEIF v_status <> 'Pending' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Chi duoc huy lich kham o trang thai Pending.';
    ELSE
        UPDATE Appointments
        SET status = 'Cancelled'
        WHERE appointment_id = p_appointment_id;
    END IF;
END//

DELIMITER ;