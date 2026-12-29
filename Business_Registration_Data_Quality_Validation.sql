USE business_registration_case_study;

SELECT COUNT(*) AS total_records
FROM registration_records;

SELECT
    active_or_inactive_business AS registration_status,
    COUNT(*) AS total_records,
    SUM(CASE
        WHEN NULLIF(TRIM(date_permit_was_cancelled), '') IS NULL
        THEN 1 ELSE 0
    END) AS missing_cancellation_date
FROM registration_records
GROUP BY active_or_inactive_business;

SELECT
    COUNT(*) AS total_records,
    SUM(CASE
        WHEN NULLIF(TRIM(consolidated_number), '') IS NULL
        THEN 1 ELSE 0
    END) AS missing_consolidated_ids,
    SUM(CASE
        WHEN NULLIF(TRIM(department_business_code), '') IS NULL
        AND NULLIF(TRIM(business_code_description), '') IS NULL
        THEN 1 ELSE 0
    END) AS unclassified_records
FROM registration_records;

SELECT
    CASE
        WHEN NULLIF(TRIM(county_name), '') IS NOT NULL
        AND NULLIF(TRIM(county_fips_code), '') IS NOT NULL
        AND TRIM(business_location_county) NOT IN ('', '0')
        THEN 'County Complete'

        WHEN NULLIF(TRIM(county_name), '') IS NULL
        AND NULLIF(TRIM(county_fips_code), '') IS NOT NULL
        AND TRIM(business_location_county) NOT IN ('', '0')
        THEN 'County Code Available - Name Missing'

        WHEN NULLIF(TRIM(county_name), '') IS NULL
        AND NULLIF(TRIM(county_fips_code), '') IS NULL
        AND COALESCE(TRIM(business_location_county), '') IN ('', '0')
        THEN 'County Not Available'

        ELSE 'Other - Review'
    END AS county_classification,
    COUNT(*) AS total_records,
ROUND(
    COUNT(*) * 100.0 /
    (SELECT COUNT(*) FROM registration_records), 2
) AS percentage_share
FROM registration_records
GROUP BY county_classification
ORDER BY total_records DESC;

SELECT
    COUNT(*) AS total_records,
    SUM(CASE
        WHEN COALESCE(TRIM(registration_county_number), '') IN ('', '0')
        THEN 1 ELSE 0
    END) AS unavailable_registration_county,
    SUM(CASE
        WHEN REGEXP_LIKE(TRIM(state_of_business), '^[A-Za-z]{2}$', 'c')
        THEN 1 ELSE 0
    END) AS two_letter_state_codes
FROM registration_records;

SELECT
    COUNT(*) AS repeated_permit_groups,
    SUM(record_count) AS affected_records
FROM (
    SELECT
        retail_permit_number,
        COUNT(*) AS record_count
    FROM registration_records
    WHERE NULLIF(TRIM(retail_permit_number), '') IS NOT NULL
    GROUP BY retail_permit_number
    HAVING COUNT(*) > 1
) AS repeated_permits;

SELECT
    COUNT(NULLIF(TRIM(date_permit_was_cancelled), ''))
        AS recorded_cancellations,

    SUM(CASE
        WHEN NULLIF(TRIM(date_permit_was_cancelled), '') <
             NULLIF(TRIM(date_permit_was_issued), '')
        THEN 1 ELSE 0
    END) AS chronology_exceptions,

    SUM(CASE
        WHEN TRIM(date_permit_was_issued) > '2026-11-29'
        OR TRIM(date_permit_was_cancelled) > '2026-11-29'
        THEN 1 ELSE 0
    END) AS records_after_snapshot

FROM registration_records;