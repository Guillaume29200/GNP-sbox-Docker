# GNP s&box Docker - Standardized

Docker image for s&box Dedicated Server, optimized for GameNodePanel (GNP).

## Official info

The official s&box documentation says the dedicated server can be installed through SteamCMD with AppID `1892930`.

The Linux server runs with `.NET` and can be started using:

```bash
./sbox-server.exe +game facepunch.sandbox facepunch.flatgrass +hostname "My Dedicated Server"
```

## Standard GNP paths

```txt
/opt/steam           -> SteamCMD persistent directory
/opt/games/server    -> s&box dedicated server files
/opt/games/config    -> GNP config folder
/opt/games/logs      -> logs
```

## Volumes

```yaml
volumes:
  - ./data/server:/opt/games/server
  - ./data/config:/opt/games/config
  - ./data/logs:/opt/games/logs
  - ./data/steam:/opt/steam
```

## Build

```bash
docker build -t slymer29/gnp-sbox:latest .
```

## Push

```bash
docker push slymer29/gnp-sbox:latest
```

## Run

```bash
docker compose up -d
```
