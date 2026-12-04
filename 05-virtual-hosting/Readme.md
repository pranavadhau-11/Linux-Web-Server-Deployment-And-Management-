# Apache Virtual Host Configuration on Linux

## 1. Project Overview

Apache Virtual Hosting allows multiple websites to run on a single Apache web server.

Each website can have its own domain name, document root, and configuration file.

In this module, two websites are configured on a single Linux server using Apache Name-Based Virtual Hosting.

## 2. Problem Statement

Hosting multiple websites on separate servers increases infrastructure cost and resource usage.

Managing multiple websites on one server requires proper configuration to direct incoming requests to the correct website.

## 3. Solution

Apache Virtual Hosts solve this problem by allowing multiple websites to run on a single server.

Apache uses the requested domain name to identify which website content should be served.

## 4. Technologies Used

- Linux (RHEL / Rocky Linux)
- Apache HTTP Server
- Virtual Hosting
- HTML
- DNS / Hosts File
- systemctl
- Bash

## 5. Virtual Host Architecture

```text
                  Client Browser
                        |
                        |
                  HTTP Request
                     Port 80
                        |
                        |
                Apache Web Server
                     (httpd)
                        |
               Virtual Host Configuration
                        |
              +---------+---------+
              |                   |
              |                   |
        website1.com         website2.com
              |                   |
              |                   |
        DocumentRoot         DocumentRoot
        /var/www/website1    /var/www/website2
              |                   |
              |                   |
          index.html           index.html
```

## 6. Create Website Directories

Create the first website directory:

```bash
sudo mkdir -p /var/www/website1
```

Create the second website directory:

```bash
sudo mkdir -p /var/www/website2
```

## 7. Create Website Files

First website:

```bash
sudo vi /var/www/website1/index.html
```

Example:

```html
<!DOCTYPE html>
<html>
<head>
    <title>Website One</title>
</head>
<body>
    <h1>Welcome to Website One</h1>
    <p>Hosted using Apache Virtual Host.</p>
</body>
</html>
```

Second website:

```bash
sudo vi /var/www/website2/index.html
```

Example:

```html
<!DOCTYPE html>
<html>
<head>
    <title>Website Two</title>
</head>
<body>
    <h1>Welcome to Website Two</h1>
    <p>Second website hosted on the same Apache server.</p>
</body>
</html>
```

## 8. Configure Virtual Hosts

Create the first virtual host configuration:

```bash
sudo vi /etc/httpd/conf.d/website1.conf
```

Add:

```apache
<VirtualHost *:80>
    ServerName website1.com
    DocumentRoot /var/www/website1

    <Directory /var/www/website1>
        AllowOverride None
        Require all granted
    </Directory>

    ErrorLog /var/log/httpd/website1-error.log
    CustomLog /var/log/httpd/website1-access.log combined
</VirtualHost>
```

Create the second virtual host configuration:

```bash
sudo vi /etc/httpd/conf.d/website2.conf
```

Add:

```apache
<VirtualHost *:80>
    ServerName website2.com
    DocumentRoot /var/www/website2

    <Directory /var/www/website2>
        AllowOverride None
        Require all granted
    </Directory>

    ErrorLog /var/log/httpd/website2-error.log
    CustomLog /var/log/httpd/website2-access.log combined
</VirtualHost>
```

## 9. Set Permissions and SELinux Contexts

Set directory permissions:

```bash
sudo chmod 755 /var/www/website1 /var/www/website2
```

Set HTML file permissions:

```bash
sudo chmod 644 /var/www/website1/index.html
sudo chmod 644 /var/www/website2/index.html
```

On SELinux-enabled RHEL / Rocky Linux systems, assign the appropriate web content context:

```bash
sudo semanage fcontext -a -t httpd_sys_content_t "/var/www/website1(/.*)?"
sudo semanage fcontext -a -t httpd_sys_content_t "/var/www/website2(/.*)?"
sudo restorecon -Rv /var/www/website1 /var/www/website2
```

If `semanage` is unavailable, install the relevant policy utilities package for your distribution.

## 10. Validate Apache Configuration

Check configuration syntax:

```bash
sudo apachectl configtest
```

Expected output:

```text
Syntax OK
```

View configured virtual hosts:

```bash
sudo httpd -S
```

## 11. Restart Apache Service

```bash
sudo systemctl restart httpd
```

Check Apache status:

```bash
sudo systemctl status httpd
```

## 12. Configure Local Domain Resolution

For a local lab environment, add domain entries to the client machine's hosts file.

On Linux client:

```bash
sudo vi /etc/hosts
```

Add:

```text
SERVER-IP website1.com
SERVER-IP website2.com
```

Replace `SERVER-IP` with your Linux server's actual IP address.

On Windows, edit this file as Administrator:

```text
C:\Windows\System32\drivers\etc\hosts
```

Add the same entries.

These hosts-file entries are for local testing; public users need proper DNS records.

## 13. Test Virtual Hosts

Test the first website:

```bash
curl -H "Host: website1.com" http://SERVER-IP
```

Test the second website:

```bash
curl -H "Host: website2.com" http://SERVER-IP
```

You can also open these addresses in a browser after configuring name resolution:

```text
http://website1.com
http://website2.com
```

Both websites should display different content while using the same Apache server.

## 14. Troubleshooting

| Problem | Solution |
|---|---|
| Website not opening | Check Apache service |
| Wrong website displayed | Check ServerName and DocumentRoot |
| Configuration error | Run `sudo apachectl configtest` |
| Virtual host not detected | Run `sudo httpd -S` |
| Permission denied | Check directory and file permissions |
| SELinux access issue | Run `sudo restorecon -Rv /var/www/website1 /var/www/website2` |
| Domain not resolving | Check client hosts file or DNS |

## 15. Advantages of Virtual Hosting

- Hosts multiple websites on one server.
- Reduces infrastructure costs.
- Uses server resources efficiently.
- Supports separate website directories.
- Allows independent website configurations.
- Provides practical Apache administration experience.

## 16. Project Outcome

Successfully configured two name-based virtual hosts on a single Linux Apache server.

Both websites were accessed using different domain names while sharing the same server IP address.

## 17. Skills Demonstrated

- Apache Virtual Host Configuration
- Name-Based Virtual Hosting
- Linux Directory Management
- Apache Configuration Files
- DocumentRoot Management
- SELinux Context Configuration
- DNS and Hosts File Configuration
- Web Server Troubleshooting

## 18. Screenshots

Add these screenshots to your GitHub project:

| Screenshot | Description |
|---|---|
| `01-website-directories.png` | Two website directories |
| `02-website1-html.png` | First website HTML |
| `03-website2-html.png` | Second website HTML |
| `04-virtualhost-config.png` | Apache VirtualHost configuration |
| `05-apachectl-configtest.png` | Configuration validation |
| `06-httpd-virtualhosts.png` | Output of `httpd -S` |
| `07-website1-output.png` | First website in browser |
| `08-website2-output.png` | Second website in browser |
