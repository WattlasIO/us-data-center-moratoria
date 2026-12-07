# US data center campuses and moratoria by county

County-level counts of US data center campuses by stage, joined to local data center moratoria. Open data from [Wattlas](https://wattlas.io), CC BY 4.0.

- Release: 2026Q4, as of 2026-12-06
- Rows: 1,155 counties, each with at least one public Wattlas campus or one data center moratorium record
- Files: `data.csv`, `query_examples.sql`, `CITATION.cff`, `LICENSE`
- DOI: https://doi.org/10.5281/zenodo.24913844
- Mirrors: [HuggingFace](https://huggingface.co/datasets/wattlas-io/us-data-center-counties), [Kaggle](https://www.kaggle.com/datasets/wattlas/us-data-center-campuses-moratoria-by-county)

## Numbers in this release

| Measure | Count |
| --- | ---: |
| Pipeline campuses with a known county | 1,162 |
| Counties with pipeline campuses and a local moratorium in force | 116 |
| Pipeline campuses in those counties | 444 (38%) |
| Of those, at site permit, building permit or under construction | 261 |
| Counties with operating campuses, no pipeline campus and a moratorium in force | 91 |
| Pipeline counties with a moratorium pending or proposed | 19 |

## Top 10 overlap counties

Counties with pipeline campuses and a local moratorium in force, by pipeline campuses.

| # | County | Pipeline campuses | At permit or under construction | Moratoria in force | Operating campuses | Wattlas |
| --- | --- | ---: | ---: | ---: | ---: | --- |
| 1 | Loudoun County, VA | 155 | 102 | 1 | 256 | [state page](https://wattlas.io/projects/state/va/) |
| 2 | Hennepin County, MN | 19 | 3 | 1 | 43 | [state page](https://wattlas.io/projects/state/mn/) |
| 3 | Fulton County, GA | 16 | 9 | 1 | 77 | [state page](https://wattlas.io/projects/state/ga/) |
| 4 | Licking County, OH | 15 | 15 | 1 | 9 | [state page](https://wattlas.io/projects/state/oh/) |
| 5 | Dakota County, MN | 14 | 6 | 4 | 9 | [state page](https://wattlas.io/projects/state/mn/) |
| 6 | DuPage County, IL | 14 | 12 | 1 | 51 | [state page](https://wattlas.io/projects/state/il/) |
| 7 | Santa Clara County, CA | 11 | 8 | 2 | 130 | [state page](https://wattlas.io/projects/state/ca/) |
| 8 | Storey County, NV | 11 | 5 | 1 | 4 | [state page](https://wattlas.io/projects/state/nv/) |
| 9 | Franklin County, OH | 7 | 6 | 4 | 45 | [state page](https://wattlas.io/projects/state/oh/) |
| 10 | Carver County, MN | 5 | 2 | 2 | 6 | [state page](https://wattlas.io/projects/state/mn/) |

Moratoria include county, city, town and township measures, each counted once in the county it sits in. A city or township measure does not cover campuses elsewhere in the county, so read these as "in a county with a moratorium", not "under a moratorium".

## Quick start

```sh
duckdb -c "SELECT state, county, campuses_pipeline, moratoria_active FROM read_csv('https://raw.githubusercontent.com/WattlasIO/us-data-center-moratoria/main/data.csv', types = {'county_fips': 'VARCHAR'}) WHERE campuses_pipeline > 0 AND moratoria_active > 0 ORDER BY campuses_pipeline DESC LIMIT 10"
```

More queries are in [`query_examples.sql`](query_examples.sql); run them with `duckdb < query_examples.sql` from this folder.

## Columns

| Column | Meaning |
| --- | --- |
| `state` | Two-letter state code |
| `county` | County or county-equivalent name |
| `county_fips` | Five-digit county FIPS code from the Census county list (Connecticut rows use the legacy county codes); empty when the name did not match |
| `campuses_pipeline` | Campuses that are planned or being built |
| `campuses_operating` | Campuses in operation |
| `campuses_reported` | Campuses listed in public reporting that Wattlas has not confirmed from records yet |
| `stage_announced` | Pipeline campuses at the announced stage |
| `stage_zoning_filed` | Pipeline campuses with a zoning or land-use application filed |
| `stage_zoning_approved` | Pipeline campuses with zoning or land-use approval |
| `stage_site_permit` | Pipeline campuses with a site or environmental permit |
| `stage_building_permit` | Pipeline campuses with a building permit |
| `stage_under_construction` | Pipeline campuses under construction |
| `moratoria_active` | Data center moratoria in force in the county (active or extended), from county, city, town or township governments |
| `moratoria_ended` | Moratoria in the county that expired, were rescinded, replaced or rejected |
| `moratoria_proposed` | Moratoria in the county pending or proposed |
| `as_of` | Date of the data |
| `wattlas_url` | The state page on wattlas.io for this county's state |

The six stage columns count pipeline campuses only and add up to `campuses_pipeline`.

## Method

Wattlas compiles data center campuses from public records: planning and zoning filings, permits, utility and regulatory filings, company announcements and news reports. Each campus is placed in a county and given one stage, the furthest step the records show. This file counts those campuses per county. A city, town or township moratorium is counted in the county it sits in.

What this file does not contain: project names, owners, megawatts, coordinates or record-level data.

## From counts to records

`wattlas_url` in each row opens that county's state page on Wattlas, where the campuses behind the count are listed with their filings.

- Campus, county and moratorium pages: https://wattlas.io
- Three full sample records: https://wattlas.io/sample
- Wattlas Pro (CSV export, API and filing alerts): https://wattlas.io/pricing
- Write-up of this release: https://wattlas.io/articles/moratorium-exposed-data-center-pipeline-2026

## Attribution

Licence: CC BY 4.0. Reuse it for any purpose with credit to Wattlas, https://wattlas.io.

Cite as: Wattlas (2026). Wattlas US data center campuses and moratoria by county, 2026Q4. https://doi.org/10.5281/zenodo.24913844

- **Facility map input:** Data centers (c) Ringmast4r - Global-Data-Center-Map, https://github.com/Ringmast4r/Global-Data-Center-Map (attribution licence). Aggregated into county counts.
- **Moratorium records:** Michael Bommarito, *moratorium-data-2026* (Moratorium Nation), https://github.com/mjbommar/moratorium-data-2026, licensed under CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/). County counts in `moratoria_*` are aggregated from that dataset alongside public county filing records.
- **OpenStreetMap & IM3 Atlas:** Pacific Northwest National Laboratory, *IM3 Open Source Data Center Atlas* (DOI: https://doi.org/10.57931/17054299), and © OpenStreetMap contributors (https://www.openstreetmap.org/copyright), licensed under ODbL 1.0 (https://opendatacommons.org/licenses/odbl/1-0/). Used as inputs to county-level campus counts; no OpenStreetMap or IM3 features, geometries or records are reproduced.
- **Epoch AI:** Epoch AI, *Frontier Data Centers Hub* (https://epoch.ai/data/data-centers), licensed under CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/). Aggregated into county counts.
- **No Conshy Data Centers:** No Conshy Data Centers, *Follow the Money* (https://noconshydatacenters.com/follow-the-money), licensed under CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/). Aggregated into Pennsylvania county counts.
- **County FIPS & boundaries:** U.S. Census Bureau, *2024 Gazetteer Files — Counties* (Public Domain).

Found a count that looks wrong? Open an issue with the county and a link to the public record.
