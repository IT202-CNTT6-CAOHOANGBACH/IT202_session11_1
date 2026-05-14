-- Phần A: Tái hiện lỗi hệ thống
CALL CancelAppointment(1);

-- Phần B: Sửa chữa mã nguồn
DROP PROCEDURE IF EXISTS CancelAppointment;

DELIMITER //

CREATE PROCEDURE CancelAppointment(IN p_appointment_id INT)
BEGIN
    UPDATE Appointments
    SET status = 'Cancelled'
    WHERE appointment_id = p_appointment_id
      AND status = 'Pending';
END //

DELIMITER ;
