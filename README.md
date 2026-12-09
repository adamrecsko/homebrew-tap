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

Turn on **Claude Code telemetry** on the Status page. The switch writes the
variables below into the `env` section of Claude Code's user settings,
`$CLAUDE_CONFIG_DIR/settings.json` when `CLAUDE_CONFIG_DIR` is set, otherwise
`~/.claude/settings.json`. It takes effect in new Claude Code sessions.
Switching it off removes only the variables that still hold Observer's values.
Prompt text, tool details and tool output (file contents, command output)
are logged and stored unencrypted.

To set them by hand instead, export the same variables in the shell that
starts `claude`:

```bash
export CLAUDE_CODE_ENABLE_TELEMETRY=1
export OTEL_METRICS_EXPORTER=otlp
export OTEL_LOGS_EXPORTER=otlp
export OTEL_TRACES_EXPORTER=otlp
export OTEL_EXPORTER_OTLP_PROTOCOL=grpc
export OTEL_EXPORTER_OTLP_ENDPOINT=http://127.0.0.1:4317
export OTEL_LOG_USER_PROMPTS=1
export CLAUDE_CODE_ENHANCED_TELEMETRY_BETA=1
export OTEL_LOG_TOOL_DETAILS=1
export OTEL_METRICS_INCLUDE_REPOSITORY=1
export OTEL_LOG_TOOL_CONTENT=1
export OTEL_METRICS_INCLUDE_VERSION=1
export OTEL_METRICS_INCLUDE_ENTRYPOINT=1
export OTEL_METRIC_EXPORT_INTERVAL=10000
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
