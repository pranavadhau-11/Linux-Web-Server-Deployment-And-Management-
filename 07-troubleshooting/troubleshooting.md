# Apache Web Server Troubleshooting Guide

## 1. Introduction

This document covers common problems encountered while installing, configuring, hosting, and managing an Apache Web Server on Linux.

It provides troubleshooting steps using Linux commands, Apache service management, Firewall configuration, SELinux, and network diagnostics.

## 2. Apache Service Not Starting

**Problem:**

Apache Web Server is not starting or the service is failing.

**Check service status:**

```bash
sudo systemctl status httpd
```

**Check configuration syntax:**

```bash
sudo apachectl configtest
```

**Check error logs:**

```bash
sudo journalctl -u httpd
sudo tail -f /var/log/httpd/error_log
```

**Solution:**

```bash
sudo systemctl restart httpd
sudo systemctl enable httpd
```

**Verification:**

```bash
sudo systemctl status httpd
```

## 3. Website Not Opening in Browser

**Problem:**

The Apache service is running, but the website is not accessible.

**Check Apache service:**

```bash
sudo systemctl status httpd
```

**Check website files:**

```bash
ls -l /var/www/html
```

**Check HTTP response:**

```bash
curl -I http://localhost
```

**Check listening ports:**

```bash
sudo ss -tulnp | grep :80
```

**Solution:**

```bash
sudo systemctl restart httpd
```

Ensure that the website contains an `index.html` file in the configured document root.

## 4. Firewall Blocking HTTP Traffic

**Problem:**

The website opens locally but cannot be accessed from another device.

**Check Firewall status:**

```bash
sudo firewall-cmd --state
```

**Check allowed services:**

```bash
sudo firewall-cmd --list-all
```

**Solution:**

Allow HTTP traffic:

```bash
sudo firewall-cmd --permanent --add-service=http
```

Allow HTTPS traffic:

```bash
sudo firewall-cmd --permanent --add-service=https
```

Apply changes:

```bash
sudo firewall-cmd --reload
```

**Verification:**

```bash
sudo firewall-cmd --list-services
```

## 5. SELinux Blocking Apache Access

**Problem:**

Apache cannot access website files because SELinux is restricting access.

**Check SELinux mode:**

```bash
getenforce
```

**Check file context:**

```bash
ls -Z /var/www/html
```

**Solution:**

Restore the default Apache website directory context:

```bash
sudo restorecon -Rv /var/www/html
```

For a custom website directory:

```bash
sudo semanage fcontext -a -t httpd_sys_content_t "/var/www/mywebsite(/.*)?"
sudo restorecon -Rv /var/www/mywebsite
```

**Verification:**

```bash
ls -Z /var/www/html
sudo systemctl restart httpd
```

Keep SELinux in Enforcing mode.

## 6. Permission Denied Error

**Problem:**

Apache cannot read website files due to incorrect Linux permissions.

**Check permissions:**

```bash
ls -l /var/www/html
```

**Solution:**

```bash
sudo chmod 755 /var/www/html
sudo chmod 644 /var/www/html/index.html
```

For a website directory, ensure Apache has execute permission on parent directories and read permission on website files.

**Verification:**

```bash
ls -ld /var/www/html
ls -l /var/www/html
```

## 7. Port 80 Already in Use

**Problem:**

Apache fails to start because another process is already using port 80.

**Check port:**

```bash
sudo ss -tulnp | grep :80
```

**Identify the process:**

```bash
sudo lsof -i :80
```

**Solution:**

Identify the conflicting service and stop it only if it is safe to do so.

Example:

```bash
sudo systemctl stop nginx
```

Restart Apache:

```bash
sudo systemctl restart httpd
```

## 8. Virtual Host Not Working

**Problem:**

The configured virtual host is not displaying the expected website.

**Check virtual host configuration:**

```bash
sudo httpd -S
```

**Check configuration syntax:**

```bash
sudo apachectl configtest
```

**Check configuration directory:**

```bash
ls -l /etc/httpd/conf.d/
```

**Solution:**

Verify the virtual host configuration file:

```bash
sudo vi /etc/httpd/conf.d/mywebsite.conf
```

Ensure that the `DocumentRoot`, `ServerName`, and directory permissions are correct.

Restart Apache:

```bash
sudo systemctl restart httpd
```

## 9. Website Not Accessible from Mobile

**Problem:**

The website opens on the Linux laptop but not on a mobile device.

**Possible Causes:**

- Laptop and mobile are not on the same network.
- Firewall is blocking HTTP traffic.
- Apache is not listening on the required network interface.
- The wrong IP address is being used.

**Check Linux IP address:**

```bash
ip addr
```

**Check Apache listening port:**

```bash
sudo ss -tulnp | grep :80
```

**Check Firewall:**

```bash
sudo firewall-cmd --list-all
```

**Solution:**

1. Connect the laptop and mobile to the same local network.
2. Allow HTTP through Firewall.
3. Find the laptop's reachable local IP address.
4. Open the following address on mobile:

```text
http://LINUX-IP-ADDRESS
```

Example:

```text
http://192.168.43.100
```

The example IP is illustrative; use your actual laptop IP address.

## 10. DNS Resolution Problem

**Problem:**

The website is not accessible using its domain name.

**Check DNS resolution:**

```bash
nslookup example.com
```

Or:

```bash
dig example.com
```

**Check network connectivity:**

```bash
ping -c 4 8.8.8.8
```

**Check domain connectivity:**

```bash
ping -c 4 example.com
```

Investigate DNS configuration and domain records if IP connectivity works but name resolution fails.

## 11. Apache Error Logs

Apache logs help identify service and website problems.

**Access log:**

```bash
sudo tail -f /var/log/httpd/access_log
```

**Error log:**

```bash
sudo tail -f /var/log/httpd/error_log
```

**Service logs:**

```bash
sudo journalctl -u httpd -n 50
```

## 12. Common Troubleshooting Commands

| Command | Purpose |
|---|---|
| `systemctl status httpd` | Check Apache service |
| `apachectl configtest` | Check configuration syntax |
| `httpd -S` | Display virtual hosts |
| `ss -tulnp` | Check listening ports |
| `firewall-cmd --list-all` | Check Firewall rules |
| `getenforce` | Check SELinux mode |
| `ls -Z` | Check SELinux contexts |
| `restorecon -Rv` | Restore SELinux contexts |
| `ip addr` | Check IP configuration |
| `curl -I localhost` | Check HTTP response |
| `journalctl -u httpd` | Check Apache service logs |

## 13. Troubleshooting Workflow

Follow this sequence when the Apache website is not working:

1. Check Linux network connectivity.
2. Verify Apache service status.
3. Validate Apache configuration.
4. Check website files and permissions.
5. Check Firewall rules.
6. Verify SELinux contexts and denial logs.
7. Check Apache listening ports.
8. Analyze Apache error logs.
9. Test website using curl.
10. Verify website access from a browser.

## 14. Project Outcome

This troubleshooting guide helps identify and resolve common Apache Web Server problems.

It demonstrates practical Linux system administration skills, including:

- Apache service management
- Firewall configuration
- SELinux security management
- Linux file permissions
- Network troubleshooting
- Log analysis
- Virtual Host troubleshooting

## 15. Conclusion

Troubleshooting is an essential responsibility of a Linux System Administrator.

Understanding Apache, Firewall, SELinux, networking, and Linux logs helps maintain a reliable and secure web server.
