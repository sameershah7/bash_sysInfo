#!/usr/bin/env bash

show_username() {
    local username
    useranme=$(whoami)

    echo "Username: $useranme"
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
    cpu=$(lscpu | awk -F': +' '/Model name:/ {print $2}')

    echo "CPU: $cpu"
}

show_memory() {
    local memory
    memory=$(free -h)

    echo "Memory Information:"
    echo "$memory"
}

show_disk() {
    local disk
    disk=$(df -h /)

    echo "Disk Information:"
    echo $disk
}

show_header() {
    echo "
========================================
          SYSTEM INFORMATION
========================================"
}

show_footer() {
    echo "
========================================
       REPORT GENERATED SUCCESSFULLY
========================================"
}

show_header
show_username
show_hostname
show_kernel
show_uptime
show_cpu
show_memory
show_disk
show_footer
