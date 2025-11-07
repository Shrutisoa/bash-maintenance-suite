#!/bin/bash
# Menu-driven maintenance script

while true; do
    echo "=========================="
    echo "  System Maintenance Menu "
    echo "=========================="
    echo "1. Run Backup"
    echo "2. Run System Update"
    echo "3. Monitor System Logs"
    echo "4. Run All Tasks"
    echo "5. Exit"
    echo "=========================="
    read -p "Enter your choice [1-5]: " choice

    case $choice in
        1) ./backup.sh ;;
        2) ./update.sh ;;
        3) ./monitor.sh ;;
        4) ./main.sh ;;
        5) echo "Exiting..."; break ;;
        *) echo "Invalid choice. Please try again." ;;
    esac
done
