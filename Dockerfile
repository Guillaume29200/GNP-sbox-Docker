FROM debian:12

ENV DEBIAN_FRONTEND=noninteractive

RUN dpkg --add-architecture i386 && \
    apt-get update && \
    apt-get install -y --no-install-recommends \
        ca-certificates \
        wget \
        curl \
        tar \
        unzip \
        gosu \
        procps \
        libicu72 \
        libssl3 \
        libcurl4 \
        libstdc++6 \
        zlib1g \
        lib32gcc-s1 \
        lib32stdc++6 && \
    rm -rf /var/lib/apt/lists/*

# Install Microsoft .NET runtime
RUN wget https://packages.microsoft.com/config/debian/12/packages-microsoft-prod.deb -O /tmp/packages-microsoft-prod.deb && \
    dpkg -i /tmp/packages-microsoft-prod.deb && \
    rm /tmp/packages-microsoft-prod.deb && \
    apt-get update && \
    apt-get install -y --no-install-recommends dotnet-runtime-8.0 aspnetcore-runtime-8.0 && \
    rm -rf /var/lib/apt/lists/*

RUN mkdir -p /opt/steam /opt/games/server /opt/games/config /opt/games/logs && \
    useradd -m -u 1000 -s /bin/bash gnp && \
    chown -R gnp:gnp /opt/steam /opt/games

USER gnp
WORKDIR /opt/steam

RUN wget -q https://steamcdn-a.akamaihd.net/client/installer/steamcmd_linux.tar.gz && \
    tar -xzf steamcmd_linux.tar.gz && \
    rm steamcmd_linux.tar.gz

USER root

COPY scripts/ /scripts/
RUN chmod +x /scripts/*.sh

# ----------------------------
# GNP Standard Variables
# ----------------------------
ENV GNP_TZ="Europe/Paris"
ENV GNP_PUID="1000"
ENV GNP_PGID="1000"

ENV GNP_STEAM_APP_ID="1892930"
ENV GNP_STEAM_USER="anonymous"
ENV GNP_STEAM_PASSWORD=""
ENV GNP_GAME_UPDATE="true"
ENV GNP_VALIDATE_FILES="true"
ENV GNP_STEAM_BETA=""

ENV GNP_SERVER_NAME="GNP sbox Server"
ENV GNP_GAME_PACKAGE="facepunch.sandbox"
ENV GNP_MAP_PACKAGE="facepunch.flatgrass"

ENV GNP_GAME_PORT="27015"
ENV GNP_QUERY_PORT="27016"
ENV GNP_STEAM_GSLT=""

ENV GNP_PROJECT_PATH=""
ENV GNP_SERVER_EXE="sbox-server.exe"
ENV GNP_START_ARGS=""

WORKDIR /opt/games/server

EXPOSE 27015/udp
EXPOSE 27016/udp

HEALTHCHECK --interval=30s --timeout=10s --start-period=120s --retries=3 CMD /scripts/healthcheck.sh

ENTRYPOINT ["/scripts/entrypoint.sh"]
