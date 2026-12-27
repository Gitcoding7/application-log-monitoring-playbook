# Application Log Monitoring & Error Triage Playbook

A lightweight L1/L2 Application Support utility and operational runbook for scanning application logs, counting severity alerts (`WARN`, `ERROR`, `CRITICAL`), and preparing clean incident escalations.

## Repository Files
- `log_monitor.py` — Python script that parses log files and prints a severity summary with flagged alerts.
- `sample_app.log` — Sample application log file containing realistic runtime events.
- `health_check.sh` — Linux shell script for quick log, disk space, and memory checks.
- `validation_queries.sql` — SQL queries to inspect failed jobs and recurring service errors.

## How to Run
```bash
# Python log analyzer
python log_monitor.py

# Linux health check script
bash health_check.sh
