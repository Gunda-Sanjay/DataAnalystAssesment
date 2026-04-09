CREATE TABLE clinic_sales (
    id INT PRIMARY KEY,
    amount INT,
    sales_channel VARCHAR(50),
    sale_date DATE
);

CREATE TABLE expenses (
    id INT PRIMARY KEY,
    amount INT,
    expense_date DATE
);

INSERT INTO clinic_sales VALUES
(1, 5000, 'Online', '2021-11-01'),
(2, 7000, 'Offline', '2021-11-02');

INSERT INTO expenses VALUES
(1, 3000, '2021-11-01'),
(2, 2000, '2021-11-02');