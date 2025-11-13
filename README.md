# System Monitor

Lightweight Bash script to monitor CPU, memory, and disk usage with configurable alerts.

## Features
- Monitors CPU, memory, and disk usage
- Configurable thresholds via `config/thresholds.env`
- Alert functions in `lib/alerts.sh`
- Simple tests with Bats

## Usage
```bash
make run