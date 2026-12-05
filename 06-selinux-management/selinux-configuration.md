# SELinux Configuration for Apache Web Server

## 1. Introduction

SELinux (Security-Enhanced Linux) is a Linux security mechanism that provides Mandatory Access Control (MAC).

It controls which processes can access files, directories, ports, and system resources, even when traditional Linux permissions allow access.

In this project, SELinux is configured to secure the Apache Web Server.

## 2. Problem Statement

When configuring an Apache Web Server, the website may fail to load because SELinux restricts Apache from accessing website files or using unauthorized ports.

Simply changing Linux file permissions does not always resolve these issues.

## 3. Solution

Configure SELinux policies and file contexts to allow Apache to access website content securely without disabling SELinux.

## 4. Check SELinux Status

```bash
sestatus
```

Check SELinux mode:

```bash
getenforce
```

### SELinux Modes

| Mode | Description |
|---|---|
| Enforcing | Enforces security policies |
| Permissive | Logs policy violations without blocking |
| Disabled | SELinux is disabled |

## 5. Change SELinux Mode

Temporarily enable Permissive mode:

```bash
sudo setenforce 0
```

Enable Enforcing mode:

```bash
sudo setenforce 1
```

Check current mode:

```bash
getenforce
```

**Note:** `setenforce` changes are temporary. For permanent configuration, edit `/etc/selinux/config`. Disabling SELinux requires a reboot and is not recommended for this project.

## 6. Apache Website Directory Configuration

Default Apache website directory:

```bash
/var/www/html
```

Check SELinux file context:

```bash
ls -Z /var/www/html
```

Restore default SELinux context:

```bash
sudo restorecon -Rv /var/www/html
```

For a custom website directory, configure the appropriate Apache file context.

Example:

```bash
sudo semanage fcontext -a -t httpd_sys_content_t "/var/www/mywebsite(/.*)?"
sudo restorecon -Rv /var/www/mywebsite
```

## 7. Configure Apache SELinux Boolean

Check Apache SELinux Boolean settings:

```bash
getsebool -a | grep httpd
```

Enable network connections from Apache when required:

```bash
sudo setsebool -P httpd_can_network_connect on
```

This permission should only be enabled when the application requires outbound network connections.

## 8. Configure Apache Port

Check Apache allowed ports:

```bash
sudo semanage port -l | grep http_port_t
```

If Apache needs to listen on a custom port, such as 8080:

```bash
sudo semanage port -a -t http_port_t -p tcp 8080
```

If the port already exists with another SELinux type, investigate before modifying its context.

## 9. Troubleshooting SELinux Issues

Check SELinux denial messages:

```bash
sudo ausearch -m AVC -ts recent
```

Check Apache error logs:

```bash
sudo tail -f /var/log/httpd/error_log
```

Check SELinux contexts:

```bash
ls -Z /var/www/html
```

Restore correct contexts:

```bash
sudo restorecon -Rv /var/www/html
```

## 10. Verify Apache Service

Check Apache service status:

```bash
sudo systemctl status httpd
```

Restart Apache:

```bash
sudo systemctl restart httpd
```

Test website:

```bash
curl http://localhost
```

## 11. Important Commands

| Command | Purpose |
|---|---|
| `sestatus` | Display SELinux status |
| `getenforce` | Check current mode |
| `setenforce 1` | Enable enforcing mode |
| `setenforce 0` | Enable permissive mode |
| `ls -Z` | View SELinux contexts |
| `restorecon -Rv` | Restore default contexts |
| `getsebool -a` | Display SELinux Booleans |
| `semanage fcontext` | Manage file contexts |
| `semanage port -l` | Display SELinux port mappings |
| `ausearch -m AVC` | Search SELinux denials |

## 12. Advantages

- Provides additional protection for Apache Web Server.
- Prevents unauthorized file access.
- Controls application access to system resources.
- Helps protect the Linux system from compromised services.
- Provides security through Mandatory Access Control.

## 13. Project Outcome

Successfully configured and verified SELinux security policies for Apache Web Server.

The configuration ensures that Apache can access authorized website content while SELinux continues enforcing security restrictions.

## 14. Conclusion

SELinux is an important Linux security feature for system administrators.

Understanding SELinux configuration, file contexts, Booleans, and troubleshooting helps maintain a secure Apache Web Server environment.
