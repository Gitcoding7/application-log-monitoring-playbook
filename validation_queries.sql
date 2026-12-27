-- Check failed jobs/transactions in the last 24 hours
SELECT job_id, status, error_message, created_at
FROM job_execution_logs
WHERE status = 'FAILED'
  AND created_at >= NOW() - INTERVAL 1 DAY
ORDER BY created_at DESC;

-- Count errors grouped by service
SELECT service_name, COUNT(*) AS error_count
FROM application_errors
GROUP BY service_name
ORDER BY error_count DESC;
