#!/bin/bash

echo "1: Installing Neovim..."
echo "2: Installing Configurations files..."

read -p "Enter your choice (1 or 2): " choice

if [ $choice -eq 1 ]; then
    echo "Installing Neovim..."
    pkg install neovim -y
    echo "Finished installing Neovim!"
elif [ $choice -eq 2 ]; then
    echo "Installing Configuration files..."

    mkdir -p ~/.config
    cp -r nvim/ ~/.config/
    
    clear

    pkg update -y && pkg upgrade -y
    pkg install curl unzip ripgrep fd nodejs rust lua-language-server clang make nerd-fonts python termux-api -y

    echo "Installation complete!"
else
    echo "Invalid choice. Please run the script again and select either 1 or 2."
fi