# Firewall Configuration – Apache Web Server

## 1. Overview

This document explains the firewall configuration required to make an Apache-hosted website accessible over a network.

Linux uses `firewalld` to manage incoming and outgoing network traffic. Firewall rules control which services and ports are allowed to communicate with the server.

In this project, firewall configuration is performed using `firewall-cmd` and automated through the Bash script `firewall-management.sh`.

## 2. Objectives

- Understand Linux firewall management.
- Check firewall service status.
- Configure HTTP and HTTPS access.
- Allow Apache web traffic.
- Manage firewall rules using Bash scripting.
- Troubleshoot website connectivity problems.

## 3. Firewall Requirements for Apache

| Service | Protocol | Port | Purpose |
|---|---|---:|---|
| HTTP | TCP | 80 | Standard website access |
| HTTPS | TCP | 443 | Secure website access |
| SSH | TCP | 22 | Remote Linux administration |

HTTP and HTTPS are the primary services required for accessing an Apache-hosted website.

SSH is used for remote server administration and should be allowed only when required.

## 4. Firewall Installation

Install firewalld on RHEL-based Linux systems:

```bash
sudo dnf install firewalld -y
```

## 5. Firewall Service Management

### Check Firewall Status

```bash
sudo firewall-cmd --state
```

### Start Firewall

```bash
sudo systemctl start firewalld
```

### Enable Firewall at Boot

```bash
sudo systemctl enable firewalld
```

### Check Service Status

```bash
sudo systemctl status firewalld
```

## 6. Allow Apache HTTP Traffic

HTTP uses TCP port 80.

Allow HTTP traffic permanently:

```bash
sudo firewall-cmd --permanent --add-service=http
```

Apply the configuration:

```bash
sudo firewall-cmd --reload
```

Verify:

```bash
sudo firewall-cmd --list-services
```

Expected services should include:

```text
http
```

## 7. Allow Apache HTTPS Traffic

HTTPS uses TCP port 443.

Allow HTTPS traffic:

```bash
sudo firewall-cmd --permanent --add-service=https
```

Reload firewall:

```bash
sudo firewall-cmd --reload
```

Verify:

```bash
sudo firewall-cmd --list-services
```

Expected services should include:

```text
http https
```

Note: Allowing HTTPS through the firewall does not automatically configure SSL certificates or HTTPS in Apache.

## 8. Display Firewall Configuration

Display all active firewall rules:

```bash
sudo firewall-cmd --list-all
```

Check the active firewall zone:

```bash
sudo firewall-cmd --get-active-zones
```

Display available zones:

```bash
sudo firewall-cmd --get-zones
```

## 9. Remove Firewall Rules

Remove HTTP:

```bash
sudo firewall-cmd --permanent --remove-service=http
```

Remove HTTPS:

```bash
sudo firewall-cmd --permanent --remove-service=https
```

Apply changes:

```bash
sudo firewall-cmd --reload
```

Only remove these rules when you intentionally want to block the corresponding web traffic.

## 10. Runtime vs Permanent Configuration

| Runtime Configuration | Permanent Configuration |
|---|---|
| Applies immediately | Saved for future firewall reloads |
| Temporary rules | Persistent rules |
| Lost after firewall reload | Remains after firewall reload |

Example runtime rule:

```bash
sudo firewall-cmd --add-service=http
```

Example permanent rule:

```bash
sudo firewall-cmd --permanent --add-service=http
sudo firewall-cmd --reload
```

## 11. Apache Firewall Testing

After configuring firewall rules, verify Apache:

### Check Apache Status

```bash
sudo systemctl status httpd
```

### Check Server IP Address

```bash
ip addr
```

### Test Local Website Access

```bash
curl http://localhost
```

### Test HTTP Port

```bash
sudo ss -tulnp | grep ':80'
```

### Access Website from Browser

```text
http://SERVER-IP
```

Replace `SERVER-IP` with your Linux server's actual IP address.

## 12. Real-World Troubleshooting

### Problem 1: Website Not Accessible

**Possible cause:** HTTP traffic is blocked by the firewall.

**Solution:**

```bash
sudo firewall-cmd --permanent --add-service=http
sudo firewall-cmd --reload
```

### Problem 2: Apache Is Not Running

**Possible cause:** Apache service is stopped.

**Solution:**

```bash
sudo systemctl start httpd
sudo systemctl status httpd
```

### Problem 3: Website Not Accessible from Another Device

**Possible causes:**
- Devices are not connected to a reachable network.
- Incorrect server IP address.
- Firewall blocks HTTP traffic.
- Network isolation or router restrictions.

**Solution:** Verify IP connectivity, firewall rules, and network configuration.

### Problem 4: HTTPS Not Working

**Possible cause:** HTTPS firewall access or Apache SSL configuration is missing.

**Solution:**

```bash
sudo firewall-cmd --permanent --add-service=https
sudo firewall-cmd --reload
```

Also configure Apache SSL and valid certificates before expecting HTTPS to work.

## 13. Automation Using Bash

The firewall operations described in this document are automated using:

```text
firewall-management.sh
```

The script provides a menu-driven interface for:

- Checking firewall status.
- Starting and enabling firewalld.
- Allowing HTTP and HTTPS.
- Removing HTTP and HTTPS rules.
- Displaying firewall configuration.
- Reloading firewall rules.

## 14. Project Outcome

Successfully configured Linux firewall rules to allow HTTP and HTTPS traffic for an Apache Web Server.

This configuration helps make the hosted website accessible over the network while maintaining controlled access through Linux firewall policies.

## 15. Skills Demonstrated

- Linux Firewall Management
- firewalld Administration
- firewall-cmd Operations
- Apache Web Server Configuration
- HTTP and HTTPS Networking
- Port Management
- Bash Automation
- Network Troubleshooting

---

**Project:** Linux Apache Web Server Administration

**Module:** Firewall Management

**Script:** firewall-management.sh

**Operating System:** RHEL / Rocky Linux
