
#!/bin/bash

# ==========================================
# Apache Firewall Management Automation
# Script: firewall-management.sh
# ==========================================

# Check root privileges
check_root() {
    if [[ $EUID -ne 0 ]]; then
        echo "Error: Please run this script using sudo."
        exit 1
    fi
}

# Check firewalld installation
check_firewalld() {
    if ! command -v firewall-cmd >/dev/null 2>&1; then
        echo "Error: firewalld is not installed."
        echo "Install using: dnf install firewalld -y"
        exit 1
    fi
}

# Check firewall service
check_firewall() {
    if ! systemctl is-active --quiet firewalld; then
        echo "Firewall is not running."
        return 1
    fi
    return 0
}

# Check firewall status
firewall_status() {
    echo "===== FIREWALL STATUS ====="
    firewall-cmd --state
}

# Start firewall
start_firewall() {
    if systemctl start firewalld; then
        echo "Firewall started successfully."
    else
        echo "Failed to start firewall."
    fi
}

# Stop firewall
stop_firewall() {
    echo "WARNING: Stopping firewall reduces server protection."
    read -rp "Are you sure? (yes/no): " CONFIRM

    if [[ "$CONFIRM" == "yes" ]]; then
        if systemctl stop firewalld; then
            echo "Firewall stopped."
        else
            echo "Failed to stop firewall."
        fi
    else
        echo "Operation cancelled."
    fi
}

# Enable firewall at boot
enable_firewall() {
    if systemctl enable firewalld; then
        echo "Firewall enabled at system boot."
    else
        echo "Failed to enable firewall."
    fi
}

# Disable firewall at boot
disable_firewall() {
    echo "WARNING: Disabling firewall at boot reduces protection."
    read -rp "Are you sure? (yes/no): " CONFIRM

    if [[ "$CONFIRM" == "yes" ]]; then
        if systemctl disable firewalld; then
            echo "Firewall disabled at boot."
        else
            echo "Failed to disable firewall."
        fi
    else
        echo "Operation cancelled."
    fi
}

# Allow HTTP service
allow_http() {
    check_firewall || return

    if firewall-cmd --permanent --add-service=http; then
        firewall-cmd --reload
        echo "HTTP service allowed successfully (Port 80)."
    else
        echo "Failed to allow HTTP."
    fi
}

# Allow HTTPS service
allow_https() {
    check_firewall || return

    if firewall-cmd --permanent --add-service=https; then
        firewall-cmd --reload
        echo "HTTPS service allowed successfully (Port 443)."
    else
        echo "Failed to allow HTTPS."
    fi
}

# Remove HTTP service
remove_http() {
    check_firewall || return

    if firewall-cmd --permanent --remove-service=http; then
        firewall-cmd --reload
        echo "HTTP service removed successfully."
    else
        echo "Failed to remove HTTP service."
    fi
}

# Remove HTTPS service
remove_https() {
    check_firewall || return

    if firewall-cmd --permanent --remove-service=https; then
        firewall-cmd --reload
        echo "HTTPS service removed successfully."
    else
        echo "Failed to remove HTTPS service."
    fi
}

# Display firewall rules
display_rules() {
    check_firewall || return

    echo "===== FIREWALL CONFIGURATION ====="
    firewall-cmd --list-all
}

# Reload firewall
reload_firewall() {
    check_firewall || return

    if firewall-cmd --reload; then
        echo "Firewall reloaded successfully."
    else
        echo "Failed to reload firewall."
    fi
}

# Main program
check_root
check_firewalld

while true
do
    echo
    echo "========================================"
    echo "     APACHE FIREWALL MANAGEMENT TOOL"
    echo "========================================"
    echo "1. Check Firewall Status"
    echo "2. Start Firewall"
    echo "3. Stop Firewall"
    echo "4. Enable Firewall at Boot"
    echo "5. Disable Firewall at Boot"
    echo "6. Allow HTTP (Port 80)"
    echo "7. Allow HTTPS (Port 443)"
    echo "8. Remove HTTP Service"
    echo "9. Remove HTTPS Service"
    echo "10. Display Firewall Rules"
    echo "11. Reload Firewall"
    echo "12. Exit"
    echo "========================================"

    read -rp "Enter your choice: " CHOICE

    case "$CHOICE" in
        1) firewall_status ;;
        2) start_firewall ;;
        3) stop_firewall ;;
        4) enable_firewall ;;
        5) disable_firewall ;;
        6) allow_http ;;
        7) allow_https ;;
        8) remove_http ;;
        9) remove_https ;;
        10) display_rules ;;
        11) reload_firewall ;;
        12)
            echo "Exiting Firewall Management Tool."
            exit 0
            ;;
        *)
            echo "Invalid choice. Please try again."
            ;;
    esac
done

