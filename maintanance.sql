USE lab_loan;

CREATE TABLE maintenance (
    id INT AUTO_INCREMENT PRIMARY KEY,
    equipment_id INT NOT NULL,
    maintenance_date DATE NOT NULL,
    notes TEXT,
    cost DECIMAL(8,2) NOT NULL,
    FOREIGN KEY (equipment_id)
        REFERENCES equipment(id)
        ON DELETE RESTRICT
) ENGINE=InnoDB;

INSERT INTO maintenance
(equipment_id, maintenance_date, notes, cost)
VALUES
(1, '2026-12-15', 'Pemeriksaan kabel RJ45', 50.00),
(2, '2026-12-16', 'Pembaikan suis 8 port', 120.00);

-- Paparkan rekod maintenance
SELECT * FROM maintenance;
