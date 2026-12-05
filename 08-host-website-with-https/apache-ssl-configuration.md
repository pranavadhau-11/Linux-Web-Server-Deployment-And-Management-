# Apache SSL Configuration

## 1. Introduction

Apache SSL configuration enables HTTPS communication between a web browser and an Apache web server.

Apache uses the `mod_ssl` module to provide SSL/TLS support.

In this practical, we configure Apache to serve a website securely using a self-signed SSL/TLS certificate.

## 2. Objective

- Configure SSL/TLS support in Apache.
- Configure SSL certificate and private key paths.
- Create an HTTPS VirtualHost.
- Configure Apache to listen for HTTPS requests on port 443.
- Verify Apache SSL configuration.
- Access the website using HTTPS.

## 3. Required Components

| Component | Description |
|---|---|
| Apache | Web server |
| httpd | Apache service/package |
| mod_ssl | Provides SSL/TLS support |
| OpenSSL | Certificate generation tool |
| secure.crt | SSL/TLS certificate |
| secure.key | Private key |
| Port 443 | HTTPS communication |

## 4. Install Required Packages

Install Apache, SSL module and OpenSSL.

```bash
dnf install httpd mod_ssl openssl -y
```

Verify packages:

```bash
rpm -q httpd mod_ssl openssl
```

## 5. Start Apache Service

Start Apache:

```bash
systemctl start httpd
```

Enable Apache at boot:

```bash
systemctl enable httpd
```

Check service status:

```bash
systemctl status httpd
```

## 6. Configure SSL Certificate Paths

Apache SSL configuration file:

`/etc/httpd/conf.d/ssl.conf`

Open the file:

```bash
vim /etc/httpd/conf.d/ssl.conf
```

Configure the certificate and private key:

```apache
SSLCertificateFile /etc/pki/tls/certs/secure.crt

SSLCertificateKeyFile /etc/pki/tls/private/secure.key
```

### Understanding Directives

| Directive | Purpose |
|---|---|
| SSLCertificateFile | Specifies the SSL/TLS certificate location |
| SSLCertificateKeyFile | Specifies the private key location |

**Important:** The certificate and private key must belong to the same key pair.

## 7. Create HTTPS VirtualHost

Create a separate Apache configuration file:

```bash
vim /etc/httpd/conf.d/secure.conf
```

Add the following configuration:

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

### Understanding VirtualHost Directives

| Directive | Description |
|---|---|
| VirtualHost *:443 | Handles HTTPS requests on port 443 |
| ServerName | Defines website hostname |
| ServerAdmin | Defines administrator email |
| SSLEngine on | Enables SSL/TLS for this VirtualHost |
| SSLCertificateFile | Specifies certificate path |
| SSLCertificateKeyFile | Specifies private key path |
| DocumentRoot | Defines website directory |
| Require all granted | Allows access to the directory |

## 8. Allow HTTPS Through Firewall

Add HTTPS service permanently:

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

The output should include:

```text
https
```

## 9. Configure Hostname Resolution

Open the hosts file:

```bash
vim /etc/hosts
```

Add:

```text
192.168.10.20    secure.pune.com
```

Verify hostname:

```bash
getent hosts secure.pune.com
```

## 10. Check Apache Configuration

Before restarting Apache, check configuration syntax:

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

Check status:

```bash
systemctl status httpd
```

## 11. Verify HTTPS Port

Check whether Apache is listening on port 443:

```bash
ss -lntp | grep :443
```

## 12. Access Website Through HTTPS

Open a browser and enter:

```text
https://secure.pune.com
```

The website should load using HTTPS.

**Note:** Since this practical uses a self-signed certificate, the browser may display a certificate warning.

## 13. Troubleshooting

| Problem | Possible Solution |
|---|---|
| Apache fails to restart | Check `httpd -t` |
| HTTPS website not opening | Check firewall service |
| SSL certificate error | Verify certificate and key paths |
| Port 443 not listening | Check Apache service and SSL configuration |
| Hostname not resolving | Check `/etc/hosts` |
| Permission denied | Check certificate/key permissions and SELinux contexts |

Useful commands:

```bash
systemctl status httpd
httpd -t
ss -lntp | grep :443
firewall-cmd --list-services
journalctl -u httpd
```

## 14. Learning Outcomes

After completing this practical, I learned:

1. Apache SSL/TLS configuration.
2. Installation and use of mod_ssl.
3. SSL certificate and private key configuration.
4. HTTPS VirtualHost creation.
5. Firewall configuration for HTTPS.
6. Apache configuration verification.
7. HTTPS troubleshooting.

## 15. Conclusion

Successfully configured Apache SSL/TLS support using the mod_ssl module and a self-signed certificate.

Created an HTTPS VirtualHost to host a website securely using port 443.

**Next Step:** Configure HTTP-to-HTTPS redirection.
