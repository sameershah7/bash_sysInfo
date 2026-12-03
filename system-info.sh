#!/usr/bin/env bash

show_header() {
    echo "
========================================
          SYSTEM INFORMATION
========================================"
}

show_username() {
    local username
    local username_status

    if ! command -v whoami >/dev/null 2>&1; then
        echo "Username: whoami command is not installed"
    fi

    username=$(whoami)
    username_status=$?

    if [[ "$username_status" -ne 0 ]]; then
        echo "Username: whoami execution failed"
        return 1
    fi

    if [[ -z "$username" ]]; then
        echo "Username: unavailable"
        return 1
    fi

    echo "Username: $username"
    return 0
}

show_hostname() {
    local hostname
    local hostname_status

    if ! command -v uname -n >/dev/null 2>&1; then
        echo "Hostanme: uname command is not installed"
        return 1
    fi

    hostname=$(uname -n)
    hostname_status=$?

    if [[ "$hostname_status" -ne 0 ]]; then
        echo "Hostname: hostname execution failed"
        return 1
    fi

    if [[ -z "$hostname" ]]; then
        echo "Hostname: unavailable"
        return 1
    fi

    echo "Hostname: $hostname"
    return 0
}

show_kernel() {
    local kernel
    local kernel_status

    if ! command -v uname >/dev/null 2>&1; then
        echo "Kernel: uname command is not installed"
        return 1
    fi

    kernel=$(uname -r)
    kernel_status=$?

    if [[ "$kernel_status" -ne 0 ]]; then
        echo "Kernel: uname execution failed"
        return 1
    fi

    if [[ -z "$kernel" ]]; then
        echo "Kernel: unavailable"
        return 1
    fi

    echo "Kernel: $kernel"
    return 0
}

show_uptime() {
    local uptime
    local uptime_status

    if ! command -v uptime >/dev/null 2>&1; then
        echo "Uptime: uptime command is not installed"
        return 1
    fi

    uptime=$(uptime -p)
    uptime_status=$?

    if [[ "$uptime_status" -ne 0 ]]; then
        echo "Uptime: uptime execution failed"
        return 1
    fi

    if [[ -z "$uptime" ]]; then
        echo "Uptime: unavailable"
        return 1
    fi

    echo "Uptime: $uptime"
    return 0
}

show_cpu() {
    local cpu
    local cpu_status
    local old_pipefail

    if ! command -v lscpu >/dev/null 2>&1; then
        echo "CPU: lscpu command is not installed"
        return 1
    fi

    if [[ -o pipefail ]]; then
        old_pipefail="on"
    else
        old_pipefail="off"
    fi

    set -o pipefail

    cpu=$(lscpu | awk -F': +' '/Model name:/ {print $2}')
    cpu_status=$?

    if [[ "$old_pipefail" == "on" ]]; then
        set -o pipefail
    else
        set +o pipefail
    fi

    if [[ "$cpu_status" -ne 0 ]]; then
        echo "CPU: lscpu execution failed"
        return 1
    fi

    if [[ -z "$cpu" ]]; then
        echo "CPU: model information unavailable"
        return 1
    fi

    echo "CPU: $cpu"
    return 0
}

show_memory() {
    local memory
    local title="Memory Information:"
    local memory_status

    echo "$title"

    if ! command -v free >/dev/null 2>&1; then
        echo "free command are not installed"
        return 1
    fi

    memory=$(free -h)
    memory_status=$?

    if [[ "$memory_status" -ne 0 ]]; then
        echo "free command execution failed"
        echo "Execution command failed"
        return 1
    fi

    if [[ -z "$memory" ]]; then
        echo "unavailable"
        return 1
    fi

    echo "$memory"
    return 0
}

show_disk() {
    local disk
    local title="Disk Information:"
    local disk_status

    echo "$title"

    if ! command -v df >/dev/null 2>&1; then
        echo "df command is not installed"
        return 1
    fi

    disk=$(df -h /)
    disk_status=$?

    if [[ "$disk_status" -ne 0 ]]; then
        echo "command execution failed"
        return 1
    fi

    if [[ -z "$disk" ]]; then
        echo "unavailable"
        return 1
    fi

    echo "$disk"
    return 0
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
    local username_st=$1
    local hostname_st=$2
    local kernel_st=$3
    local uptime_st=$4
    local cpu_st=$5
    local mem_st=$6
    local disk_st=$7

    if [[ "$username_st" -eq 0 &&
        "$hostname_st" -eq 0 &&
        "$kernel_st" -eq 0 &&
        "$uptime_st" -eq 0 &&
        "$cpu_st" -eq 0 &&
        "$mem_st" -eq 0 &&
        "$disk_st" -eq 0 ]]; then

        echo "
========================================
       REPORT GENERATED SUCCESSFULLY
========================================"
        return 0
    else
        echo "
========================================
       REPORT GENERATION FAILED
========================================" >&2
        return 1
    fi
}

# Main execution

show_header

show_username
username_status=$?
show_hostname
hostname_status=$?
show_kernel
kernel_status=$?
show_uptime
uptime_status=$?

show_cpu
cpu_status=$?
show_memory
memory_status=$?
show_disk
disk_status=$?

show_footer \
    "$username_status" \
    "$hostname_status" \
    "$kernel_status" \
    "$uptime_status" \
    "$cpu_status" \
    "$memory_status" \
    "$disk_status"
