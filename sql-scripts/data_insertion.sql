INSERT INTO COVID_INFO
SELECT
    id,
    CAST (updated AS DATE) AS updated_report,
    confirmed,
    deaths,
    recovered,
    latitude,
    longitude,
    country_region,
    admin_region_1
from
    rawdata;