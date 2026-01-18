#!/bin/bash

source ./shared.sh

# This script sets up the tldr command line tool by downloading the latest version
# and placing it in /usr/local/bin for global access.

if command -v tldr
then
    print_result_message "tldr is already installed." "_"
else
    echo "tldr not found. Installing..."
    pipx install tldr
    print_result_message "tldr has been installed successfully." "Failed to install tldr."
    exit $?
fi
