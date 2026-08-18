CREATE TABLE IF NOT EXISTS departments (
    department_id   INT PRIMARY KEY,
    department      VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS day_of_week (
    day_of_week_no    SMALLINT PRIMARY KEY,
    day_of_week_name  VARCHAR(20) NOT NULL
);

CREATE TABLE IF NOT EXISTS categories (
    category_id     INT PRIMARY KEY,
    category        VARCHAR(150) NOT NULL,
    department_id   INT REFERENCES departments(department_id)
);

CREATE TABLE IF NOT EXISTS products (
    product_id     INT PRIMARY KEY,
    product_name   VARCHAR(255) NOT NULL,
    category_id    INT REFERENCES categories(category_id)
);

CREATE TABLE IF NOT EXISTS transactions (
    row_id          BIGSERIAL PRIMARY KEY,
    transaction_id  BIGINT NOT NULL,
    customer_id     BIGINT NOT NULL,
    day_of_week_no  SMALLINT REFERENCES day_of_week(day_of_week_no),
    hour_of_day     SMALLINT CHECK (hour_of_day BETWEEN 0 AND 23),
    product_id      INT REFERENCES products(product_id),
    quantity        INT NOT NULL,
    price           NUMERIC(10,2) NOT NULL,
    sub_amount      NUMERIC(12,2) NOT NULL
);


