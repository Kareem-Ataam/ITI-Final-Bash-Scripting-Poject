show_usr_grp_ops_mgmt_menu() {
    BOLD_GREEN='\033[1;32m'
    RESET='\033[0m'
    printf "${BOLD_GREEN}"
    echo "============================="
    echo "User-Group Operations Menu"
    echo "============================="
    echo "1) Add a user to a group"
    echo "2) Remove a user from a group"
    echo "3) Show all groups a user belongs to"
    echo "4) Transfer user from one group to another"
    echo "5) Back to Main Menu"
}

add_user_to_group () {
    read -p "Enter the username to add to a group: " username
    read -p "Enter the group name to add the user to: " groupname
    if id "$username" &>/dev/null; then
        if getent group "$groupname" > /dev/null 2>&1; then
            usermod -aG "$groupname" "$username"
            if [ $? -eq 0 ]; then
                display_message "✅ User '$username' added to group '$groupname' successfully. ✅"
                clear
            else
                display_message "❌ Failed to add user '$username' to group '$groupname'. ❌"
            fi
        else
            display_message "❌ Group '$groupname' does not exist. ❌"
            clear
        fi
    else
        display_message "❌ User '$username' does not exist. ❌"
        clear
    fi
}
remove_user_from_group () {
    read -p "Enter the username to remove from a group: " username
    read -p "Enter the group name to remove the user from: " groupname
    if id "$username" &>/dev/null; then
        if getent group "$groupname" > /dev/null 2>&1; then
            gpasswd -d "$username" "$groupname"
            if [ $? -eq 0 ]; then
                display_message "✅ User '$username' removed from group '$groupname' successfully. ✅"
                clear
            else
                display_message "❌ Failed to remove user '$username' from group '$groupname'. ❌"
            fi
        else
            display_message "❌ Group '$groupname' does not exist. ❌"
            clear
        fi
    else
        display_message "❌ User '$username' does not exist. ❌"
        clear
    fi
}
show_user_groups() {
    read -p "Enter the username to show groups: " username
    printf "\033[1;33m"
    if id "$username" &>/dev/null; then
        groups=$(id -nG "$username")
        echo -e "\nUser '$username' belongs to the following groups: $groups"
        echo
    else
        display_message "❌ User '$username' does not exist. ❌"
        clear
    fi
    printf "${RESET}"
}
transfer_user_group() {
    read -p "Enter the username to transfer: " username
    read -p "Enter the current group name: " current_group
    read -p "Enter the new group name: " new_group
    if id "$username" &>/dev/null; then
        if getent group "$current_group" > /dev/null 2>&1 && getent group "$new_group" > /dev/null 2>&1; then
            gpasswd -d "$username" "$current_group"
            usermod -aG "$new_group" "$username"
            if [ $? -eq 0 ]; then
                display_message "✅ User '$username' transferred from group '$current_group' to '$new_group' successfully. ✅"
                clear
            else
                display_message "❌ Failed to transfer user '$username' to group '$new_group'. ❌"
            fi
        else
            display_message "❌ One or both groups do not exist. ❌"
            clear
        fi
    else
        display_message "❌ User '$username' does not exist. ❌"
        clear
    fi
}
usr_grp_ops_management_menu () {
    PS3="Enter your choice>> "
    select usr_grp_mgmt_option in "Add a user to a group" "Remove a user from a group" "Show all groups a user belongs to"\
    "Transfer user from one group to another" "Back to Main Menu"
    do
        case $usr_grp_mgmt_option in
            "Add a user to a group" )
                add_user_to_group
                show_usr_grp_ops_mgmt_menu
                echo 
                ;;
            "Remove a user from a group" )
                remove_user_from_group
                show_usr_grp_ops_mgmt_menu
                echo 
                ;;
            "Show all groups a user belongs to")
                show_user_groups
                show_usr_grp_ops_mgmt_menu
                echo 
                ;;  
            "Transfer user from one group to another" )
                transfer_user_group
                show_usr_grp_ops_mgmt_menu
                echo 
                ;;
            "Back to Main Menu" )
                clear
                break;;
            *)
                echo "Invalid Option, Try again"
                ;;
        esac
    done
}