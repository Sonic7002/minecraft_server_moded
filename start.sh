
#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

# Configuration
MIN_RAM="2G"
MAX_RAM="6G"
SERVER_LAUNCHER="run.sh"

# Check dependencies
command -v java >/dev/null || {
    echo "Error: Java is not installed."
    exit 1
}

# Check NeoForge launcher
[[ -f "$SERVER_LAUNCHER" ]] || {
    echo "Error: $SERVER_LAUNCHER not found."
    echo "Run setup.sh first."
    exit 1
}

# Fix ownership and permissions
sudo chown -R "$(whoami):$(whoami)" .
chmod -R u+rwX .

# Accept Minecraft EULA
echo "eula=true" > eula.txt

# Configure JVM memory
cat > user_jvm_args.txt <<EOF
-Xms${MIN_RAM}
-Xmx${MAX_RAM}
EOF

# Make launcher executable
chmod +x "$SERVER_LAUNCHER"

echo "Starting NeoForge Minecraft server..."

# Start server
exec ./"$SERVER_LAUNCHER" nogui
