# Apache Web Server Installation & HTTPD Service Management

## 1. Project Overview

This project demonstrates the installation, configuration, and management of the Apache HTTP Server on RHEL / Rocky Linux.

Apache is an open-source web server used to host websites and web applications.

This project covers Apache installation, service management, firewall configuration, website hosting, and basic troubleshooting.

## 2. Problem Statement

A Linux server requires a properly installed and running web server to host websites.

Linux administrators need to:
- Install Apache HTTP Server.
- Start and manage Apache services.
- Configure Apache to start automatically at boot.
- Manage HTTP and HTTPS firewall access.
- Troubleshoot Apache service failures.
- Verify website availability.

## 3. Solution

This project provides practical Linux administration procedures to install Apache, manage the HTTPD service, configure firewall access, and verify website functionality.

## 4. Technologies Used

- Linux (RHEL / Rocky Linux)
- Apache HTTP Server
- Bash
- DNF Package Manager
- systemctl
- journalctl
- firewalld
- HTML

# Module 1: Apache Installation

## 5. Update System Packages

```bash
sudo dnf update -y
```

## 6. Install Apache HTTP Server

```bash
sudo dnf install httpd -y
```

## 7. Verify Apache Installation

```bash
httpd -v
```

Check installed package:

```bash
rpm -q httpd
```

## 8. Start Apache Service

```bash
sudo systemctl start httpd
```

## 9. Enable Apache at Boot

```bash
sudo systemctl enable httpd
```

## 10. Verify Apache Status

```bash
sudo systemctl status httpd
```

# Module 2: HTTPD Service Configuration

## 11. Apache Service Management

| Command | Purpose |
|---|---|
| `systemctl start httpd` | Start Apache |
| `systemctl stop httpd` | Stop Apache |
| `systemctl restart httpd` | Restart Apache |
| `systemctl reload httpd` | Reload Apache configuration |
| `systemctl enable httpd` | Enable at boot |
| `systemctl disable httpd` | Disable at boot |
| `systemctl status httpd` | Check service status |
| `systemctl is-enabled httpd` | Check boot status |

## 12. Apache Configuration Validation

Before applying configuration changes, check the syntax:

```bash
sudo apachectl configtest
```

Expected output:

```text
Syntax OK
```

## 13. View Apache Service Logs

Display recent service journal entries:

```bash
sudo journalctl -u httpd -n 30
```

Monitor live service journal entries:

```bash
sudo journalctl -u httpd -f
```

## 14. Check Failed Services

```bash
sudo systemctl --failed
```

# Module 3: Firewall Configuration

## 15. Allow HTTP Traffic

```bash
sudo firewall-cmd --permanent --add-service=http
```

## 16. Allow HTTPS Traffic

```bash
sudo firewall-cmd --permanent --add-service=https
```

Apply firewall changes:

```bash
sudo firewall-cmd --reload
```

Verify allowed services:

```bash
sudo firewall-cmd --list-services
```

# Module 4: Website Hosting and Testing

## 17. Default Website Directory

Apache's default document root:

```text
/var/www/html/
```

Create an HTML file:

```bash
sudo vi /var/www/html/index.html
```

Add sample HTML:

```html
<!DOCTYPE html>
<html>
<head>
    <title>My Apache Web Server</title>
</head>
<body>
    <h1>Welcome to My Linux Web Server</h1>
    <p>Apache successfully hosted this website.</p>
</body>
</html>
```

## 18. Test Website Locally

```bash
curl http://localhost
```

Find the Linux server IP:

```bash
ip addr
```

Open the website in a browser:

```text
http://SERVER-IP
```

Replace `SERVER-IP` with your actual Linux server IP address.

# 19. Important Apache Directories

| Path | Purpose |
|---|---|
| `/etc/httpd/` | Apache configuration directory |
| `/etc/httpd/conf/httpd.conf` | Main Apache configuration |
| `/var/www/html/` | Default website directory |
| `/var/log/httpd/` | Apache log directory |
| `/var/log/httpd/access_log` | Website access records |
| `/var/log/httpd/error_log` | Apache error records |

# 20. Troubleshooting

| Problem | Solution |
|---|---|
| Apache is not installed | `sudo dnf install httpd -y` |
| Apache service is stopped | `sudo systemctl start httpd` |
| Apache does not start at boot | `sudo systemctl enable httpd` |
| Website is not accessible | Check Apache status and firewall |
| Configuration error | `sudo apachectl configtest` |
| Apache service failure | `sudo journalctl -u httpd -n 30` |
| Website not responding | `curl http://localhost` |

# 21. Advantages of This Project

- Provides practical Apache installation experience.
- Demonstrates Linux service administration.
- Helps understand HTTP and HTTPS firewall access.
- Provides basic website hosting experience.
- Develops troubleshooting skills.
- Demonstrates real-world Linux server administration tasks.

# 22. Project Outcome

Successfully installed and managed Apache HTTP Server on Linux, configured HTTP/HTTPS firewall access, hosted a custom HTML website, and performed basic web server troubleshooting.

# 23. Skills Demonstrated

- Linux System Administration
- Apache Web Server Installation
- HTTPD Service Management
- systemctl and journalctl
- Firewall
