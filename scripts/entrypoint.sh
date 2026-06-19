#!/usr/bin/env bash
set -euo pipefail

echo "=================================================="
echo " GNP s&box Dedicated Server"
echo " Standardized Docker Image"
echo "=================================================="

export GNP_TZ="${GNP_TZ:-${gnp_tz:-Europe/Paris}}"
export GNP_PUID="${GNP_PUID:-${gnp_puid:-1000}}"
export GNP_PGID="${GNP_PGID:-${gnp_pgid:-1000}}"

export GNP_STEAM_APP_ID="${GNP_STEAM_APP_ID:-${gnp_steam_app_id:-1892930}}"
export GNP_STEAM_USER="${GNP_STEAM_USER:-${gnp_steam_user:-anonymous}}"
export GNP_STEAM_PASSWORD="${GNP_STEAM_PASSWORD:-${gnp_steam_password:-}}"
export GNP_GAME_UPDATE="${GNP_GAME_UPDATE:-${gnp_game_update:-true}}"
export GNP_VALIDATE_FILES="${GNP_VALIDATE_FILES:-${gnp_validate_files:-true}}"
export GNP_STEAM_BETA="${GNP_STEAM_BETA:-${gnp_steam_beta:-}}"

export GNP_SERVER_NAME="${GNP_SERVER_NAME:-${gnp_server_name:-GNP sbox Server}}"
export GNP_GAME_PACKAGE="${GNP_GAME_PACKAGE:-${gnp_game_package:-facepunch.sandbox}}"
export GNP_MAP_PACKAGE="${GNP_MAP_PACKAGE:-${gnp_map_package:-facepunch.flatgrass}}"

export GNP_GAME_PORT="${GNP_GAME_PORT:-${gnp_game_port:-27015}}"
export GNP_QUERY_PORT="${GNP_QUERY_PORT:-${gnp_query_port:-27016}}"
export GNP_STEAM_GSLT="${GNP_STEAM_GSLT:-${gnp_steam_gslt:-}}"

export GNP_PROJECT_PATH="${GNP_PROJECT_PATH:-${gnp_project_path:-}}"
export GNP_SERVER_EXE="${GNP_SERVER_EXE:-${gnp_server_exe:-sbox-server.exe}}"
export GNP_START_ARGS="${GNP_START_ARGS:-${gnp_start_args:-}}"

ln -snf "/usr/share/zoneinfo/${GNP_TZ}" /etc/localtime || true
echo "${GNP_TZ}" > /etc/timezone || true

if [ "$(id -u gnp)" != "${GNP_PUID}" ]; then
    usermod -u "${GNP_PUID}" gnp
fi

if [ "$(id -g gnp)" != "${GNP_PGID}" ]; then
    groupmod -g "${GNP_PGID}" gnp
fi

chown -R gnp:gnp /opt/steam /opt/games

if [ "${GNP_GAME_UPDATE}" = "true" ]; then
    gosu gnp /scripts/steam-update.sh
fi

exec gosu gnp /scripts/start-server.sh
