# Apache Web Server – Error and Solution Guide

## 1. Introduction

This document contains common errors encountered during Apache Web Server installation, configuration, website hosting, Firewall management, SELinux configuration, and network troubleshooting on Linux.

It provides error identification, possible causes, solutions, and verification commands.

---

## 2. Apache Service Failed

**Error:**

```text
Job for httpd.service failed because the control process exited with error code.
```

**Possible Causes:**
- Incorrect Apache configuration.
- Port 80 already in use.
- Missing configuration files.
- Incorrect Virtual Host settings.

**Solution:**

Check configuration:

```bash
sudo apachectl configtest
```

Check service logs:

```bash
sudo journalctl -xeu httpd
```

Check port usage:

```bash
sudo ss -tulnp | grep :80
```

Restart Apache:

```bash
sudo systemctl restart httpd
```

**Verification:**

```bash
sudo systemctl status httpd
```

---

## 3. Connection Refused

**Error:**

```text
curl: (7) Failed to connect to localhost port 80
```

**Possible Causes:**
- Apache service is stopped.
- Apache is not listening on port 80.
- Incorrect Listen configuration.

**Solution:**

```bash
sudo systemctl start httpd
sudo systemctl enable httpd
```

Check listening ports:

```bash
sudo ss -tulnp | grep :80
```

Check Apache configuration:

```bash
sudo grep -n "^Listen" /etc/httpd/conf/httpd.conf
```

**Verification:**

```bash
curl -I http://localhost
```

---

## 4. HTTP Error 403 – Forbidden

**Error:**

```text
403 Forbidden
You don't have permission to access this resource.
```

**Possible Causes:**
- Incorrect file permissions.
- SELinux file context restrictions.
- Apache directory access restrictions.
- Missing index file when directory listing is disabled.

**Solution:**

Check permissions:

```bash
ls -ld /var/www/html
ls -l /var/www/html
```

Set suitable permissions:

```bash
sudo chmod 755 /var/www/html
sudo chmod 644 /var/www/html/index.html
```

Restore SELinux context:

```bash
sudo restorecon -Rv /var/www/html
```

Check Apache directory configuration and confirm an index file exists.

**Verification:**

```bash
curl -I http://localhost
```

---

## 5. HTTP Error 404 – Not Found

**Error:**

```text
404 Not Found
The requested URL was not found on this server.
```

**Possible Causes:**
- Requested file does not exist.
- Incorrect DocumentRoot.
- Incorrect URL path.
- Virtual Host points to the wrong directory.

**Solution:**

Check website files:

```bash
ls -l /var/www/html
```

Check DocumentRoot:

```bash
sudo grep -i DocumentRoot /etc/httpd/conf/httpd.conf
```

Create a test page if required:

```bash
echo "<h1>Apache Server Working</h1>" | sudo tee /var/www/html/index.html
```

**Verification:**

```bash
curl http://localhost
```

---

## 6. Port 80 Already in Use

**Error:**

```text
Address already in use
```

**Possible
