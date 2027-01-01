-- Review feature flags that are more than two years old as of May 1, 2026.
SELECT
    flag_name,
    owner,
    -- Treat an unset update date or an enabled flag as still enabled.
    CASE
        WHEN updated IS NULL OR enabled = TRUE THEN 'Yes'
        ELSE 'No'
    END AS still_enabled,
    -- Estimate age in whole years using 365 days per year.
    FLOOR((DATE '2026-05-01' - created) / 365.0) AS years_since_creation
    
FROM feat_flags
-- Keep flags created before the two-year cutoff.
WHERE DATE '2026-05-01' - created > 730
ORDER BY flag_name, owner;