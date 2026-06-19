# 🧱 s&box Dedicated Server - GNP Standard

Image Docker dédiée au serveur **s&box** (plateforme de jeu Source 2 de Facepunch), standardisée pour l'écosystème **GameNodePanel (GNP)**.

s&box dispose d'un **serveur Linux natif** (.NET) — **aucun Wine**. Les fichiers serveur sont téléchargés via **SteamCMD** (anonyme).

---

## 📌 Informations serveur (sources officielles)

| Élément | Valeur |
|---|---|
| Jeu / plateforme | s&box (Facepunch) |
| Steam AppID (**serveur**) | `1892930` |
| ⚠️ Ne pas confondre | `590830` = client (≈30 Go, inutile pour un serveur) |
| Linux natif | ✅ Oui (.NET, pas de Wine) |
| Runtime Docker | .NET 8 + ASP.NET Core (packages Microsoft) |
| Exécutable | `sbox-server.exe` (lancé directement sous Linux) |
| Port jeu | `27015/udp` |
| Port query | `27016/udp` |
| Download SteamCMD | anonyme ✓ |

> Sources : doc officielle s&box (Dedicated Servers) + XGamingServer. Lancement : `./sbox-server.exe +game <package> [<map>] +hostname … +port … +net_query_port …`.

---

## 🚀 Fonctionnalités GNP

- Installation / mise à jour automatique via SteamCMD (app 1892930)
- Serveur **natif Linux** (pas de Wine, pas de Xvfb) — léger
- Choix du jeu/map par **package** (`facepunch.sandbox` / `facepunch.flatgrass`) ou d'un **projet local** (`.sbproj`)
- Support GSLT (token serveur Steam) optionnel
- Support branche `staging` via `GNP_STEAM_BETA`
- PUID/PGID configurable à l'exécution
- Variables GNP standardisées
- Healthcheck Docker intégré
- Compatible panel Docker GNP

---

## 📁 Structure GNP

```txt
/opt/steam          -> SteamCMD (persistant)
/opt/games/server   -> Fichiers du serveur s&box
/opt/games/config   -> Dossier de configuration GNP
/opt/games/logs     -> Logs
```

---

## ⚙️ Variables à mettre dans GNP

| Variable | Défaut | Description |
|---|---|---|
| `GNP_SERVER_NAME` | `GNP sbox Server` | Nom public du serveur (`+hostname`) |
| `GNP_GAME_PACKAGE` | `facepunch.sandbox` | Package du jeu (`+game`) |
| `GNP_MAP_PACKAGE` | `facepunch.flatgrass` | Package de la map (optionnel) |
| `GNP_PROJECT_PATH` | *(vide)* | Chemin d'un projet local `.sbproj` (remplace package/map si défini) |
| `GNP_GAME_PORT` | `27015` | Port de jeu (UDP) |
| `GNP_QUERY_PORT` | `27016` | Port query (UDP) |
| `GNP_STEAM_GSLT` | *(vide)* | Token serveur de jeu Steam (optionnel) |
| `GNP_STEAM_BETA` | *(vide)* | Branche Steam (`staging`…) optionnelle |
| `GNP_GAME_UPDATE` | `true` | Mise à jour au démarrage |
| `GNP_VALIDATE_FILES` | `true` | Validation des fichiers |
| `GNP_STEAM_USER` / `GNP_STEAM_PASSWORD` | `anonymous` | Normalement inutile (dépôt anonyme) |
| `GNP_SERVER_EXE` | `sbox-server.exe` | Exécutable serveur |
| `GNP_START_ARGS` | *(vide)* | Arguments supplémentaires |
| `GNP_TZ` / `GNP_PUID` / `GNP_PGID` | std | Standard GNP |

---

## 🌐 Ports

```txt
27015/udp -> Game Port
27016/udp -> Query Port
```

---

## ▶️ Exemple docker-compose

```yaml
services:
  sbox:
    image: slymer29/gnp-sbox:latest
    container_name: gnp-sbox
    restart: unless-stopped
    ports:
      - "27015:27015/udp"
      - "27016:27016/udp"
    environment:
      GNP_SERVER_NAME: "Mon serveur s&box"
      GNP_GAME_PACKAGE: "facepunch.sandbox"
      GNP_MAP_PACKAGE: "facepunch.flatgrass"
      GNP_GAME_PORT: "27015"
      GNP_QUERY_PORT: "27016"
      GNP_GAME_UPDATE: "true"
      GNP_VALIDATE_FILES: "true"
    volumes:
      - ./data/steam:/opt/steam
      - ./data/server:/opt/games/server
      - ./data/config:/opt/games/config
      - ./data/logs:/opt/games/logs
```

---

## 🛑 Limites importantes

- Utiliser l'AppID **serveur** `1892930` (pas `590830` = client).
- Le premier démarrage télécharge les fichiers serveur (SteamCMD).
- s&box est en développement : les packages/paramètres peuvent évoluer.
- `GNP_GAME_UPDATE=false` désactive la mise à jour au démarrage.

---

## 🔥 Auteur

Image maintenue par **slymer29** pour l'écosystème **GameNodePanel (GNP)**.

**Sources :** [Doc officielle s&box — Dedicated Servers](https://sbox.game/dev/doc/networking/dedicated-servers/) · [XGamingServer s&box](https://xgamingserver.com/docs/sbox)
