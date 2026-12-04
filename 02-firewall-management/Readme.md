# 🔥 Apache Firewall Management Automation using Bash

## 📌 Project Overview

This project focuses on Linux Firewall Management and Automation using Bash scripting.

When hosting a website using Apache HTTP Server on Linux, the web server may be running properly, but users may still be unable to access the website because incoming HTTP or HTTPS traffic is blocked by the firewall.

To solve this problem, I developed a menu-driven Bash script (`firewall-management.sh`) using `firewalld` and `firewall-cmd`.

The script simplifies firewall administration by providing options to check firewall status, manage firewall services, allow or remove HTTP/HTTPS traffic, and display firewall rules.

## 🎯 Problem Statement

During Apache Web Server deployment, firewall configuration is an important part of making websites accessible over a network.

Common problems include:

- Apache is running, but the website is not accessible from another device.
- HTTP traffic on port 80 is blocked.
- HTTPS traffic on port 443 is blocked.
- Firewall rules are not configured correctly.
- Administrators need to execute multiple commands manually to manage firewall rules.
- Incorrect firewall configuration can interrupt website connectivity.

**Challenge:** Managing firewall rules manually can increase administrative effort and make web server troubleshooting more difficult.

## 💡 Proposed Solution

Developed a menu-driven Bash automation tool that simplifies Linux firewall management using `firewall-cmd`.

The script provides a centralized interface to:

- Check firewall status.
- Start and stop the firewall.
- Enable and disable firewall at system boot.
- Allow HTTP traffic (Port 80).
- Allow HTTPS traffic (Port 443).
- Remove HTTP and HTTPS rules.
- Display firewall configuration.
- Reload firewall rules.

## 🛠️ Technologies & Tools Used

| Technology | Purpose |
|---|---|
| Linux (RHEL / Rocky Linux) | Server Environment |
| Bash Scripting | Firewall Automation |
| firewalld | Linux Firewall Management |
| firewall-cmd | Firewall Rule Configuration |
| Apache HTTP Server | Web Hosting |
| Git & GitHub | Version Control |

## 📂 Project Structure

```text
apache-firewall-management/
│
├── firewall-management.sh
│
├── configuration.md
│
├── screenshots/
│   ├── firewall-status.png
│   ├── http-allowed.png
│   └── firewall-rules.png
│
└── README.md
```

## ⚙️ Features & Linux Commands

### 1. Check Firewall Status

**Problem:** The administrator needs to verify whether the Linux firewall is running.

**Command:**
```bash
firewall-cmd --state
```

**Solution:** Displays the current firewall state.

### 2. Start Firewall

**Command:**
```bash
systemctl start firewalld
```

**Solution:** Starts the firewall service.

### 3. Enable Firewall at Boot

**Command:**
```bash
systemctl enable firewalld
```

**Solution:** Configures firewalld to start automatically during system boot.

### 4. Allow HTTP Traffic (Port 80)

**Problem:** Users cannot access the Apache-hosted website because HTTP traffic is blocked.

**Command:**
```bash
firewall-cmd --permanent --add-service=http
firewall-cmd --reload
```

**Solution:** Allows incoming HTTP traffic through the configured firewall zone.

### 5. Allow HTTPS Traffic (Port 443)

**Problem:** Secure website traffic is blocked by the firewall.

**Command:**
```bash
firewall-cmd --permanent --add-service=https
firewall-cmd --reload
```

**Solution:** Allows incoming HTTPS traffic.

### 6. Remove HTTP Service

**Command:**
```bash
firewall-cmd --permanent --remove-service=http
firewall-cmd --reload
```

**Solution:** Removes the permanent HTTP firewall allowance.

### 7. Remove HTTPS Service

**Command:**
```bash
firewall-cmd --permanent --remove-service=https
firewall-cmd --reload
```

**Solution:** Removes the permanent HTTPS firewall allowance.

### 8. Display Firewall Rules

**Command:**
```bash
firewall-cmd --list-all
```

**Solution:** Displays firewall zone configuration, allowed services, ports, and other rules.

### 9. Reload Firewall

**Command:**
```bash
firewall-cmd --reload
```

**Solution:** Applies permanent firewall configuration changes.

## 🔄 Project Workflow

1. Execute `firewall-management.sh` with root privileges.
2. The firewall management menu appears.
3. Select the required firewall operation.
4. The script executes the corresponding firewall command.
5. The command result is displayed.
6. Verify the firewall rules.
7. Test Apache website accessibility through a browser.

## ▶️ Installation & Execution

### Step 1: Clone Repository

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
```

### Step 2: Navigate to Project Directory

```bash
cd apache-firewall-management
```

### Step 3: Give Execution Permission

```bash
chmod +x firewall-management.sh
```

### Step 4: Execute Script

```bash
sudo ./firewall-management.sh
```

### Step 5: Allow Apache Web Traffic

Select option 6 to allow HTTP or option 7 to allow HTTPS.

### Step 6: Verify Configuration

```bash
sudo firewall-cmd --list-all
```

## 🧪 Real-World Apache Testing

After firewall configuration, verify the Apache service:

```bash
sudo systemctl status httpd
```

Check the server IP:

```bash
ip addr
```

Test local website access:

```bash
curl http://localhost
```

Access the hosted website:

```text
http://SERVER-IP
```

Replace `SERVER-IP` with your Linux server IP address.

## 🔍 Real-World Problem & Solution

**Problem:**

Apache is installed and running on Linux, but the website cannot be accessed from another computer.

**Investigation:**

- Checked Apache service status.
- Verified the server IP address.
- Checked firewall status.
- Identified that HTTP traffic was not allowed.

**Solution:**

Configured the firewall to allow HTTP traffic on port 80 and reloaded the firewall rules.

**Result:**

The website became accessible over the network, provided the network path and other server configurations also allowed connectivity.

## 💡 Advantages

- Reduces manual firewall command execution.
- Simplifies Apache web server firewall configuration.
- Provides centralized firewall management.
- Helps troubleshoot website accessibility problems.
- Improves understanding of Linux networking and security.
- Demonstrates practical Bash scripting automation.

## 🎓 Skills Demonstrated

- Linux System Administration
- Firewall Management
- Bash Scripting Automation
- firewalld Administration
- firewall-cmd Operations
- Apache Web Server Administration
- HTTP and HTTPS Protocols
- Port Management
- Network Troubleshooting

## 🚀 Future Enhancements

- Custom port management.
- Firewall zone management.
- Apache connectivity monitoring.
- Automated firewall rule verification.
- Integration with Apache Service Management.
- Network Diagnostic Tool integration.

## 📌 Project Outcome

Successfully developed a menu-driven Bash automation tool for Linux firewall administration, focusing on Apache Web Server connectivity.

This project demonstrates how firewall configuration and Bash automation can simplify routine Linux administration and help troubleshoot real-world web hosting connectivity problems.

---

**Project Name:** Apache Firewall Management Automation

**Script Name:** `firewall-management.sh`

**Documentation:** `configuration.md`

**Project Category:** Linux Administration | Firewall Management | Apache | Bash Scripting
