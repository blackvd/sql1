CREATE customer (
    customer_id VARCHAR2(20) CONSTRAINT pk_customer PRIMARY KEY(customer_id),
    customer_name VARCHAR2(20) CONSTRAINT customer_name_not_null NOT NULL,
    customer_number NUMBER(7),
);

CREATE product (
    product_id VARCHAR2(20) CONSTRAINT pk_product PRIMARY KEY(product_id),
    product_name VARCHAR2(20) CONSTRAINT product_name_not_null NOT NULL,
    price NUMBER(7) CONSTRAINT product_price_positive CHECK (price > 0),
);

CREATE orders(
    customer_id VARCHAR2(20) CONSTRAINT fk_customer_id FOREIGN KEY (customer_id) REFERENCES customer (customer_id),
    product_id VARCHAR2(20) CONSTRAINT fk_product_id FOREIGN KEY (product_id) REFERENCES product (product_id),
    quantity NUMBER(7),
    total_amount NUMBER(7)
);

ALTER TABLE product ADD category VARCHAR2(20);
ALTER TABLE orders ADD orderdate DATE DEFAULT NOW();