# SSL/TLS Certificate Generation Using OpenSSL

## 1. Introduction

SSL/TLS certificates are used to secure communication between a client browser and a web server.

In this project, OpenSSL is used to generate a self-signed certificate and a private key for the Apache HTTPS website.

**Tools Used:**
- OpenSSL
- Apache HTTP Server
- Linux (RHEL / Rocky Linux)

## 2. Objective

- Generate a self-signed SSL/TLS certificate.
- Generate a private key.
- Understand OpenSSL certificate-generation commands.
- Verify certificate information.
- Store certificate and key in standard Linux directories.

## 3. Install OpenSSL

Install OpenSSL:

```bash
dnf install openssl -y
```

Verify installation:

```bash
openssl version
```

## 4. Generate SSL Certificate and Private Key

Execute the following command:

```bash
openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
-keyout /home/secure.key \
-out /home/secure.crt
```

OpenSSL will ask for certificate information.

Enter the following details:

| Field | Example |
|---|---|
| Country | IN |
| State | Maharashtra |
| Locality | Pune |
| Organization | TechZone |
| Organizational Unit | IT |
| Common Name | secure.pune.com |
| Email | root@secure.pune.com |

**Important:** Common Name should match the hostname used for your lab website.

## 5. Understanding the OpenSSL Command

| Option | Description |
|---|---|
| openssl | OpenSSL command-line tool |
| req | Certificate request and certificate generation command |
| -x509 | Generate a self-signed X.509 certificate |
| -nodes | Do not encrypt the generated private key with a passphrase |
| -days 365 | Certificate validity for 365 days |
| -newkey rsa:2048 | Generate a new 2048-bit RSA key |
| -keyout | Specify private key output location |
| -out | Specify certificate output location |

## 6. Verify Generated Files

Check whether the certificate and private key were created.

```bash
ls -l /home/secure.key /home/secure.crt
```

Expected files:

```text
/home/secure.key
/home/secure.crt
```

### File Description

| File | Purpose |
|---|---|
| secure.key | Private key used in TLS configuration |
| secure.crt | SSL/TLS certificate |

## 7. Check Certificate Information

Use the following command:

```bash
openssl x509 -in /home/secure.crt -noout -subject -issuer -dates
```

This displays:

- Subject – Certificate owner information.
- Issuer – Certificate issuer.
- Not Before – Certificate validity start date.
- Not After – Certificate expiry date.

For a self-signed certificate, the subject and issuer are normally the same.

## 8. Copy Certificate and Private Key

Apache certificate storage directories:

**Certificate directory:**

`/etc/pki/tls/certs/`

**Private key directory:**

`/etc/pki/tls/private/`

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

## 9. Private Key Security

The private key must be protected because it is used by the server during TLS operations.

Important security practices:

- Never share the private key.
- Never upload `.key` files to GitHub.
- Restrict private key file permissions.
- Keep certificate and private key in their appropriate directories.

Example permission:

```bash
chmod 600 /etc/pki/tls/private/secure.key
```

## 10. Self-Signed Certificate

A self-signed certificate is generated and signed by the server itself instead of a trusted Certificate Authority (CA).

**Advantages:**
- Useful for lab environments.
- Free to generate.
- Helps understand HTTPS configuration.
- Does not require purchasing a certificate.

**Limitations:**
- Browsers do not automatically trust it.
- Users may receive security warnings.
- Not normally suitable for public production websites.

## 11. Troubleshooting

| Problem | Solution |
|---|---|
| OpenSSL command not found | Install OpenSSL |
| Certificate not generated | Check command syntax and permissions |
| Certificate file missing | Verify output path |
| Private key missing | Check keyout path |
| Certificate expired | Generate or renew certificate |
| Certificate warning in browser | Expected with an untrusted self-signed certificate |
| Apache cannot read private key | Check file permissions and SELinux context |

## 12. Learning Outcomes

After completing this practical, I learned:

1. OpenSSL installation and verification.
2. SSL/TLS certificate generation.
3. RSA private key generation.
4. Self-signed certificate creation.
5. Certificate information verification.
6. Certificate and key management in Linux.
7. Private key security.

## 13. Conclusion

Successfully generated a self-signed SSL/TLS certificate and private key using OpenSSL.

The generated certificate and private key are used in the Apache HTTPS configuration to enable secure website communication.

**Next Module:** Apache SSL Configuration and HTTPS VirtualHost.
