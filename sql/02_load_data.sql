\copy departments FROM '/Users/vuongtuananh/Downloads/value-mart/data/department_clean.csv' WITH (FORMAT csv, HEADER true);
\copy day_of_week FROM '/Users/vuongtuananh/Downloads/value-mart/data/day_of_week_clean.csv' WITH (FORMAT csv, HEADER true);
\copy categories FROM '/Users/vuongtuananh/Downloads/value-mart/data/category.csv' WITH (FORMAT csv, HEADER true);
\copy products(product_id, product_name, category_id) FROM '/Users/vuongtuananh/Downloads/value-mart/data/product.csv' WITH (FORMAT csv, HEADER true);
\copy transactions(customer_id, transaction_id, day_of_week_no, hour_of_day, product_id, quantity, price, sub_amount) FROM '/Users/vuongtuananh/Downloads/value-mart/data/transaction.csv' WITH (FORMAT csv, HEADER true);
