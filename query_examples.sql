-- Wattlas US data center campuses and moratoria by county, 2026Q4 (as of 2026-12-06). CC BY 4.0.
-- Run from the repo folder: duckdb < query_examples.sql
-- A city or township moratorium is counted in its county and does not cover campuses elsewhere in it:
-- read the overlap as "in a county with a moratorium", not "under a moratorium".

CREATE OR REPLACE VIEW counties AS
SELECT * FROM read_csv('data.csv', types = {'county_fips': 'VARCHAR'});

-- 1. Headline: pipeline campuses in counties with a moratorium in force
SELECT
  count(*) FILTER (WHERE campuses_pipeline > 0 AND moratoria_active > 0) AS overlap_counties,
  sum(campuses_pipeline) FILTER (WHERE moratoria_active > 0) AS overlap_campuses,
  sum(campuses_pipeline) AS pipeline_campuses,
  round(100.0 * sum(campuses_pipeline) FILTER (WHERE moratoria_active > 0) / sum(campuses_pipeline)) AS overlap_pct
FROM counties;

-- 2. Top 10 overlap counties
SELECT state, county, campuses_pipeline, stage_under_construction, moratoria_active, wattlas_url
FROM counties
WHERE campuses_pipeline > 0 AND moratoria_active > 0
ORDER BY campuses_pipeline DESC, moratoria_active DESC, state, county
LIMIT 10;

-- 3. Campuses past early entitlement in overlap counties
SELECT sum(stage_site_permit + stage_building_permit + stage_under_construction) AS permit_or_construction,
       sum(stage_under_construction) AS under_construction
FROM counties
WHERE campuses_pipeline > 0 AND moratoria_active > 0;

-- 4. Operating campuses, no pipeline campus, moratorium in force
SELECT state, county, campuses_operating, moratoria_active
FROM counties
WHERE campuses_operating > 0 AND campuses_pipeline = 0 AND moratoria_active > 0
ORDER BY campuses_operating DESC
LIMIT 20;

-- 5. Pipeline counties with a moratorium pending or proposed
SELECT state, county, campuses_pipeline, moratoria_proposed, wattlas_url
FROM counties
WHERE campuses_pipeline > 0 AND moratoria_proposed > 0
ORDER BY campuses_pipeline DESC;

-- 6. State rollup, with the Wattlas page that lists the campuses behind the counts
SELECT state,
       sum(campuses_pipeline) AS pipeline_campuses,
       count(*) FILTER (WHERE moratoria_active > 0) AS counties_with_moratorium_in_force,
       sum(campuses_pipeline) FILTER (WHERE moratoria_active > 0) AS pipeline_in_those_counties,
       any_value(wattlas_url) AS wattlas_url
FROM counties
GROUP BY state
ORDER BY pipeline_campuses DESC
LIMIT 15;

-- 7. Stage mix, counties with a moratorium in force against the rest
SELECT moratoria_active > 0 AS moratorium_in_force,
       sum(stage_announced) AS announced, sum(stage_zoning_filed) AS zoning_filed,
       sum(stage_zoning_approved) AS zoning_approved, sum(stage_site_permit) AS site_permit,
       sum(stage_building_permit) AS building_permit, sum(stage_under_construction) AS under_construction
FROM counties
WHERE campuses_pipeline > 0
GROUP BY 1;
