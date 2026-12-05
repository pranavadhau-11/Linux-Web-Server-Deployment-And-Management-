# Linux Apache Web Server Administration & Deployment Project

**A Practical Linux System Administration Project | RHEL/Linux | Apache HTTP Server**

## Project Overview

This project demonstrates the practical implementation of a Linux-based Apache Web Server, covering server installation, service management, website deployment, network configuration, security, and HTTPS implementation.

The main objective is to understand how a Linux System Administrator installs, configures, secures, deploys, and troubleshoots a web server in a real-world environment.

I developed this project module by module to gain hands-on experience with Linux administration and web server management.

## Project Objectives

- Install and configure the Apache HTTP Server.
- Manage Linux services using systemctl.
- Deploy and host a website using Apache.
- Configure Virtual Hosts for website management.
- Manage firewall rules for HTTP and HTTPS traffic.
- Understand and configure SELinux security policies.
- Implement SSL/TLS certificates and HTTPS.
- Troubleshoot common web server and connectivity issues.
- Automate administration tasks using Bash scripting (planned).

## Technologies & Tools Used

| Technology | Purpose |
|---|---|
| Linux (RHEL-based) | Server operating system |
| Apache HTTP Server | Web server |
| Bash Shell | Command-line administration |
| HTML/CSS | Website development |
| systemctl | Service management |
| firewalld | Firewall configuration |
| SELinux | Security management |
| OpenSSL | SSL certificate generation |
| Git & GitHub | Version control and documentation |

## Project Modules

### Module 01 – Linux System Information
- Collect system information.
- Check hostname, kernel version and OS details.
- Monitor system resources.

### Module 02 – Apache Installation & Service Configuration
- Install Apache HTTP Server.
- Configure the HTTPD service.
- Enable and start Apache.
- Verify service status.

### Module 03 – Website Hosting & Deployment
- Deploy a custom HTML website.
- Configure the Apache document root.
- Manage website files and permissions.
- Access the hosted website through a browser.

### Module 04 – Virtual Host Configuration
- Configure Apache Virtual Hosts.
- Host multiple websites on a single server.
- Configure separate website directories.
- Test virtual host functionality.

### Module 05 – Firewall Management
- Configure firewalld.
- Allow HTTP (80) and HTTPS (443) traffic.
- Manage firewall services and rules.
- Verify network accessibility.

### Module 06 – SELinux Configuration
- Understand SELinux security modes.
- Check and manage SELinux status.
- Configure appropriate file contexts.
- Troubleshoot SELinux-related web server access issues.

### Module 07 – Network & Web Server Troubleshooting
- Check IP address and network connectivity.
- Diagnose DNS and connectivity problems.
- Verify Apache service availability.
- Troubleshoot website accessibility issues.

### Module 08 – HTTPS & SSL/TLS Configuration
- Generate SSL certificates using OpenSSL.
- Configure Apache SSL modules.
- Enable HTTPS communication.
- Configure HTTP to HTTPS redirection.
- Test secure website access.
- Document common SSL configuration errors and solutions.

### Module 09 – Bash Automation
**Status: Planned / In Progress**

Planned automation features:
- Automate Apache installation and configuration.
- Automate service management.
- Automate firewall configuration.
- Automate website deployment.
- Automate basic web server health checks.
- Add error handling and execution logs.

## Project Architecture

```text
apache-web-server-project/
│
├── README.md
│
├── 01-system-information/
│   ├── systeminfo.sh
│   └── README.md
│
├── 02-apache-installation/
│   ├── installation.md
│   ├── service-management.sh
│   └── README.md
│
├── 03-website-hosting/
│   ├── index.html
│   ├── deployment.md
│   └── screenshots/
│
├── 04-virtual-host/
│   ├── virtual-host.conf
│   ├── README.md
│   └── screenshots/
│
├── 05-firewall-management/
│   ├── firewall-management.sh
│   ├── firewall-configuration.md
│   └── README.md
│
├── 06-selinux-configuration/
│   ├── selinux-configuration.md
│   ├── commands.txt
│   └── troubleshooting.md
│
├── 07-network-troubleshooting/
│   ├── network-check.sh
│   ├── troubleshooting.md
│   └── screenshots/
│
├── 08-https-configuration/
│   ├── https-configuration.md
│   ├── ssl-certificate-generation.md
│   ├── apache-ssl-configuration.md
│   ├── http-to-https-redirect.md
│   ├── troubleshooting.md
│   ├── commands.txt
│   └── screenshots/
│
└── 09-bash-automation/
    └── README.md
```

*Note: Adjust the folder names and files to match your actual GitHub repository.*

## Practical Skills Demonstrated

- Linux command-line administration
- Apache installation and configuration
- Linux service management
- Website deployment and hosting
- Virtual Host configuration
- Firewall management
- SELinux security configuration
- Network troubleshooting
- SSL/TLS certificate management
- HTTPS implementation
- Technical documentation
- Git and GitHub

## Learning Outcomes

Through this project, I gained hands-on experience in managing a Linux web server environment, configuring Apache, deploying websites, implementing security mechanisms, and troubleshooting common server-related issues.

This project helped me understand the practical responsibilities of a Linux System Administrator and provided a foundation for further learning in Cloud Computing and DevOps.

## Project Status

**Completed:** Modules 01–08

**Pending:** Module 09 – Bash Automation

## Author

**Pranav Adhau**

Aspiring Linux System Administrator | Cloud & DevOps Enthusiast

GitHub: https://github.com/pranavadhau-11

---

*This is an ongoing hands-on learning project. More automation and administration capabilities will be added in upcoming modules.*
