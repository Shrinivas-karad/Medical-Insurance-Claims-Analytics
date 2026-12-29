
USE medical_insurance_analytics;

-- Purpose:
-- Check whether the project view exists.
SHOW FULL TABLES
WHERE Table_type = 'VIEW';

-- Purpose:
-- Check indexes created on the claims table.
SHOW INDEX FROM claims;

-- Purpose:
-- Check stored procedures in the current database.
SHOW PROCEDURE STATUS
WHERE Db = 'medical_insurance_analytics';
