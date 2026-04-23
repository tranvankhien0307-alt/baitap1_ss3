-- Bước 1: kiểm tra dữ liệu
SELECT * 
FROM products
WHERE Category = 'Electronics';

-- Bước 2: backup
CREATE TABLE products_backup AS
SELECT * FROM products;

-- Bước 3: transaction để đảm bảo an toàn
START TRANSACTION;

UPDATE products
SET OriginalPrice = OriginalPrice * 0.9
WHERE Category = 'Electronics';

-- Bước 4: kiểm tra lại
SELECT * 
FROM products
WHERE Category = 'Electronics';

-- Bước 5: xác nhận hoặc rollback
COMMIT;
-- hoặc ROLLBACK nếu có lỗi