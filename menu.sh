#!/bin/bash
# Menu-driven Maintenance Suite - Day 4 & 5
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
while true; do
    clear
    echo "==============================="
    echo "  🧰 System Maintenance Suite"
    echo "==============================="
    echo "1. Backup System Files"
    echo "2. Run System Update & Cleanup"
    echo "3. Monitor System Logs"
    echo "4. View Last Backup"
    echo "5. Exit"
    echo -n "Choose an option [1-5]: "
    read opt

    case $opt in
        1) bash "$SCRIPT_DIR/backup.sh"; read -p "Press Enter to continue..." ;;
        2) bash "$SCRIPT_DIR/update_cleanup.sh"; read -p "Press Enter to continue..." ;;
        3) bash "$SCRIPT_DIR/log_monitor.sh"; read -p "Press Enter to continue..." ;;
        4) ls -lh "$HOME/Backups"/*.tar.gz 2>/dev/null || echo "No backups found."; read -p "Press Enter to continue..." ;;
        5) echo "👋 Exiting suite. Goodbye!"; exit 0 ;;
        *) echo "Invalid option. Try again."; sleep 1 ;;
    esac
done
