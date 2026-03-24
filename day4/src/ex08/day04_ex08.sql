DROP VIEW  v_generated_dates,
v_persons_female,
v_persons_male,
v_price_with_discount,
v_symmetric_union;

DROP MATERIALIZED VIEW mv_dmitriy_visits_and_eats;

-- SELECT schemaname, matviewname 
-- FROM pg_matviews;

-- SELECT schemaname, viewname 
-- FROM pg_views 
-- WHERE schemaname NOT IN ('pg_catalog', 'information_schema')
-- ORDER BY schemaname, viewname;