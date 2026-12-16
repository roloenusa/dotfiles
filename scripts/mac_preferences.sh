#!/bin/bash
set -euo pipefail
# set -x # uncomment to print all commands as they happen

echo "==========="
echo "= Preferences"
echo "==========="

# Display the path on the finder
defaults write com.apple.finder ShowPathbar -bool true

# Enable tap-click
defaults write com.apple.AppleMultitouchTrackpad Clicking -bool true

# Disable natural scrolling
defaults write -g com.apple.swipescrolldirection -bool NO

# Setup the preferences for vscode
mkdir -p $HOME/Library/Application\ Support/Code/User/
cp $(chezmoi source-path)/preferences/vscode_settings.json $HOME/Library/Application\ Support/Code/User/settings.json

# Setup projects folder:
mkdir -p $HOME/projects/personal

# Setup Rust and Cargo
curl https://sh.rustup.rs -sSf | sh

echo "Mac configurations may require a system restart"
