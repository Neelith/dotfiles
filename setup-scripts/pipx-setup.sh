#!/bin/bash

source ./shared.sh

# This script sets up pipx by installing it if it's not already present on the system.


if command -v pipx 
then
    print_result_message "pipx is already installed." "_"
else
    print_result_message "pipx not found. Installing pipx..." "_"
    sudo apt install -y pipx
    sudo pipx ensurepath
    print_result_message "pipx has been installed successfully." "Failed to install pipx."
    exit $?
fi