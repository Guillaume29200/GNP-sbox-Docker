#!/usr/bin/env bash
set -euo pipefail

SERVER_DIR="/opt/games/server"
EXE_PATH="${SERVER_DIR}/${GNP_SERVER_EXE}"

echo "--------------------------------------------------"
echo " Starting s&box Dedicated Server"
echo " Server dir: ${SERVER_DIR}"
echo " Exe: ${EXE_PATH}"
echo " Game: ${GNP_GAME_PACKAGE}"
echo " Map: ${GNP_MAP_PACKAGE}"
echo " Port: ${GNP_GAME_PORT}"
echo " Query: ${GNP_QUERY_PORT}"
echo "--------------------------------------------------"

if [ ! -f "${EXE_PATH}" ]; then
    echo "ERROR: Cannot find ${EXE_PATH}"
    echo "SteamCMD update may have failed or s&box server structure changed."
    find "${SERVER_DIR}" -maxdepth 3 -type f | sort || true
    exit 10
fi

ARGS=()

if [ -n "${GNP_PROJECT_PATH}" ]; then
    ARGS+=("${GNP_PROJECT_PATH}")
else
    ARGS+=("+game")
    ARGS+=("${GNP_GAME_PACKAGE}")
    if [ -n "${GNP_MAP_PACKAGE}" ]; then
        ARGS+=("${GNP_MAP_PACKAGE}")
    fi
fi

ARGS+=("+hostname")
ARGS+=("${GNP_SERVER_NAME}")
ARGS+=("+port")
ARGS+=("${GNP_GAME_PORT}")
ARGS+=("+net_query_port")
ARGS+=("${GNP_QUERY_PORT}")

if [ -n "${GNP_STEAM_GSLT}" ]; then
    ARGS+=("+net_game_server_token")
    ARGS+=("${GNP_STEAM_GSLT}")
fi

if [ -n "${GNP_START_ARGS}" ]; then
    # shellcheck disable=SC2206
    EXTRA_ARGS=( ${GNP_START_ARGS} )
    ARGS+=("${EXTRA_ARGS[@]}")
fi

cd "${SERVER_DIR}"
chmod +x "./${GNP_SERVER_EXE}" 2>/dev/null || true

echo "Launch command:"
printf '%q ' "./${GNP_SERVER_EXE}"
printf '%q ' "${ARGS[@]}"
echo

exec "./${GNP_SERVER_EXE}" "${ARGS[@]}"
