
#!/bin/bash

# ==========================================
# Linux Service Management Automation Tool
# Author: Linux Administration Project
# ==========================================

LOG_DIR="logs"
LOG_FILE="$LOG_DIR/service-management.log"

# Create logs directory
mkdir -p "$LOG_DIR"

# Logging function
log_action() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" >> "$LOG_FILE"
}

# Root permission check
check_root() {
    if [[ $EUID -ne 0 ]]; then
        echo "Error: Please run this script using sudo."
        exit 1
    fi
}

# Validate service name
check_service() {
    read -rp "Enter service name (example: httpd, sshd): " SERVICE

    if [[ -z "$SERVICE" ]]; then
        echo "Error: Service name cannot be empty."
        return 1
    fi

    if ! systemctl cat "$SERVICE" >/dev/null 2>&1; then
        echo "Error: Service '$SERVICE' not found."
        log_action "FAILED - Service not found: $SERVICE"
        return 1
    fi

    return 0
}

# Check service status
service_status() {
    check_service || return
    systemctl status "$SERVICE" --no-pager
    log_action "Checked status: $SERVICE"
}

# Start service
start_service() {
    check_service || return
    if systemctl start "$SERVICE"; then
        echo "$SERVICE started successfully."
        log_action "Started service: $SERVICE"
    else
        echo "Failed to start $SERVICE."
        log_action "FAILED to start: $SERVICE"
    fi
}

# Stop service
stop_service() {
    check_service || return
    if systemctl stop "$SERVICE"; then
        echo "$SERVICE stopped successfully."
        log_action "Stopped service: $SERVICE"
    else
        echo "Failed to stop $SERVICE."
        log_action "FAILED to stop: $SERVICE"
    fi
}

# Restart service
restart_service() {
    check_service || return
    if systemctl restart "$SERVICE"; then
        echo "$SERVICE restarted successfully."
        log_action "Restarted service: $SERVICE"
    else
        echo "Failed to restart $SERVICE."
        log_action "FAILED to restart: $SERVICE"
    fi
}

# Enable service
enable_service() {
    check_service || return
    if systemctl enable "$SERVICE"; then
        echo "$SERVICE enabled at boot."
        log_action "Enabled service: $SERVICE"
    else
        echo "Failed to enable $SERVICE."
        log_action "FAILED to enable: $SERVICE"
    fi
}

# Disable service
disable_service() {
    check_service || return
    if systemctl disable "$SERVICE"; then
        echo "$SERVICE disabled at boot."
        log_action "Disabled service: $SERVICE"
    else
        echo "Failed to disable $SERVICE."
        log_action "FAILED to disable: $SERVICE"
    fi
}

# Reload service
reload_service() {
    check_service || return
    if systemctl reload "$SERVICE"; then
        echo "$SERVICE reloaded successfully."
        log_action "Reloaded service: $SERVICE"
    else
        echo "Failed to reload $SERVICE."
        log_action "FAILED to reload: $SERVICE"
    fi
}

# List running services
running_services() {
    echo "===== RUNNING SERVICES ====="
    systemctl list-units --type=service --state=running --no-pager
    log_action "Listed running services"
}

# List failed services
failed_services() {
    echo "===== FAILED SERVICES ====="
    systemctl --failed --no-pager
    log_action "Listed failed services"
}

# View service logs
view_logs() {
    check_service || return
    echo "===== RECENT LOGS: $SERVICE ====="
    journalctl -u "$SERVICE" -n 30 --no-pager
    log_action "Viewed logs: $SERVICE"
}

# Main menu
check_root

while true
do
    echo
    echo "======================================"
    echo "    LINUX SERVICE MANAGEMENT TOOL"
    echo "======================================"
    echo "1.  Check Service Status"
    echo "2.  Start Service"
    echo "3.  Stop Service"
    echo "4.  Restart Service"
    echo "5.  Enable Service"
    echo "6.  Disable Service"
    echo "7.  Reload Service"
    echo "8.  List Running Services"
    echo "9.  List Failed Services"
    echo "10. View Service Logs"
    echo "11. Exit"
    echo "======================================"

    read -rp "Enter your choice: " CHOICE

    case "$CHOICE" in
        1) service_status ;;
        2) start_service ;;
        3) stop_service ;;
        4) restart_service ;;
        5) enable_service ;;
        6) disable_service ;;
        7) reload_service ;;
        8) running_services ;;
        9) failed_services ;;
        10) view_logs ;;
        11)
            log_action "Exited Service Management Tool"
            echo "Exiting..."
            exit 0
            ;;
        *)
            echo "Invalid choice. Please try again."
            ;;
    esac
done

