# Observer Homebrew tap

Observer is a local telemetry debugger for AI agents, starting with Claude
Code. It receives OpenTelemetry (OTLP gRPC) traces, logs and metrics on
`127.0.0.1:4317`, stores them locally, and shows them in a desktop window.
It is a macOS-only proof of concept for Apple Silicon.

## Install

```bash
brew install adamrecsko/tap/observer
```

Start it:

```bash
observer
```

Observer receives telemetry only while its window is open.

## Point Claude Code at Observer

Set these in the shell that starts `claude` (traces are a Claude Code beta):

```bash
export CLAUDE_CODE_ENABLE_TELEMETRY=1
export CLAUDE_CODE_ENHANCED_TELEMETRY_BETA=1
export OTEL_METRICS_EXPORTER=otlp
export OTEL_LOGS_EXPORTER=otlp
export OTEL_TRACES_EXPORTER=otlp
export OTEL_EXPORTER_OTLP_PROTOCOL=grpc
export OTEL_EXPORTER_OTLP_ENDPOINT=http://127.0.0.1:4317
# Optional: include prompt text and tool inputs (stored unencrypted)
# export OTEL_LOG_USER_PROMPTS=1
# export OTEL_LOG_TOOL_DETAILS=1
```

## Files

| Path | Contents |
| :-- | :-- |
| `~/.observer/config.toml` | Configuration, read at startup. Created with commented defaults on first run. |
| `~/.observer/db/` | Stored telemetry. Delete it to start over. |
| `~/Library/Logs/Observer/` | Observer's own logs. |

`brew uninstall observer` leaves these in place.

This repository is published by Observer's release workflow; changes made here
are overwritten by the next release.
