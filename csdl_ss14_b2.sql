-- Tính Nguyên tử quy định một giao dịch phải được thực hiện tất cả hoặc không có gì. Ở đây, hệ thống chỉ thực hiện một nửa mà không hoàn tất nửa còn lại, dẫn đến dữ liệu không nhất quán

DELIMITER //
CREATE PROCEDURE TransferBed(
    IN p_new_bed_id INT,
    IN p_patient_id INT
)
BEGIN
    UPDATE Beds 
    SET patient_id = NULL 
    WHERE patient_id = p_patient_id;

    UPDATE Beds 
    SET patient_id = p_patient_id 
    WHERE bed_id = p_new_bed_id;
END //
DELIMITER ;

drop procedure TransferBed;

DELIMITER //
CREATE PROCEDURE TransferBed(
    IN p_old_bed_id INT,
    IN p_new_bed_id INT,
    IN p_patient_id INT
)
BEGIN
    START TRANSACTION;

    UPDATE Beds 
    SET patient_id = NULL 
    WHERE bed_id = p_old_bed_id;

    UPDATE Beds 
    SET patient_id = p_patient_id 
    WHERE bed_id = p_new_bed_id;

    COMMIT;
END //
DELIMITER ;