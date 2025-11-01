#!/bin/bash

# ========================================
# User & Group Management Tool
# Author: Kareem Etaam
# Description: Menu-driven script to manage users and groups
# Requirements: Run as root
# Usage: sudo ./user_group_manager.sh
# ========================================

source "$(dirname "$0")/libs/user_management.sh"
source "$(dirname "$0")/libs/group_management.sh"
source "$(dirname "$0")/libs/user_group_management.sh"


display_message () {
    cols=$(tput cols)
    text_length=${#1}
    padding=$[(cols - text_length) / 2]

    # ANSI color codes
    BOLD_RED='\033[1;31m'
    RESET='\033[0m'

    printf "%*s${BOLD_RED}%s${RESET}" $padding "" "$1 "
    COUNTER=1
    while [[ $COUNTER -lt 8 ]]; do echo -n "."; sleep 0.5; COUNTER=$[$COUNTER+1]; done
    echo
}
show_main_menu () {
    BOLD_GREEN='\033[1;32m'
    RESET='\033[0m'
    printf "${BOLD_GREEN}"
    echo "============================="
    echo "User & Group Management"
    echo "============================="
    echo "1) User Management"
    echo "2) Group Management"
    echo "3) User-Group Operations"
    echo "4) Exit"
}


#Enforce the user of the script to run it with root privileges
if [ "$EUID" -ne 0 ]; then
  echo "This script must be run as root. Please run it using sudo or as the root user."
  exit 1
fi

clear
display_message "Welcome to the User/Group Management App"
PS3="Choose what kind of management you need>> "
BOLD_GREEN='\033[1;32m'
printf "${BOLD_GREEN}"
echo "============================="
echo "User & Group Management"
echo "============================="
select main_option in "User Management" "Group Management" "User-Group Operations" \
 "Exit"
do
    case $main_option in 
        "User Management")
            echo 
            user_management_menu
            PS3="Choose what kind of management you need>> "
            show_main_menu
            echo 
            ;;
        "Group Management")
            echo 
            group_management_menu
            PS3="Choose what kind of management you need>> "
            show_main_menu
            echo 
            ;;
        "User-Group Operations")
            echo 
            usr_grp_ops_management_menu
            PS3="Choose what kind of management you need>> "
            show_main_menu
            echo 
            ;;
        "Exit")
            display_message "Thank you for using our app"
            break;;
    esac
done        
