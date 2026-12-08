
# Linux Server Monitoring

A Bash-based Linux server monitoring tool that tracks system resource usage, generates timestamped log reports, and displays alerts when memory or disk usage reaches a defined threshold.

## Project Overview

This project demonstrates basic Linux system administration, Bash scripting, resource monitoring, and log management.

## Technologies Used

- Linux (Ubuntu)
- Bash Scripting
- Windows Subsystem for Linux (WSL)
- Git and GitHub

## Features

- Monitors RAM usage.
- Monitors disk usage.
- Generates timestamped log files.
- Displays resource usage alerts.
- Uses configurable warning thresholds (80% by default).
- Stores monitoring reports in the logs directory.

## Project Structure

```text
linux-server-monitoring/
├── monitor.sh
├── README.md
├── logs/
└── evidence/
```

## How to Run

Clone the repository:

```bash
git clone https://github.com/ajnaselman1/linux-server-monitoring-.git
```

Navigate to the project directory:

```bash
cd linux-server-monitoring-
```

Make the script executable:

```bash
chmod +x monitor.sh
```

Run the monitoring script:

```bash
./monitor.sh
```

## Resource Usage Alerts

The script uses an 80% threshold for both memory and disk usage.

- Normal usage: Displays a normal status message.
- High usage: Displays a warning message.

## Log Reports

Each execution generates a timestamped log file inside the `logs/` directory.

Example:

```text
logs/monitor_20261207_173502.log
```

## Learning Objectives

- Linux command-line fundamentals
- Bash scripting
- System resource monitoring
- Log file management
- Git version control
- GitHub project management

## Author

Ajna Selman

