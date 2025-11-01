# Linux Menu-Driven User & Group Management Tool

A comprehensive Bash script for managing Linux users and groups through an interactive menu-driven interface.

## Features

### User Management

- Create new users
- Delete existing users
- Modify usernames
- Lock/unlock user accounts
- Change user passwords
- List all users
- Show detailed user information

### Group Management

- Create new groups
- Delete existing groups
- Rename groups
- List all groups
- Show group members

### User-Group Operations

- Add users to groups
- Remove users from groups
- Display all groups a user belongs to
- Transfer users between groups

## Requirements

- Linux operating system
- Root privileges (sudo access)
- Bash shell

## Installation

1. Clone this repository or download the script:

```sh
git clone https://github.com/Kareem-Ataam/ITI-Final-Bash-Scripting-Poject.git
```

2. Make the script executable:

```sh
chmod +x main.sh
```

## Usage

Run the script with root privileges:

```sh
sudo ./main.sh
```

The script will present an interactive menu with the following main options:

1. User Management
2. Group Management
3. User-Group Operations
4. Exit

## Security

- The script requires root privileges to execute
- All user/group operations are performed using standard Linux commands
- Input validation is implemented for user and group operations

## Testing and Verification

**_Here are some screens from the tool while it's running:_**
![First Screen Test](./images/first_screen.png)
![Second Screen Test](./images/second_screen.png)
![Final Screen Test](./images/final_greeting.png)

## Author

Kareem Etaam

**Note:** This tool modifies system users and groups. Use with caution in production environments.
