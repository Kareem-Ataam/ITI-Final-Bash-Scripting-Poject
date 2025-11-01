show_group_mgmt_menu() {
    BOLD_GREEN='\033[1;32m'
    RESET='\033[0m'
    printf "${BOLD_GREEN}"
    echo "============================="
    echo "Group Management Menu"
    echo "============================="
    echo "1) Create a new group"
    echo "2) Delete a group"
    echo "3) Rename a group"
    echo "4) List all groups"
    echo "5) Show members of a specific group"
    echo "6) Back to Main Menu"
}

group_creation() {
    read -p "Enter the group name to create: " groupname
    if getent group "$groupname" > /dev/null 2>&1; then
        display_message "❌ Group '$groupname' already exists. ❌"
        clear
    else
        groupadd "$groupname"
        if [ $? -eq 0 ]; then
            display_message "✅ Group '$groupname' created successfully. ✅"
            clear
        else
            display_message "❌ Failed to create group '$groupname'. ❌"
        fi
    fi
}
group_deletion() {
    read -p "Enter the group name to delete: " groupname
    if getent group "$groupname" > /dev/null 2>&1; then
        groupdel "$groupname"
        if [ $? -eq 0 ]; then
            display_message "✅ Group '$groupname' deleted successfully. ✅"
            clear
        else
            display_message "❌ Failed to delete group '$groupname'. ❌"
        fi
    else
        display_message "❌ Group '$groupname' does not exist. ❌"
        clear
    fi
}
group_modification() {
    read -p "Enter the current group name to rename: " groupname
    if getent group "$groupname" > /dev/null 2>&1; then
        read -p "Enter the new group name: " new_groupname
        groupmod -n "$new_groupname" "$groupname"
        if [ $? -eq 0 ]; then
            display_message "✅ Group '$groupname' renamed to '$new_groupname' successfully. ✅"
            clear
        else
            display_message "❌ Failed to rename group '$groupname'. ❌"
        fi
    else
        display_message "❌ Group '$groupname' does not exist. ❌"
        clear
    fi
}
group_listing () {
    echo "Listing all groups:"
    cut -d: -f1 /etc/group
    echo
}

group_members_listing () {
    read -p "Enter the group name to show members: " groupname
    printf "\033[1;33m"
    if getent group "$groupname" > /dev/null 2>&1; then
        members=$(getent group "$groupname" | cut -d: -f4)
        if [ -z "$members" ]; then
            echo -e "\nGroup '$groupname' has no members."
        else
            echo -e "\nMembers of group '$groupname': $members"
        fi
        echo
    else
        display_message "❌ Group '$groupname' does not exist. ❌"
        clear
    fi
    printf "${RESET}"
}
group_management_menu () {
    PS3="Enter your choice>> "
    select grp_mgmt_option in "Create a new group" "Delete a group" "Rename a group"\
    "List all groups" "Show members of a specific group" "Back to Main Menu"
    do
        case $grp_mgmt_option in
            "Create a new group" )
                group_creation
                show_group_mgmt_menu
                echo 
                ;;
            "Delete a group" )
                group_deletion
                show_group_mgmt_menu
                echo 
                ;;
            "Rename a group")
                group_modification
                show_group_mgmt_menu
                echo 
                ;;  
            "List all groups" )
                group_listing
                show_group_mgmt_menu
                echo 
                ;;
            "Show members of a specific group" )
                group_members_listing
                show_group_mgmt_menu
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