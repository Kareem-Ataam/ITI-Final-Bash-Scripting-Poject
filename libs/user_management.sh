show_user_mgmt_menu() {
    BOLD_GREEN='\033[1;32m'
    RESET='\033[0m'
    printf "${BOLD_GREEN}"
    echo "============================="
    echo "User Management Menu"
    echo "============================="
    echo "1) Create a new user"
    echo "2) Delete a user"
    echo "3) Modify username"
    echo "4) Lock a user account"
    echo "5) Unlock a user account"
    echo "6) Change user password"
    echo "7) List all users"
    echo "8) Show details of a specific user"
    echo "9) Back to Main Menu"
}
user_creation() {
    read -p "Enter the username to create: " username
    if id "$username" &>/dev/null; then
        #echo -e "❌ User '$username' already exists.\n\n"
        display_message "❌ User '$username' already exists. ❌"
        clear
    else
        useradd "$username"
        if [ $? -eq 0 ]; then
            #echo "User '$username' created successfully."
            display_message "✅ User '$username' created successfully. ✅"
            clear
        else
            #echo "Failed to create user '$username'."
            display_message "❌ Failed to create user '$username'. ❌"
        fi
    fi
}
user_deletion() {
    read -p "Enter the username to delete: " username
    if id "$username" &>/dev/null; then
        userdel "$username"
        if [ $? -eq 0 ]; then
            #echo "User '$username' deleted successfully."
            display_message "✅ User '$username' deleted successfully. ✅"
            clear
        else
            #echo "Failed to delete user '$username'."
            display_message "❌ Failed to delete user '$username'. ❌"
        fi
    else
        #echo -e "❌ User '$username' does not exist.\n\n"
        display_message "❌ User '$username' does not exist. ❌"
        clear
    fi
}
username_modification() {
    read -p "Enter the username of the user to modify: " username
    if id "$username" &>/dev/null; then
        read -p "Enter the new username: " new_username
        usermod -l "$new_username" "$username"
        if [ $? -eq 0 ]; then
            #echo "User '$username' renamed to '$new_username' successfully."
            display_message "✅ User '$username' renamed to '$new_username' successfully. ✅"
            clear
        else
            #echo "Failed to rename user '$username'."
            display_message "❌ Failed to rename user '$username'. ❌"
        fi
    else
        #echo -e "❌ User '$username' does not exist.\n\n"
        display_message "❌ User '$username' does not exist. ❌"
        clear
    fi
}

user_locking () {
    read -p "Enter the username to lock: " username
    if id "$username" &>/dev/null; then
        passwd -l "$username"
        if [ $? -eq 0 ]; then
            #echo "User '$username' locked successfully."
            display_message "✅ User '$username' locked successfully. ✅"
            clear
        else
            #echo "Failed to lock user '$username'."
            display_message "❌ Failed to lock user '$username'. ❌"
        fi
    else
        #echo -e "❌ User '$username' does not exist.\n\n"
        display_message "❌ User '$username' does not exist. ❌"
        clear
    fi
}
user_unlocking () {
    read -p "Enter the username to unlock: " username
    if id "$username" &>/dev/null; then
        passwd -u "$username"
        if [ $? -eq 0 ]; then
            #echo "User '$username' unlocked successfully."
            display_message "✅ User '$username' unlocked successfully. ✅"
            clear
        else
            #echo "Failed to unlock user '$username'."
            display_message "❌ Failed to unlock user '$username'. ❌"
        fi
    else
        #echo -e "❌ User '$username' does not exist.\n\n"
        display_message "❌ User '$username' does not exist. ❌"
        clear
    fi
}
password_change () {
    read -p "Enter the username to change password: " username
    if id "$username" &>/dev/null; then
        passwd "$username"
        if [ $? -eq 0 ]; then
            #echo "Password for user '$username' changed successfully."
            display_message "✅ Password for user '$username' changed successfully. ✅"
            clear
        else
            #echo "Failed to change password for user '$username'."
            display_message "❌ Failed to change password for user '$username'. ❌"
        fi
    else
        #echo -e "❌ User '$username' does not exist.\n\n"
        display_message "❌ User '$username' does not exist. ❌"
        clear
    fi
}
user_listing () {
    echo "Listing all users:"
    cut -d: -f1 /etc/passwd
    echo
}

user_details () {
    read -p "Enter the username to show details: " username
    if id "$username" &>/dev/null; then
        printf "\033[1;33m"
        echo -e "\n==================================================="
        echo "Details for user '$username':"
        id "$username"
        echo "Home Directory: $(getent passwd "$username" | cut -d: -f6)"
        echo "Shell: $(getent passwd "$username" | cut -d: -f7)"
        echo "==================================================="
        printf "${RESET}"
        echo
    else
        #echo -e "❌ User '$username' does not exist.\n\n"
        display_message "❌ User '$username' does not exist. ❌"
        clear
    fi
}
user_management_menu () {
    PS3="Enter your choice>> "
    select usr_mgmt_option in "Create a new user" "Delete a user" "Modify username"\
    "Lock a user account" "Unlock a user account" "Change user password" "List all users" \
    "Show details of a specific user" "Back to Main Menu"
    do
        case $usr_mgmt_option in
            "Create a new user" )
                user_creation
                show_user_mgmt_menu
                echo 
                ;;
            "Delete a user" )
                user_deletion
                show_user_mgmt_menu
                echo 
                ;;
            "Modify username")
                username_modification
                show_user_mgmt_menu
                echo 
                ;;  
            "Unlock a user account" )
                user_unlocking
                show_user_mgmt_menu
                echo 
                ;;
            "Lock a user account" )
                user_locking
                show_user_mgmt_menu
                echo 
                ;;
            "Change user password" )
                password_change
                show_user_mgmt_menu
                echo 
                ;;
            "List all users" )
                user_listing
                show_user_mgmt_menu
                echo
                ;;
            "Show details of a specific user" )
                user_details
                show_user_mgmt_menu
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