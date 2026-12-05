# Apache HTTPS Troubleshooting Guide

## 1. Introduction

HTTPS troubleshooting is the process of identifying and resolving problems related to SSL/TLS certificates, Apache configuration, firewall, hostname resolution and secure website access.

This document covers common problems encountered while hosting a website using HTTPS on Linux Apache Web Server.

## 2. Troubleshooting Environment

| Component | Configuration |
|---|---|
| Operating System | RHEL / Rocky Linux |
| Web Server | Apache (httpd) |
| SSL Module | mod_ssl |
| Certificate Tool | OpenSSL |
| Website | secure.pune.com |
| Document Root | /var/www/html/ |
| HTTP Port | 80 |
| HTTPS Port | 443 |
| SSL Configuration | /etc/httpd/conf.d/ssl.conf |
| VirtualHost | /etc/httpd/conf.d/secure.conf |

## 3. Problem 1: Apache Service Not Starting

**Problem:**

Apache service fails to start after SSL configuration.

**Possible Causes:**
- Incorrect Apache configuration.
- Invalid SSL certificate path.
- Incorrect private key path.
- Duplicate or conflicting VirtualHost configuration.

**Check Service Status:**

```bash
systemctl status httpd
```

**Check Apache Configuration:**

```bash
httpd -t
```

**Solution:**

Correct the configuration errors and restart Apache.

```bash
systemctl restart httpd
systemctl status httpd
```

## 4. Problem 2: HTTPS Website Not Opening

**Problem:**

Website is accessible through HTTP but not through HTTPS.

**Possible Causes:**
- HTTPS firewall service not allowed.
- Apache is not listening on port 443.
- SSL configuration is incorrect.
- mod_ssl is not installed.

**Check SSL Package:**

```bash
rpm -q mod_ssl
```

**Check Port 443:**

```bash
ss -lntp | grep :443
```

**Check Firewall:**

```bash
firewall-cmd --list-services
```

**Solution:**

Install mod_ssl if missing:

```bash
dnf install mod_ssl -y
```

Allow HTTPS:

```bash
firewall-cmd --permanent --add-service=https
firewall-cmd --reload
```

Restart Apache:

```bash
systemctl restart httpd
```

## 5. Problem 3: SSL Certificate Not Found

**Problem:**

Apache cannot locate the configured SSL certificate.

**Possible Causes:**
- Certificate file does not exist.
- Incorrect certificate path.
- Certificate was copied to the wrong directory.

**Check Certificate:**

```bash
ls -l /etc/pki/tls/certs/secure.crt
```

**Solution:**

Copy the certificate to the correct directory:

```bash
cp /home/secure.crt /etc/pki/tls/certs/
```

Verify:

```bash
ls -l /etc/pki/tls/certs/secure.crt
```

## 6. Problem 4: Private Key Not Found

**Problem:**

Apache cannot access the SSL private key.

**Possible Causes:**
- Private key file is missing.
- Incorrect private key path.
- File permission issue.

**Check Private Key:**

```bash
ls -l /etc/pki/tls/private/secure.key
```

**Solution:**

Copy the private key:

```bash
cp /home/secure.key /etc/pki/tls/private/
```

Set secure permissions:

```bash
chmod 600 /etc/pki/tls/private/secure.key
```

Restart Apache:

```bash
systemctl restart httpd
```

**Security Note:** Never upload or share the private key.

## 7. Problem 5: Browser Shows Certificate Warning

**Problem:**

Browser displays a security warning when accessing HTTPS.

**Reason:**

The project uses a self-signed certificate generated using OpenSSL.

Browsers do not automatically trust certificates that are not issued by a trusted Certificate Authority.

**Verify Certificate:**

```bash
openssl x509 -in /etc/pki/tls/certs/secure.crt -noout -subject -issuer -dates
```

**Solution:**

For a lab environment, inspect the certificate and proceed only if you trust your own test server.

For production websites, use a certificate issued by a trusted Certificate Authority.

## 8. Problem 6: HTTP Not Redirecting to HTTPS

**Problem:**

Website opens through HTTP but does not redirect to HTTPS.

**Possible Causes:**
- HTTP VirtualHost is missing.
- Redirect directive is incorrect.
- Apache configuration was not reloaded.
- Incorrect ServerName.

**Check Configuration:**

```bash
vim /etc/httpd/conf.d/secure.conf
```

**Solution:**

Add:

```apache
<VirtualHost *:80>
    ServerName secure.pune.com
    Redirect / https://secure.pune.com/
</VirtualHost>
```

Check syntax:

```bash
httpd -t
```

Restart Apache:

```bash
systemctl restart httpd
```

Verify:

```bash
curl -I http://secure.pune.com
```

Expected result: an HTTP redirect response with a `Location` header pointing to HTTPS.

## 9. Problem 7: Hostname Not Resolving

**Problem:**

Website cannot be accessed using its hostname.

**Possible Causes:**
- Incorrect hostname entry.
- Wrong server IP address.
- Missing `/etc/hosts` entry.

**Check Hostname:**

```bash
getent hosts secure.pune.com
```

**Solution:**

Open:

```bash
vim /etc/hosts
```

Add:

```text
192.168.10.20    secure.pune.com
```

Verify again:

```bash
getent hosts secure.pune.com
```

## 10. Problem 8: SELinux Permission Issue

**Problem:**

Apache cannot access website content or certificate files.

**Possible Causes:**
- Incorrect SELinux contexts.
- Incorrect file permissions.
- SELinux policy restrictions.

**Check Website Context:**

```bash
ls -ldZ /var/www/html/
```

**Check Certificate Context:**

```bash
ls -lZ /etc/pki/tls/certs/secure.crt
ls -lZ /etc/pki/tls/private/secure.key
```

**Check SELinux Status:**

```bash
getenforce
```

Investigate SELinux denial messages:

```bash
ausearch -m AVC -ts recent
```

**Solution:**

Correct the file contexts or permissions according to the actual denial. Do not disable SELinux as a troubleshooting shortcut.

## 11. Important Troubleshooting Commands

| Command | Purpose |
|---|---|
| systemctl status httpd | Check Apache status |
| httpd -t | Check Apache syntax |
| rpm -q mod_ssl | Verify SSL module |
| ss -lntp | Check listening ports |
| firewall-cmd --list-services | Check firewall services |
| openssl x509 | Inspect certificate |
| curl -I | Check HTTP response |
| curl -k -I | Test HTTPS without certificate verification |
| getent hosts | Check hostname resolution |
| journalctl -u httpd | View Apache service logs |
| getenforce | Check SELinux mode |
| ausearch -m AVC -ts recent | Check SELinux denials |

## 12. Troubleshooting Workflow

```text
Start
  |
  v
Check Apache Service
  |
  v
Check Apache Configuration
  |
  v
Verify SSL Certificate and Key
  |
  v
Check Port 443
  |
  v
Check Firewall
  |
  v
Check Hostname Resolution
  |
  v
Check SELinux Contexts
  |
  v
Test HTTPS Using Browser / curl
  |
  v
Verify Website
```

## 13. Learning Outcomes

After completing this troubleshooting practical, I learned:

1. Apache service troubleshooting.
2. SSL certificate and private key verification.
3. HTTPS firewall troubleshooting.
4. Apache VirtualHost error identification.
5. HTTP-to-HTTPS redirect troubleshooting.
6. Hostname resolution troubleshooting.
7. SELinux context verification.
8. HTTPS testing using curl and OpenSSL.

## 14. Conclusion

This troubleshooting guide helps identify and resolve common HTTPS configuration problems in an Apache web server environment.

It provides practical Linux commands to check Apache services, SSL certificates, firewall rules, hostname resolution and SELinux contexts.

**Project Module:** 08 – Host Website with HTTPS
