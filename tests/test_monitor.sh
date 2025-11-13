#!/usr/bin/env bats
# tests/test_monitor.sh
# Basic tests for monitor script and alerts

@test "thresholds file exists" {
    [ -f "./config/thresholds.env" ]
}

@test "monitor script is executable" {
    [ -x "./scripts/monitor.sh" ]
}