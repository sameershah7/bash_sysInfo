# System Information Reporter

A beginner-friendly Bash scripting project that collects and displays basic system information from a Linux machine.

This project is part of my Bash scripting learning journey. I'm building practical projects to improve my Linux administration and automation skills before moving on to advanced Bash scripting.

## Project Overview

The System Information Reporter is a command-line utility written in Bash. It collects useful information about the current Linux system and displays it in a readable terminal report.

## Features

- Display current username
- Display system hostname
- Display Linux kernel version
- Display system uptime
- Display CPU information
- Display memory usage
- Display disk usage
- Organized terminal output with header and footer
- Modular code using Bash functions

## Technologies Used

- **Shell:** Bash
- **Operating System:** Arch Linux
- **Tools:** Linux command-line utilities
- **Version Control:** Git

## Project Structure

```text
01-system-info/
├── system-info.sh
└── README.md
```

## Requirements

- Linux operating system
- Bash shell
- Standard Linux command-line utilities

## Installation

Clone the repository:

```bash
git clone https://github.com/sameershah7/bash_sysInfo.git
```

Navigate into the project directory:

```bash
cd bash_sysInfo
```

## Usage

Run the script using Bash:

```bash
bash system-info.sh
```

Alternatively, make the script executable:

```bash
chmod +x system-info.sh
```

Then execute it:

```bash
./system-info.sh
```

## Learning Objectives

Through this project, I'm practicing:

- Bash scripting fundamentals
- Variables
- Command substitution
- Linux system commands
- Terminal output formatting
- Basic script organization

## Future Improvements

- Improve error handling when system commands fail
- Add validation for missing system utilities
- Allow users to save the report to a text file
- Add command-line options to customize the report
- Improve report formatting

## Author

A personal learning project created as part of my journey toward becoming proficient in Linux and Bash scripting.

---
**Project Status:** Initial Version Completed
