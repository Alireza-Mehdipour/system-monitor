#!/bin/bash
# lib/alerts.sh
# Alert functions for system resource monitoring

send_alert() {
    local resource=$1
    local usage=$2
    local threshold=$3

    echo "ALERT: ${resource} usage at ${usage}% (threshold: ${threshold}%)"
    # Future extension: send email, Slack, or log to file
}