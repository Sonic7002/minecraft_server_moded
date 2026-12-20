#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

curl -fL https://cdn.modrinth.com/data/8oi3bsk5/versions/qcBNpb1U/Terralith_1.21.11_v2.6.1_Neoforge.jar?mr_download_reason=standalone&mr_game_version=1.21.11&mr_loader=neoforge -o mods/Terralith.jar
curl -fL https://cdn.modrinth.com/data/XaDC71GB/versions/GXKf1eIb/lithostitched-1.7.2-neoforge-21.11.jar?mr_download_reason=standalone&mr_game_version=1.21.11&mr_loader=neoforge -o mods/LithoStitched.jar
curl -fL https://cdn.modrinth.com/data/LOpKHB2A/versions/z7behAlZ/waystones-neoforge-1.21.11-21.11.9.jar?mr_download_reason=standalone&mr_game_version=1.21.11&mr_loader=neoforge -o mods/Waystones.jar
curl -fL https://cdn.modrinth.com/data/MBAkmtvl/versions/tKWaiIeW/balm-neoforge-1.21.11-21.11.9.1.jar?mr_download_reason=standalone&mr_game_version=1.21.11&mr_loader=neoforge -o mods/Balm.jar
curl -fL https://cdn.modrinth.com/data/5sy6g3kz/versions/lkzLyXbV/bettercombat-neoforge-3.1.0%2B1.21.11.jar?mr_download_reason=standalone&mr_game_version=1.21.11&mr_loader=neoforge -o mods/BetterCombat.jar
curl -fL https://cdn.modrinth.com/data/ha1mEyJS/versions/v94kxJJD/PlayerAnimationLibNeoforge-1.1.13%2Bmc.1.21.11.jar?mr_download_reason=standalone&mr_game_version=1.21.11&mr_loader=neoforge -o mods/PlayerAnimationLib.jar
curl -fL https://cdn.modrinth.com/data/9s6osm5g/versions/hw4iXujV/cloth-config-21.11.169-neoforge.jar?mr_download_reason=standalone&mr_game_version=1.21.11&mr_loader=neoforge -o mods/ClothConfig.jar
