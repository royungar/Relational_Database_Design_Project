-- ================================================
-- ERD-BASED SCHEMA: Normalized Coffee Shop Database
-- Created with pgAdmin 4 ERD Tool
-- Tasks 1–6: Schema design, normalization, relationships
-- ================================================

BEGIN;

-- ================================================
-- Table: sales_transaction
-- Purpose: Stores core information about each sale
-- ================================================
CREATE TABLE IF NOT EXISTS public.sales_transaction
(
    transaction_id integer,                    -- Unique ID for each transaction
    transaction_date date,                     -- Date of the transaction
    transaction_time time without time zone,   -- Time of the transaction
    sales_outlet_id integer,                   -- ID of the store location
    staff_id integer,                          -- ID of the staff who made the sale
    customer_id integer,                       -- ID of the customer
    PRIMARY KEY (transaction_id)
);

-- ================================================
-- Table: product
-- Purpose: Stores individual product details
-- ================================================
CREATE TABLE IF NOT EXISTS public.product
(
    product_id integer,                  -- Unique ID for each product
    product_type_id integer,             -- Foreign key to product_type
    product_name character varying,      -- Product name
    description character varying,       -- Product description
    product_price numeric,               -- Base price of product
    PRIMARY KEY (product_id)
);

-- ================================================
-- Table: sales_detail
-- Purpose: Line items for each transaction (many products per transaction)
-- ================================================
CREATE TABLE IF NOT EXISTS public.sales_detail
(
    sales_detail_id integer,             -- Unique ID for the sale line item
    transaction_id integer,              -- Foreign key to sales_transaction
    product_id integer,                  -- Foreign key to product
    quantity integer,                    -- Quantity of product sold
    price numeric,                       -- Price at which it was sold
    PRIMARY KEY (sales_detail_id)
);

-- ================================================
-- Table: product_type
-- Purpose: Lookup table for product type and category
-- Normalized from product table to reduce redundancy
-- ================================================
CREATE TABLE IF NOT EXISTS public.product_type
(
    product_type_id integer,             -- Unique ID for product type
    product_type character varying,      -- e.g., "Hot Drink", "Food"
    product_category character varying,  -- e.g., "Coffee", "Pastry"
    PRIMARY KEY (product_type_id)
);

-- ================================================
-- Foreign Key Constraints
-- ================================================

-- Link each product to its product type
ALTER TABLE IF EXISTS public.product
    ADD FOREIGN KEY (product_type_id)
    REFERENCES public.product_type (product_type_id) MATCH SIMPLE
    ON UPDATE NO ACTION
    ON DELETE NO ACTION;

-- Link sales_detail entries to their parent transaction
ALTER TABLE IF EXISTS public.sales_detail
    ADD FOREIGN KEY (transaction_id)
    REFERENCES public.sales_transaction (transaction_id) MATCH SIMPLE
    ON UPDATE NO ACTION
    ON DELETE NO ACTION;

-- Link each sales_detail entry to the product sold
ALTER TABLE IF EXISTS public.sales_detail
    ADD FOREIGN KEY (product_id)
    REFERENCES public.product (product_id) MATCH SIMPLE
    ON UPDATE NO ACTION
    ON DELETE NO ACTION;

END;