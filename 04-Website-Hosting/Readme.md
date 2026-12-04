# Apache Website Deployment on Linux

## 1. Introduction

Deployment is the process of placing website files on a web server and making the website accessible to users through a browser.

In this project, a custom HTML website is deployed on a Linux server using Apache HTTP Server.

## 2. Objectives

- Deploy a custom website on Linux.
- Configure Apache DocumentRoot.
- Copy website files to the server.
- Set appropriate file permissions.
- Configure firewall rules.
- Start and verify Apache service.
- Test website access through a browser.

## 3. Technologies Used

- RHEL / Rocky Linux
- Apache HTTP Server
- HTML and CSS
- Linux Commands
- systemctl
- firewalld
- curl

## 4. Deployment Architecture

```text
        Client Browser
              |
              | HTTP Request
              | Port 80
              |
        Linux Firewall
              |
              |
       Apache HTTP Server
           (httpd)
              |
              |
       DocumentRoot
       /var/www/html/
              |
              |
       Website Files
       ├── index.html
       ├── about.html
       └── style.css
              |
              |
        Website Response
              |
              |
        Client Browser
```

## 5. Step 1: Verify Apache Installation

Check Apache version:

```bash
httpd -v
```

Check Apache service:

```bash
sudo systemctl status httpd
```

## 6. Step 2: Prepare Website Files

Create the website directory:

```bash
mkdir -p ~/my-website
```

Create the HTML file:

```bash
vi ~/my-website/index.html
```

Example HTML:

```html
<!DOCTYPE html>
<html>
<head>
    <title>My Linux Server</title>
</head>
<body>
    <h1>Welcome to My Apache Website</h1>
    <p>Website successfully deployed on Linux.</p>
</body>
</html>
```

## 7. Step 3: Copy Website Files to Apache DocumentRoot

Apache's default document root on RHEL / Rocky Linux is:

```text
/var/www/html/
```

Copy website files:

```bash
sudo cp -r ~/my-website/. /var/www/html/
```

Verify website files:

```bash
ls -l /var/www/html/
```

## 8. Step 4: Configure File Permissions

Set directory permissions:

```bash
sudo chmod 755 /var/www/html/
```

Set HTML and CSS file permissions:

```bash
sudo find /var/www/html/ -type f -exec chmod 644 {} \;
```

For SELinux-enabled systems, restore default Apache file contexts:

```bash
sudo restorecon -Rv /var/www/html/
```

## 9. Step 5: Configure Apache Service

Enable Apache at boot:

```bash
sudo systemctl enable httpd
```

Start Apache:

```bash
sudo systemctl start httpd
```

Check service status:

```bash
sudo systemctl status httpd
```

## 10. Step 6: Configure Firewall

Allow HTTP traffic:

```bash
sudo firewall-cmd --permanent --add-service=http
```

Apply firewall rules:

```bash
sudo firewall-cmd --reload
```

Verify firewall configuration:

```bash
sudo firewall-cmd --list-services
```

## 11. Step 7: Test Website Deployment

### Test 1: Localhost Testing

```bash
curl http://localhost
```

### Test 2: Check Server IP

```bash
hostname -I
```

### Test 3: Check Apache Listening Port

```bash
sudo ss -tulnp | grep ':80'
```

### Test 4: Browser Testing

Open a browser and enter:

```text
http://SERVER-IP
```

Replace `SERVER-IP` with your actual Linux server IP address.

## 12. Step 8: Deployment Verification

| Check | Expected Result |
|---|---|
| Apache installation | httpd installed |
| Apache service | Active (running) |
| Website files | Available in `/var/www/html/` |
| File permissions | Readable by Apache |
| Firewall | HTTP service allowed |
| Port 80 | Apache listening |
| Browser testing | Website successfully displayed |

## 13. Troubleshooting

### Problem 1: Website Not Opening

Check Apache service:

```bash
sudo systemctl status httpd
```

### Problem 2: HTTP Traffic Blocked

```bash
sudo firewall-cmd --list-services
```

Allow HTTP if required:

```bash
sudo firewall-cmd --permanent --add-service=http
sudo firewall-cmd --reload
```

### Problem 3: Permission Denied

Check permissions:

```bash
ls -ld /var/www/html/
ls -l /var/www/html/
```

### Problem 4: Apache Configuration Error

```bash
sudo apachectl configtest
```

### Problem 5: SELinux Access Issue

Check SELinux status:

```bash
getenforce
```

Restore default website file contexts:

```bash
sudo restorecon -Rv /var/www/html/
```

## 14. Deployment Workflow

1. Prepare website files.
2. Verify Apache installation.
3. Copy files to `/var/www/html/`.
4. Configure file permissions.
5. Restore SELinux contexts if required.
6. Configure firewall access.
7. Start and enable Apache.
8. Test website using curl.
9. Verify website in browser.

## 15. Project Outcome

Successfully deployed a custom HTML website on a Linux server using Apache HTTP Server.

The website was tested locally and accessed through the Linux server IP address.

## 16. Skills Demonstrated

- Linux Server Administration
- Apache Web Server Deployment
- Website Hosting
- Linux File Permissions
- SELinux Basics
- Firewall Configuration
- HTTP Troubleshooting
- Service Management
- Deployment Verification

## 17. Screenshots

Add the following screenshots to your GitHub project:

| Screenshot | Description |
|---|---|
| `01-website-files.png` | Website files in deployment directory |
| `02-document-root.png` | Apache DocumentRoot |
| `03-file-permissions.png` | Website file permissions |
| `04-httpd-status.png` | Apache service running |
| `05-firewall-rules.png` | HTTP firewall configuration |
| `06-curl-testing.png` | Local website testing |
| `07-browser-output.png` | Deployed website in browser |
