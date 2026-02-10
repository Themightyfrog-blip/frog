#!/bin/bash

# Define where we want to permanently install the app
INSTALL_DIR="/opt/frog-monitor"
BIN_DIR="/usr/local/bin"

echo "🐸 INSTALLING FROG MONITOR PRO..."
echo "-----------------------------------"

# 1. Check for Root (We need sudo to copy to /opt)
if [ "$EUID" -ne 0 ]; then
  echo "❌ Please run with sudo: sudo bash install.sh"
  exit 1
fi

# 2. Check dependencies
if ! command -v python3 &> /dev/null; then
    echo "❌ Error: Python 3 is not installed."
    exit 1
fi

# 3. Create the installation directory
echo "-> Creating installation directory at $INSTALL_DIR..."
mkdir -p "$INSTALL_DIR"

# 4. Copy all python files there
echo "-> Copying program files..."
cp ./*.py "$INSTALL_DIR/"

# 5. Make the main script executable
chmod +x "$INSTALL_DIR/dashboard.py"

# 6. Create the 'frog' command (Link to the COPY, not the original)
echo "-> Creating 'frog' system command..."
ln -sf "$INSTALL_DIR/dashboard.py" "$BIN_DIR/frog"

echo "-----------------------------------"
echo "✅ SUCCESS! Frog Monitor is installed."
echo "You can now delete this folder. The app is safe in $INSTALL_DIR."
echo "Type 'frog' to run it."