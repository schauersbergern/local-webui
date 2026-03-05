# Open WebUI + Ollama (Docker)

Diese Konfiguration stellt eine lokale Open-WebUI-Instanz in Docker bereit.
Ollama laeuft nativ auf deinem Mac (fuer bessere Performance) und wird aus Open WebUI angebunden.

## Voraussetzungen

- Docker Desktop oder Docker Engine
- Docker Compose v2

## Start

1. Ollama nativ installieren:

```bash
brew install ollama
```

2. Ollama als lokalen Dienst starten:

```bash
brew services start ollama
```

3. Performance-Tuning fuer native Ollama anwenden:

```bash
bash scripts/tune-native-ollama.sh
```

4. Lokales Modell ziehen:

```bash
ollama pull qwen3.5:4b
```

5. Open WebUI in Docker starten:

```bash
docker compose up -d
```

6. Open WebUI oeffnen:

- http://localhost:3000

## Gewuenschte Modelle (bereits vorkonfiguriert)

- Lokal (Ollama): `qwen3.5:4b`
- Cloud (OpenRouter): `moonshotai/kimi-k2.5`

Hinweis: Trage vor dem Start einen gueltigen OpenRouter-Key in `.env` bei
`OPENAI_API_KEYS` ein, damit Kimi in Open WebUI verfuegbar ist.

## Standard-Ports

- Open WebUI: `3000`
- Ollama API (nativ auf Mac): `11434`

## Modelle anpassen

In `.env` den Wert `OLLAMA_MODELS` anpassen, mehrere Modelle mit Leerzeichen trennen:

```env
OLLAMA_MODELS=qwen3.5:4b
```

Danach lokal erneut ziehen:

```bash
ollama pull <modellname>
```

## Native Ollama Performance

Das Skript `scripts/tune-native-ollama.sh` setzt folgende persistente LaunchAgent-Variablen:

- `OLLAMA_FLASH_ATTENTION=1`
- `OLLAMA_KV_CACHE_TYPE=q8_0`
- `OLLAMA_KEEP_ALIVE=-1`
- `OLLAMA_NUM_PARALLEL=1`
- `OLLAMA_MAX_LOADED_MODELS=1`
- `OLLAMA_CONTEXT_LENGTH=4096`

Die Werte sind auf niedrige Latenz fuer interaktiven Single-User-Chat optimiert.

Cloud-Modell (Kimi) in Open WebUI:

- `OPENAI_API_BASE_URLS=https://openrouter.ai/api/v1`
- `OPENAI_API_KEYS=<dein-openrouter-key>`
- Modell-ID: `moonshotai/kimi-k2.5`

## Hilfreiche Befehle

```bash
# Logs anzeigen
docker compose logs -f

# Laufende Container stoppen
docker compose down

# Lokale Ollama-Modelle anzeigen
ollama list
```
