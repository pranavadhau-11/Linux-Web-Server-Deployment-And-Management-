# 🚀 Apache Web Server Service Management Automation using Bash

## 📌 Project Overview

This project is a menu-driven Linux Service Management Automation tool developed using Bash scripting to manage and troubleshoot Apache Web Server services.

When hosting a website on Linux, Apache (`httpd`) must be running properly to serve web pages to users. If the Apache service stops, fails, or does not start automatically after a system reboot, the hosted website may become unavailable.

To simplify these administrative tasks, I developed a Bash script that provides a centralized menu to perform common service management operations using Linux `systemctl` commands.

The tool can manage Apache and other installed systemd services.

## 🎯 Problem Statement

During Linux-based website hosting and server administration, administrators frequently perform repetitive service management operations.

Some common problems include:

- Apache service unexpectedly stops, making the website inaccessible.
- Difficulty checking whether the web server is running.
- Manual execution of start, stop, and restart commands.
- Apache does not automatically start after system reboot.
- Service failures require investigation and troubleshooting.
- Managing multiple services requires executing different commands manually.

**Challenge:** Performing these operations individually increases administrative effort and makes routine service management less convenient.

## 💡 Proposed Solution

Developed a menu-driven Bash automation script (`service.sh`) that simplifies Linux service management through a single command-line interface.

Instead of manually remembering and executing multiple commands, administrators can select an operation from the menu and provide the required service name.

The script helps administrators:

- Check Apache service status.
- Start stopped Apache services.
- Stop and restart services.
- Enable services during system boot.
- Disable automatic service startup.
- Reload service configurations.
- Display currently running services.
- Identify failed system services.
- View recent service logs for troubleshooting.

## 🛠️ Technologies & Tools Used

| Technology | Purpose |
|---|---|
| Linux (RHEL / Rocky Linux) | Server Environment |
| Bash Scripting | Automation |
| Apache HTTP Server | Website Hosting |
| systemctl | Service Management |
| journalctl | Service Troubleshooting |
| Git & GitHub | Version Control |

## 📂 Project Structure

```text
apache-service-management/
│
├── service.sh
│
├── README.md
│
└── screenshots/
    ├── service-menu.png
    ├── apache-status.png
    └── service-management.png
```

## ⚙️ Features and Linux Commands

### 1. Check Apache Service Status

**Problem:** The hosted website is not responding, and the administrator needs to verify whether Apache is running.

**Command:**
```bash
systemctl status httpd
```

**Solution:** Checks the current Apache service state and displays whether it is active, inactive, or failed.

### 2. Start Apache Service

**Problem:** Apache is stopped, and the website is unavailable.

**Command:**
```bash
systemctl start httpd
```

**Solution:** Starts Apache so that it can serve website requests.

### 3. Stop Apache Service

**Purpose:** Temporarily stop the web server during maintenance or configuration work.

**Command:**
```bash
systemctl stop httpd
```

### 4. Restart Apache Service

**Problem:** Apache needs to restart after configuration changes or service-related issues.

**Command:**
```bash
systemctl restart httpd
```

**Solution:** Stops and starts the Apache service again.

### 5. Enable Apache at Boot

**Problem:** Apache does not automatically start after Linux reboots.

**Command:**
```bash
systemctl enable httpd
```

**Solution:** Configures Apache to start automatically during system boot.

### 6. Disable Apache at Boot

**Purpose:** Prevent Apache from starting automatically during boot.

**Command:**
```bash
systemctl disable httpd
```

### 7. Reload Apache Configuration

**Problem:** Apache configuration changes need to be applied without a full service restart.

**Command:**
```bash
systemctl reload httpd
```

**Solution:** Reloads configuration without a full restart, provided the service supports reload.

### 8. Display Running Services

**Problem:** Administrators need to identify currently running Linux services.

**Command:**
```bash
systemctl list-units --type=service --state=running
```

**Solution:** Displays active running services on the Linux server.

### 9. Identify Failed Services

**Problem:** A service failure can affect website hosting and other server operations.

**Command:**
```bash
systemctl --failed
```

**Solution:** Displays systemd services that are currently in a failed state.

### 10. View Apache Service Logs

**Problem:** Apache fails to start or encounters service-related errors.

**Command:**
```bash
journalctl -u httpd -n 30
```

**Solution:** Displays the latest 30 journal entries for Apache to assist with troubleshooting.

*Note: The script displays service logs but does not save its own activity logs.*

## 🔄 Project Workflow

1. Execute the Bash script with root privileges.
2. The service management menu appears.
3. Select the required operation.
4. Enter the service name, such as `httpd`.
5. The script executes the corresponding systemctl command.
6. The command result is displayed in the terminal.
7. Return to the menu to perform another operation.

## ▶️ Installation and Execution

### Step 1: Clone the Repository

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
```

### Step 2: Navigate to Project Directory

```bash
cd apache-service-management
```

### Step 3: Provide Execution Permission

```bash
chmod +x service.sh
```

### Step 4: Execute the Script

```bash
sudo ./service.sh
```

### Step 5: Enter Service Name

For Apache on RHEL-based Linux systems:

```text
httpd
```

For Ubuntu/Debian-based systems, the Apache service is generally named:

```text
apache2
```

## 🧪 Practical Testing Scenarios

| Scenario | Expected Result |
|---|---|
| Apache is stopped | Start Apache using the script |
| Apache is running | Verify service status |
| Apache needs restarting | Restart the service |
| System reboot is required | Enable Apache at boot |
| Apache service fails | Identify failure and inspect journal logs |
| Multiple services need checking | Display running services |

## 🌟 Advantages of the Project

- Reduces repetitive manual command execution.
- Simplifies Apache Web Server administration.
- Provides a centralized service management interface.
- Helps identify service-related problems.
- Improves Linux troubleshooting workflow.
- Demonstrates practical Bash automation.

## 🎓 Skills Demonstrated

- Linux System Administration
- Apache Web Server Management
- Bash Scripting and Automation
- systemd and systemctl
- Service Monitoring and Troubleshooting
- journalctl Log Analysis
- Linux Root Privilege Management
- Command-Line Administration

## 🚀 Future Enhancements

- Apache service health monitoring.
- Automatic detection of Apache service failures.
- Automated service recovery.
- Apache configuration validation.
- Integration with a Linux Network Diagnostic Tool.

## 📌 Project Outcome

Successfully developed a menu-driven Bash automation tool to manage Linux services, with a focus on Apache Web Server administration.

This project demonstrates how Bash scripting and Linux service management commands can simplify routine server administration and support real-world website hosting and troubleshooting activities.

---

**Project Name:** Apache Web Server Service Management Automation

**Script:** `service.sh`

**Category:** Linux System Administration | Web Server Management | Bash Scripting

**Author:** Pranav adhau
