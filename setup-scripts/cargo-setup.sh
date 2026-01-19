#!/bin/bash

source ./shared.sh

# This script sets up rustup and cargo by installing it if it's not already present on the system.


if command -v rustup
then
    print_result_message "rustup and cargo already installed." "_"
else
    print_result_message "rustup not found. Installing rustup and cargo..." "_"
    curl https://sh.rustup.rs -sSf | sh
    print_result_message "rustup and cargo have been installed successfully." "Failed to install rustup and cargo."
    exit $?
fi