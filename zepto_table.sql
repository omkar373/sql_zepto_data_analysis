CREATE TABLE zepto (
    sku_id INT PRIMARY KEY,
    category VARCHAR(120),
    name VARCHAR(150) NOT NULL,
    mrp DECIMAL(10,2),
    discountpercent DECIMAL(5,2),
    availablequantity INT,
    discountedsellingprice DECIMAL(10,2),
    weightingms INT,
    outofstock ENUM('Y','N'),
    quantity INT
);