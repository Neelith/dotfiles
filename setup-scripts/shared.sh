#!/bin/bash

# This script contains shared functions.

print_result_message() {

    if [ $# -ne 2 ]; then
        echo "print_result_message requires exactly 2 arguments: success_message and failure_message."
        return 1
    fi

    local success_message="$1"
    local failure_message="$2"
    
    if [ $? -ne 0 ]; then
        echo "$failure_message"
    else
        echo "$success_message"
    fi
}

apt_install_package() {
    if ! dpkg -s "$1" &> $LOGS_FILE; then
        sudo apt install -y "$1"
        print_result_message "$1 has been installed successfully." "Failed to install $1."
        return $?
    else
        print_result_message "$1 is already installed." "_"
        return 0
    fi
}

flatpak_install_package() {
    if ! flatpak list | grep -q "$1"; then
        flatpak install -y "$1"
        print_result_message "$1 has been installed successfully via Flatpak." "Failed to install $1 via Flatpak."
        return $?
    else
        print_result_message "$1 is already installed via Flatpak." "_"
        return 0
    fi
}