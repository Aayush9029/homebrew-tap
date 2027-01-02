---
name: ytrs
description: Inspect authorized media, choose a format and download video, audio or playlists with the native ytrs CLI. Use for noninteractive JSON output, batch transfers or a local HTTP API.
---

# ytrs

## Install

```sh
brew install aayush9029/tap/ytrs
ytrs --version
```

## Inspect and download

Use `--agent` for scripts. Inspect the link first, then use an available format ID or let ytrs choose. Keep stdout and stderr separate.

```sh
ytrs --agent -F "$url"
ytrs --agent -f "$format_id" -o '%(title)s [%(id)s].%(ext)s' "$url"
ytrs --agent -a links.txt --jobs 4 --download-archive finished.txt -o '%(id)s.%(ext)s'
```

- Without a destination, `--agent` returns compact metadata. With `-o PATH`, read the `saved` receipt and check the exit status. With `-o -`, stdout contains only media bytes.
- Use `ytrs --agent --ack -a -` for an open input pipe. Send one URL per line. Read through the numbered `done` event, including for playlists and skips. Check `failed` and `incomplete`, drain stderr for typed errors and check the final exit status. Exit status 1 means a runtime failure and 2 means invalid arguments.
- Use `--cookies PATH` with an authorized export. Scope private headers with `--auth-origin`. Keep credentials and raw signed URLs out of logs. Detailed `-J` output may contain those URLs.
- Use `ytrs --agent --serve --port 0` for repeated requests with job IDs. Read the `listening` event for the base URL. Open `/docs` for examples and `/openapi.json` for the schema. Shut down your server when finished.

See the [command guide](https://github.com/Aayush9029/ytrs/blob/main/docs/CLI.md), [API](https://github.com/Aayush9029/ytrs/blob/main/docs/HTTP.md) and [compatibility limits](https://github.com/Aayush9029/ytrs/blob/main/docs/COMPATIBILITY.md).
