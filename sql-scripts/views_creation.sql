-- View for top 10 countries by confirmed cases
CREATE VIEW vu_top_countries AS
SELECT
    top(10) country_region,
    sum (cast (confirmed as BIGINT) / 1000) as total_confirmed
FROM
    COVID_INFO
where
    country_region != 'Worldwide'
GROUP BY
    country_region
ORDER by
    total_confirmed desc;
GO

-- View for a global summary of cases
CREATE VIEW vu_covid_summary as
SELECT
    sum (cast (confirmed as BIGINT) / 1000) as total_confirmed,
    sum (cast (deaths as BIGINT) / 1000) as total_deaths,
    sum (cast (recovered as BIGINT) / 1000) as total_recovered,
    sum (cast (confirmed as BIGINT) / 1000) - (
        sum (cast (deaths as BIGINT) / 1000) + sum (cast (recovered as BIGINT) / 1000)
    ) as total_active
FROM
    COVID_INFO;
GO

-- View for daily trends
CREATE VIEW vu_covid_trend as
SELECT
    updated_report,
    sum (cast (confirmed as BIGINT) / 1000) as total_confirmed,
    sum (cast (deaths as BIGINT) / 1000) as total_deaths,
    sum (cast (recovered as BIGINT) / 1000) as total_recovered
FROM
    COVID_INFO
GROUP BY
    updated_report;
GO

-- view for location data (used for maps)
CREATE VIEW vu_location as
SELECT
    top (10) country_region,
    sum (cast (confirmed as BIGINT) / 1000) as total_confirmed
FROM
    COVID_INFO
where
    country_region != 'Worldwide'
GROUP BY
    country_region
ORDER by
    total_confirmed DESC;
GO