#!/usr/bin/env bash
set -euo pipefail

INSTALL_DIR="/opt/games/server"

echo "--------------------------------------------------"
echo " SteamCMD update/install"
echo " Game: s&box Dedicated Server"
echo " AppID: ${GNP_STEAM_APP_ID}"
echo " Install dir: ${INSTALL_DIR}"
echo "--------------------------------------------------"

VALIDATE_ARG=""
if [ "${GNP_VALIDATE_FILES}" = "true" ]; then
    VALIDATE_ARG="validate"
fi

BETA_ARGS=()
if [ -n "${GNP_STEAM_BETA}" ]; then
    BETA_ARGS+=("-beta" "${GNP_STEAM_BETA}")
fi

if [ "${GNP_STEAM_USER}" = "anonymous" ]; then
    /opt/steam/steamcmd.sh \
        +force_install_dir "${INSTALL_DIR}" \
        +login anonymous \
        +app_update "${GNP_STEAM_APP_ID}" "${BETA_ARGS[@]}" ${VALIDATE_ARG} \
        +quit
else
    /opt/steam/steamcmd.sh \
        +force_install_dir "${INSTALL_DIR}" \
        +login "${GNP_STEAM_USER}" "${GNP_STEAM_PASSWORD}" \
        +app_update "${GNP_STEAM_APP_ID}" "${BETA_ARGS[@]}" ${VALIDATE_ARG} \
        +quit
fi
