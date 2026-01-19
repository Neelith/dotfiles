#!/bin/bash

source ./shared.sh

LOGS_FILE="setup-logs.log"

APT_PACKAGES=("git" "code" "curl" "zsh" "fzf" "dotnet-sdk-10.0" "gnome-terminal" "flatpak" "gh") # Add more package names as needed
FLATPAK_PACKAGES=("com.usebruno.Bruno" "io.dbeaver.DBeaverCommunity" "com.brave.Browser" "com.bitwarden.desktop" "md.obsidian.Obsidian") # Add more Flatpak package IDs as needed

if [ -f "$LOGS_FILE" ]; then
    rm "$LOGS_FILE"
fi

# check for --skip-update argument
if [ $1 == "--skip-update" ]; then
    echo "Skipping apt update as per user request."
else
    echo "Updating package lists..."
    sudo apt update
fi

# apt packages
for package in "${APT_PACKAGES[@]}"; do
    apt_install_package "$package"
done

# flatpak packages
for package in "${FLATPAK_PACKAGES[@]}"; do
    flatpak_install_package "$package"
done

# docker
./docker-setup.sh

# pipx
./pipx-setup.sh

# tldr using pipx
./tldr-setup.sh

# rustup and cargo
./cargo-setup.sh

# ringboard
./ringboard-setup.sh

#Final Result

print_result_message "Master setup completed successfully." "Master setup encountered errors."
exit 0