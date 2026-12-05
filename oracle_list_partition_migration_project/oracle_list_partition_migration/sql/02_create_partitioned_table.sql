-- Create the partitioned replacement table.
-- Match this definition to the real source table before running.
CREATE TABLE customer_orders_new (
    order_id       NUMBER NOT NULL,
    customer_name  VARCHAR2(100),
    region_code    VARCHAR2(10),
    order_date     DATE,
    order_amount   NUMBER(12,2)
)
PARTITION BY LIST (region_code) (
    PARTITION p_north VALUES ('NORTH'),
    PARTITION p_south VALUES ('SOUTH'),
    PARTITION p_east  VALUES ('EAST'),
    PARTITION p_west  VALUES ('WEST'),
    PARTITION p_other VALUES (DEFAULT)
);

-- Add required constraints and indexes after choosing local/global strategy.
