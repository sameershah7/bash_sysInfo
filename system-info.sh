#!/usr/bin/env bash

show_header() {
    echo "
========================================
          SYSTEM INFORMATION
========================================"
}

show_username() {
    local username
    username=$(whoami)

    echo "Username: $username"
}

show_hostname() {
    local hostname
    hostname=$(uname -n)

    echo "Hostname: $hostname"
}

show_kernel() {
    local kernel
    kernel=$(uname -r)

    echo "Kernel: $kernel"
}

show_uptime() {
    local uptime
    uptime=$(uptime -p)

    echo "Uptime: $uptime"
}

show_cpu() {
    local cpu
    if command -v lscpu >/dev/null 2>&1; then
        cpu=$(lscpu | awk -F': +' '/Model name:/ {print $2}')
    else
        cpu="unavailable"
    fi
    echo "CPU: $cpu"
}

show_memory() {
    local memory
    if command -v free >/dev/null 2>&1; then
        memory=$(free -h)
        echo "Memory Information:"
        echo "$memory"
    else
        echo "Memory Information: unavailable"
    fi
}

show_disk() {
    local disk
    if command -v df >/dev/null 2>&1; then
        echo "Disk Information:"
        disk=$(df -h /)
        echo "$disk"
    else
        echo "Disk Information: unavailable"
    fi
}

check_command() {
    if [[ "$#" -eq 0 ]]; then
        echo "ERROR: No command provided"
        return 1
    elif [[ "$#" -gt 1 ]]; then
        echo "ERROR: Expected exactly one command name"
        return 2
    elif command -v "$1" >/dev/null 2>&1; then
        echo "SUCCESS: $1 is installed"
        return 0
    else
        echo "ERROR: $1 is not installed"
        return 1
    fi
}

show_footer() {
    echo "
========================================
       REPORT GENERATED SUCCESSFULLY
========================================"
}

# Main execution

show_header

show_username
show_hostname
show_kernel
show_uptime

show_cpu
show_memory
show_disk

show_footer
