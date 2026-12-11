-- =====================================================================
-- مخطط بيانات «متاجر واحة» التدريبية (شركة افتراضية)
-- المحرك المستهدف: PostgreSQL 16 أو أحدث
-- كل المبالغ بالريال السعودي (SAR) ولا تشمل ضريبة القيمة المضافة.
-- كل الأوقات بالتوقيت المحلي للرياض (UTC+3) دون منطقة زمنية مخزّنة.
-- =====================================================================

DROP TABLE IF EXISTS monthly_targets, inventory_snapshots, returns, order_items,
                     orders, customers, products, categories, branches CASCADE;

CREATE TABLE branches (
    branch_id    SMALLINT    PRIMARY KEY,
    branch_code  TEXT        NOT NULL UNIQUE,
    branch_name  TEXT        NOT NULL,
    city         TEXT        NOT NULL,
    region       TEXT        NOT NULL,
    opened_on    DATE        NOT NULL,
    size_class   TEXT        NOT NULL CHECK (size_class IN ('كبير', 'متوسط', 'صغير'))
);

CREATE TABLE categories (
    category_id    SMALLINT PRIMARY KEY,
    category_name  TEXT     NOT NULL UNIQUE
);

CREATE TABLE products (
    product_id    INTEGER       PRIMARY KEY,
    sku           TEXT          NOT NULL UNIQUE,
    product_name  TEXT          NOT NULL,
    category_id   SMALLINT      NOT NULL REFERENCES categories,
    unit_cost     NUMERIC(10,2) NOT NULL CHECK (unit_cost >= 0),
    list_price    NUMERIC(10,2) NOT NULL CHECK (list_price >= 0)
);

CREATE TABLE customers (
    customer_id     INTEGER  PRIMARY KEY,
    full_name       TEXT     NOT NULL,
    gender          CHAR(1)  NOT NULL CHECK (gender IN ('M', 'F')),
    city            TEXT,
    signup_date     DATE     NOT NULL,
    signup_channel  TEXT     NOT NULL CHECK (signup_channel IN ('تطبيق', 'في الفرع')),
    home_branch_id  SMALLINT NOT NULL REFERENCES branches
);

CREATE TABLE orders (
    order_id        INTEGER   PRIMARY KEY,
    order_number    TEXT      NOT NULL UNIQUE,
    branch_id       SMALLINT  NOT NULL REFERENCES branches,
    customer_id     INTEGER   REFERENCES customers,      -- NULL = عميل غير مسجّل في برنامج الولاء
    order_ts        TIMESTAMP NOT NULL,
    channel         TEXT      NOT NULL CHECK (channel IN ('in_store', 'online')),
    payment_method  TEXT      NOT NULL CHECK (payment_method IN ('mada', 'card', 'cash', 'wallet')),
    status          TEXT      NOT NULL CHECK (status IN ('completed', 'cancelled'))
);

CREATE TABLE order_items (
    order_id         INTEGER       NOT NULL REFERENCES orders,
    line_no          SMALLINT      NOT NULL,
    product_id       INTEGER       NOT NULL REFERENCES products,
    quantity         INTEGER       NOT NULL CHECK (quantity > 0),
    unit_price       NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
    discount_amount  NUMERIC(10,2) NOT NULL DEFAULT 0 CHECK (discount_amount >= 0),
    unit_cost        NUMERIC(10,2) NOT NULL CHECK (unit_cost >= 0),
    PRIMARY KEY (order_id, line_no)
);

CREATE TABLE returns (
    return_id      INTEGER       PRIMARY KEY,
    order_id       INTEGER       NOT NULL,
    line_no        SMALLINT      NOT NULL,
    return_date    DATE          NOT NULL,
    quantity       INTEGER       NOT NULL CHECK (quantity > 0),
    refund_amount  NUMERIC(10,2) NOT NULL CHECK (refund_amount >= 0),
    reason         TEXT          NOT NULL,
    FOREIGN KEY (order_id, line_no) REFERENCES order_items
);

CREATE TABLE inventory_snapshots (
    snapshot_date  DATE     NOT NULL,
    branch_id      SMALLINT NOT NULL REFERENCES branches,
    product_id     INTEGER  NOT NULL REFERENCES products,
    on_hand_qty    INTEGER  NOT NULL CHECK (on_hand_qty >= 0),
    PRIMARY KEY (snapshot_date, branch_id, product_id)
);

CREATE TABLE monthly_targets (
    branch_id         SMALLINT      NOT NULL REFERENCES branches,
    month_start       DATE          NOT NULL CHECK (EXTRACT(DAY FROM month_start) = 1),
    net_sales_target  NUMERIC(12,2) NOT NULL CHECK (net_sales_target > 0),
    PRIMARY KEY (branch_id, month_start)
);

-- فهارس لأكثر أنماط الاستعلام شيوعًا في الدليل
CREATE INDEX orders_ts_idx          ON orders (order_ts);
CREATE INDEX orders_branch_idx      ON orders (branch_id);
CREATE INDEX orders_customer_idx    ON orders (customer_id);
CREATE INDEX order_items_product_ix ON order_items (product_id);
CREATE INDEX returns_line_idx       ON returns (order_id, line_no);
