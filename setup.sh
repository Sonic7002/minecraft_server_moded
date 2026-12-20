
#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")"

echo "Setting up Minecraft NeoForge server environment..."

# Configuration
MINECRAFT_VERSION="1.21.11"
NEOFORGE_VERSION="21.11.48"

# Install dependencies
echo "Installing dependencies..."

apt update
apt install -y \
    curl \
    openjdk-21-jre-headless \
    tmux \
    python3 \
    python3-venv \
    python3-pip

# Verify Java
java -version

# Download NeoForge installer
echo "Downloading NeoForge ${NEOFORGE_VERSION}..."

curl -fL --retry 3 -o neoforge-installer.jar \
"https://maven.neoforged.net/releases/net/neoforged/neoforge/${NEOFORGE_VERSION}/neoforge-${NEOFORGE_VERSION}-installer.jar"

# Install NeoForge server
echo "Installing NeoForge server..."

java -jar neoforge-installer.jar --installServer

# Install Playit
echo "Installing Playit agent..."

curl -fL --retry 3 -o playit-linux-amd64 \
"https://builds.playit.gg/2.1.0/playit-linux-amd64"

chmod +x playit-linux-amd64

# Install Python dependencies
echo "Setting up Python environment..."

python3 -m venv .venv

.venv/bin/python -m pip install --upgrade pip
.venv/bin/python -m pip install -r requirements.txt

# Fetch latest world
echo "Fetching latest world..."

read -r -p "Do you want to download the latest world? [y/N]: " choice

if [[ "$choice" =~ ^[Yy]$ ]]; then
    .venv/bin/python download.py
else
    echo "Skipping world download."
fi

# Final verification
echo ""
echo "=================================="
echo "NeoForge installation complete!"
echo "Minecraft: ${MINECRAFT_VERSION}"
echo "NeoForge: ${NEOFORGE_VERSION}"
echo "=================================="

echo "Java version:"
java -version

echo "Python version:"
python3 --version

echo ""
echo "Generated NeoForge launcher:"
ls -lh run.sh

echo "Setup complete!"
