# HTTP to HTTPS Redirection – Apache Web Server

## 1. Introduction

HTTP (Hypertext Transfer Protocol) is used for communication between a web browser and a web server.

HTTPS (Hypertext Transfer Protocol Secure) provides encrypted communication using SSL/TLS.

HTTP-to-HTTPS redirection automatically sends users from an unsecured HTTP connection to a secure HTTPS connection.

### HTTP vs HTTPS

| Feature | HTTP | HTTPS |
|---|---|---|
| Port | 80 | 443 |
| Encryption | No | Yes |
| Security | Unencrypted | Encrypted |
| Certificate | Not required | Required |

## 2. Objective

- Configure HTTP-to-HTTPS redirection.
- Redirect website traffic from port 80 to port 443.
- Configure Apache VirtualHost.
- Improve website communication security.
- Verify automatic redirection.

## 3. Working Flow

```text
       Client Browser
             |
             |
       HTTP Request
          Port 80
             |
             v
       Apache Server
             |
             |
       HTTP Redirect
             |
             v
       HTTPS Request
          Port 443
             |
             v
       SSL/TLS Certificate
             |
             v
      Secure Website
```

## 4. Prerequisites

Before configuring redirection, ensure:

- Apache is installed.
- mod_ssl is installed.
- SSL certificate is generated.
- HTTPS VirtualHost is configured.
- Firewall allows HTTP and HTTPS traffic.

Install required packages if not already installed:

```bash
dnf install httpd mod_ssl openssl -y
```

## 5. Allow HTTP and HTTPS Through Firewall

Allow HTTP:

```bash
firewall-cmd --permanent --add-service=http
```

Allow HTTPS:

```bash
firewall-cmd --permanent --add-service=https
```

Reload firewall:

```bash
firewall-cmd --reload
```

Verify:

```bash
firewall-cmd --list-services
```

Expected services should include:

```text
http https
```

## 6. Configure HTTP-to-HTTPS Redirection

Open the Apache VirtualHost configuration file:

```bash
vim /etc/httpd/conf.d/secure.conf
```

Add the following HTTP VirtualHost:

```apache
<VirtualHost *:80>

    ServerName secure.pune.com

    Redirect / https://secure.pune.com/

</VirtualHost>
```

### Understanding Configuration

| Directive | Description |
|---|---|
| VirtualHost *:80 | Handles HTTP requests on port 80 |
| ServerName | Defines the website hostname |
| Redirect / | Redirects all requests from the root path |
| https://secure.pune.com/ | Destination HTTPS URL |

## 7. Complete VirtualHost Configuration

The same configuration file can contain both HTTPS and HTTP VirtualHosts.

```apache
<VirtualHost *:443>

    ServerName secure.pune.com
    ServerAdmin root@secure.pune.com

    SSLEngine on

    SSLCertificateFile /etc/pki/tls/certs/secure.crt
    SSLCertificateKeyFile /etc/pki/tls/private/secure.key

    DocumentRoot /var/www/html/

    <Directory /var/www/html/>
        Require all granted
    </Directory>

</VirtualHost>


<VirtualHost *:80>

    ServerName secure.pune.com

    Redirect / https://secure.pune.com/

</VirtualHost>
```

## 8. Check Apache Configuration

Check configuration syntax:

```bash
httpd -t
```

Expected output:

```text
Syntax OK
```

Restart Apache:

```bash
systemctl restart httpd
```

Check service status:

```bash
systemctl status httpd
```

## 9. Verify HTTP-to-HTTPS Redirection

Open your browser and enter:

```text
http://secure.pune.com
```

The browser should automatically redirect to:

```text
https://secure.pune.com
```

### Verify Using curl

Check HTTP response:

```bash
curl -I http://secure.pune.com
```

Expected response should contain a redirect status and HTTPS destination, for example:

```text
HTTP/1.1 302 Found
Location: https://secure.pune.com/
```

Check the complete redirect:

```bash
curl -k -IL http://secure.pune.com
```

The `-k` option skips certificate verification during this lab test.

## 10. Common Problems and Solutions

| Problem | Solution |
|---|---|
| HTTP website not redirecting | Check port 80 VirtualHost |
| HTTPS website not opening | Verify SSL configuration |
| Apache restart failed | Run `httpd -t` |
| Port 80 blocked | Allow HTTP in firewall |
| Port 443 blocked | Allow HTTPS in firewall |
| Hostname not resolving | Check `/etc/hosts` |
| Certificate warning | Expected with a self-signed certificate |

### Useful Troubleshooting Commands

```bash
systemctl status httpd
httpd -t
ss -lntp | grep -E ':80|:443'
firewall-cmd --list-services
getent hosts secure.pune.com
journalctl -u httpd
```

## 11. Benefits of HTTP-to-HTTPS Redirection

1. Automatically directs visitors to HTTPS.
2. Helps ensure encrypted website communication.
3. Prevents visitors from continuing on HTTP after reaching the server.
4. Provides consistent secure website access.
5. Helps protect sensitive information during transmission.

## 12. Learning Outcomes

After completing this practical, I learned:

- Difference between HTTP and HTTPS.
- Apache VirtualHost configuration.
- HTTP-to-HTTPS redirection.
- Firewall configuration for ports 80 and 443.
- Apache configuration testing.
- Redirection verification using curl.

## 13. Conclusion

Successfully configured HTTP-to-HTTPS redirection using Apache VirtualHost.

When users access the website through HTTP, Apache redirects them to the HTTPS version, providing encrypted communication between the browser and the web server.

**Project Module:** 08 – Host Website with HTTPS
