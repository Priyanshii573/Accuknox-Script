# Linux Automation Scripts 

## Project Overview

This project implements two Linux automation scripts using Bash as part of Problem Statement 2 of the DevOps practical assessment.

## Objectives Implemented

### 1. System Health Monitoring Script

**File:** `system_health_monitor.sh`

Monitors Linux system health, including:

- CPU utilization
- Memory utilization
- Disk usage
- Number of running processes

**Default thresholds:**
- CPU: 80%
- Memory: 80%
- Disk: 80%
- Running processes: 200

The script generates console alerts when thresholds are exceeded and stores monitoring reports in `system_health.log`.

**Execution:**

```bash
chmod +x system_health_monitor.sh
./system_health_monitor.sh
```

### 2. Application Health Checker

**File:** `application_health_checker.sh`

Checks application availability using HTTP status codes.

Features:
- Checks application HTTP response.
- Identifies applications as UP or DOWN.
- Detects connection failures and timeouts.
- Records results in `application_health.log`.

**Execution:**

```bash
chmod +x application_health_checker.sh
./application_health_checker.sh https://example.com
```

You can also provide your own application URL:

```bash
./application_health_checker.sh http://localhost:9999
```

### Test Results

| Test | Result |
|---|---|
| System health monitoring | Passed |
| Bash syntax validation | Passed |
| Application check – HTTP 200 | UP |
| Application check – unavailable endpoint | DOWN |
| Log generation | Passed |

## Technologies Used

- Bash Shell Scripting
- Linux
- curl
- awk
- grep
- top
- free
- df
- ps

## Project Structure

```text
accuknox-problem-2/
├── system_health_monitor.sh
├── application_health_checker.sh
├── system_health.log
├── application_health.log
└── README.md
```

## Conclusion

Both selected objectives were implemented and tested successfully using Bash scripting on Ubuntu Linux.
