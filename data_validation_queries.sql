-- ============================================================================
-- SQL Data Validation & Application Support Queries
-- Common checks for CRM/ERP support, CSV imports, and operational reporting
-- ============================================================================

-- 1. Find duplicate email addresses in a users/contacts table
SELECT
    LOWER(TRIM(email)) AS normalized_email,
    COUNT(*) AS occurrence_count
FROM contacts
GROUP BY LOWER(TRIM(email))
HAVING COUNT(*) > 1
ORDER BY occurrence_count DESC;

-- 2. Find contracts missing an assigned account or active owner (data integrity check)
SELECT
    c.contract_id,
    c.contract_number,
    c.status,
    c.account_id,
    c.owner_id
FROM contracts c
WHERE c.account_id IS NULL
   OR c.owner_id IS NULL
   OR TRIM(c.contract_number) = '';

-- 3. Identify orphaned contracts (account_id does not exist in accounts table)
SELECT
    c.contract_id,
    c.contract_number,
    c.account_id
FROM contracts c
LEFT JOIN accounts a ON c.account_id = a.account_id
WHERE a.account_id IS NULL;

-- 4. Operational SLA summary: count open incidents by priority and age
SELECT
    priority,
    status,
    COUNT(*) AS ticket_count,
    MIN(created_at) AS oldest_ticket
FROM tickets
WHERE status IN ('Open', 'In Progress', 'Escalated')
GROUP BY priority, status
ORDER BY priority ASC, ticket_count DESC;

-- 5. Detect malformed emails or trailing whitespace before Data Loader / CSV import
SELECT
    contact_id,
    email
FROM contacts
WHERE email IS NOT NULL
  AND (
      email NOT LIKE '%_@_%._%'
      OR email LIKE '% %'
  );
