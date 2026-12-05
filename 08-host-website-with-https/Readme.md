# Module 08: Host Website with HTTPS

## Project Overview
This module demonstrates how to configure a secure website using Apache HTTP Server with HTTPS on a Linux server.

HTTPS encrypts communication between the client browser and the web server using SSL/TLS.

## Objective
- Configure HTTPS on Apache Web Server.
- Install and configure mod_ssl.
- Generate a self-signed SSL/TLS certificate using OpenSSL.
- Configure Apache SSL VirtualHost.
- Allow HTTPS traffic through the firewall.
- Redirect HTTP requests to HTTPS.
- Verify secure website access.

## Technologies Used
- Linux (RHEL / Rocky Linux)
- Apache HTTP Server (httpd)
- mod_ssl
- OpenSSL
- Firewalld
- SELinux

## Implementation Steps

### 1. Install Required Packages
```bash
dnf install httpd mod_ssl openssl -y
```

### 2. Start Apache
```bash
systemctl enable --now httpd
systemctl status httpd
```

### 3. Allow HTTPS Through Firewall
```bash
firewall-cmd --permanent --add-service=https
firewall-cmd --reload
firewall-cmd --list-services
```

### 4. Generate SSL Certificate and Private Key
```bash
openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
-keyout /home/secure.key \
-out /home/secure.crt
```

### 5. Configure Apache SSL
Edit:
`/etc/httpd/conf.d/ssl.conf`

Configure certificate paths:
```apache
SSLCertificateFile /etc/pki/tls/certs/secure.crt
SSLCertificateKeyFile /etc/pki/tls/private/secure.key
```

### 6. Configure HTTPS VirtualHost
Create:
`/etc/httpd/conf.d/secure.conf`

```apache
<VirtualHost *:443>
    ServerName secure.pune.com
    DocumentRoot /var/www/html/

    SSLEngine on
    SSLCertificateFile /etc/pki/tls/certs/secure.crt
    SSLCertificateKeyFile /etc/pki/tls/private/secure.key

    <Directory /var/www/html/>
        Require all granted
    </Directory>
</VirtualHost>
```

### 7. Redirect HTTP to HTTPS
```apache
<VirtualHost *:80>
    ServerName secure.pune.com
    Redirect / https://secure.pune.com/
</VirtualHost>
```

### 8. Verify Configuration
```bash
httpd -t
systemctl restart httpd
systemctl status httpd
```

## Verification Commands
```bash
ss -lntp | grep :443
openssl x509 -in /etc/pki/tls/certs/secure.crt -noout -subject -issuer -dates
curl -k -I https://secure.pune.com
getent hosts secure.pune.com
```

## Expected Result
- Apache successfully serves the website over HTTPS.
- HTTPS traffic uses port 443.
- HTTP requests redirect to HTTPS.
- Browser establishes an encrypted connection.

## Troubleshooting
- Check Apache service status.
- Verify SSL certificate and private key paths.
- Check Apache configuration using `httpd -t`.
- Verify firewall HTTPS service.
- Check hostname resolution.
- Inspect Apache logs and SELinux contexts.

## Important Security Note
This module uses a self-signed certificate for lab and testing purposes. Browsers may show a certificate warning. Production websites should use certificates issued by a trusted Certificate Authority.

## Learning Outcomes
- Practical Apache HTTPS configuration.
- SSL/TLS certificate management.
- Linux firewall configuration.
- Apache VirtualHost management.
- Basic web server security and troubleshooting.
