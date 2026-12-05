# HTTPS Configuration on Apache Web Server

## 1. Introduction

HTTPS (Hypertext Transfer Protocol Secure) is the secure version of HTTP.

It uses SSL/TLS encryption to protect communication between a client browser and an Apache web server.

### HTTP vs HTTPS

| Feature | HTTP | HTTPS |
|---|---|---|
| Port | 80 | 443 |
| Encryption | No | Yes |
| TLS | No | Yes |
| Certificate | Not required | Required |
| Security | Unencrypted | Encrypted |

## 2. Project Environment

| Component | Configuration |
|---|---|
| Operating System | Linux (RHEL/Rocky Linux) |
| Web Server | Apache |
| Service | httpd |
| SSL Module | mod_ssl |
| Certificate Tool | OpenSSL |
| Website | secure.pune.com |
| Document Root | /var/www/html/ |
| HTTP Port | 80 |
| HTTPS Port | 443 |
| SSL Configuration | /etc/httpd/conf.d/ssl.conf |

## 3. Required Packages

Install Apache, mod_ssl and OpenSSL.

```bash
dnf install httpd mod_ssl openssl -y
```

Verify installation:

```bash
rpm -q httpd mod_ssl openssl
```

## 4. Start Apache Service

```bash
systemctl start httpd
systemctl enable httpd
systemctl status httpd
```

## 5. Configure Firewall

Allow HTTPS traffic through the firewall.

```bash
firewall-cmd --permanent --add-service=https
firewall-cmd --reload
```

Verify:

```bash
firewall-cmd --list-services
```

If HTTP-to-HTTPS redirection is required, allow HTTP too.

```bash
firewall-cmd --permanent --add-service=http
firewall-cmd --reload
```

## 6. Generate SSL Certificate and Private Key

Generate a self-signed certificate using OpenSSL.

```bash
openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
-keyout /home/secure.key \
-out /home/secure.crt
```

Enter the certificate details.

Set the Common Name to:

`secure.pune.com`

### Verify Certificate Files

```bash
ls -l /home/secure.key /home/secure.crt
```

Check certificate information:

```bash
openssl x509 -in /home/secure.crt -noout -subject -issuer -dates
```

**Important:**
- `.crt` – SSL/TLS certificate.
- `.key` – Private key.
- Never upload your private key to GitHub.

## 7. Copy Certificate to Standard Locations

Copy the certificate:

```bash
cp /home/secure.crt /etc/pki/tls/certs/
```

Copy the private key:

```bash
cp /home/secure.key /etc/pki/tls/private/
```

Verify:

```bash
ls -l /etc/pki/tls/certs/secure.crt
ls -l /etc/pki/tls/private/secure.key
```

## 8. Configure Apache SSL

Open the SSL configuration file.

```bash
vim /etc/httpd/conf.d/ssl.conf
```

Configure the certificate paths:

```apache
SSLCertificateFile /etc/pki/tls/certs/secure.crt
SSLCertificateKeyFile /etc/pki/tls/private/secure.key
```

These directives specify the certificate and its corresponding private key.

## 9. Configure HTTPS VirtualHost

Create a separate configuration file.

```bash
vim /etc/httpd/conf.d/secure.conf
```

Add:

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
```

## 10. Configure HTTP to HTTPS Redirection

Add the following HTTP VirtualHost configuration to the same file:

```apache
<VirtualHost *:80>

    ServerName secure.pune.com

    Redirect / https://secure.pune.com/

</VirtualHost>
```

Now HTTP requests will automatically redirect to HTTPS.

## 11. Configure Hostname Resolution

Open the hosts file.

```bash
vim /etc/hosts
```

Add your server IP and hostname.

```text
192.168.10.20    secure.pune.com
```

Verify hostname resolution:

```bash
getent hosts secure.pune.com
```

## 12. Check SELinux Contexts

Check the website directory:

```bash
ls -ldZ /var/www/html/
```

Check certificate and private key contexts:

```bash
ls -lZ /etc/pki/tls/certs/secure.crt
ls -lZ /etc/pki/tls/private/secure.key
```

Do not disable SELinux simply because HTTPS is not working.

## 13. Verify Apache Configuration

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
systemctl status httpd
```

## 14. Test HTTPS Website

Open the browser:

```text
https://secure.pune.com
```

Since this project uses a self-signed certificate, the browser may display a security warning.

For command-line testing:

```bash
curl -k -I https://secure.pune.com
```

The `-k` option skips certificate verification for testing only.

## 15. Verify HTTPS Port

```bash
ss -lntp | grep :443
```

Apache should be listening on port 443.

## 16. Final Verification Checklist

- [ ] Apache installed and running.
- [ ] mod_ssl installed.
- [ ] OpenSSL installed.
- [ ] SSL certificate generated.
- [ ] Private key generated.
- [ ] Certificate copied to standard directory.
- [ ] HTTPS allowed in firewall.
- [ ] SSL VirtualHost configured.
- [ ] HTTP-to-HTTPS redirection configured.
- [ ] Hostname resolution configured.
- [ ] Apache configuration syntax verified.
- [ ] Website accessible through HTTPS.

## 17. Learning Outcomes

After completing this module, you will understand:

1. HTTP and HTTPS differences.
2. SSL/TLS certificate generation.
3. OpenSSL commands.
4. Apache SSL configuration.
5. HTTPS VirtualHost configuration.
6. Firewall management for HTTPS.
7. HTTP-to-HTTPS redirection.
8. Basic HTTPS troubleshooting.

**Note:** This is a laboratory configuration using a self-signed certificate. Production websites should use certificates issued by a trusted Certificate Authority.
