-- ================================================
-- views.sql
-- SQL Definitions for Views (Tasks 7 & 8)
-- ================================================

-- ================================================
-- View: staff_locations_view
-- Purpose: Returns list of employees and their work locations,
-- excluding CEO and CFO (for payroll company)
-- Task 7
-- ================================================

DROP VIEW IF EXISTS public.staff_locations_view;

CREATE OR REPLACE VIEW public.staff_locations_view AS
SELECT staff.staff_id,
       staff.first_name,
       staff.last_name,
       staff.location
FROM staff
WHERE staff."position" NOT IN ('CEO', 'CFO');

-- ================================================
-- Materialized View: product_info_mview
-- Purpose: Product name, description, and category (for marketing consultant)
-- Task 8
-- ================================================

DROP MATERIALIZED VIEW IF EXISTS public.product_info_mview;

CREATE MATERIALIZED VIEW public.product_info_m-view
TABLESPACE pg_default
AS
SELECT product.product_name,
       product.description,
       product_type.product_category
FROM product
JOIN product_type
  ON product.product_type_id = product_type.product_type_id
WITH DATA;