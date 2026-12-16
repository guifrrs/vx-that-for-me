# VX That For Me

A Telegram bot that automatically converts Twitter/X and Reddit links for better embed support.

## Features

- Automatically detects Twitter/X status links and Reddit posts in messages
- Converts them to fixupx.com and vxreddit.com links for better embed previews
- Deletes original messages to keep chats clean
- Notifies users when a link is fixed

## Prerequisites

- Go 1.27 or later
- A Telegram bot token (get one from [@BotFather](https://t.me/botfather))

## Installation

1. Clone the repository:
```bash
git clone https://github.com/guifrrs/vx-that-for-me.git
cd vx-that-for-me
```

2. Create a `.env` file:
```bash
cp .env.example .env
```

3. Add your Telegram bot token to `.env`:
```
TELEGRAM_TOKEN=your_bot_token_here
```

4. Build and run:
```bash
go build -o main .
./main
```

## Docker

Build and run with Docker:

```bash
docker build -t vx-that-for-me .
docker run -e TELEGRAM_TOKEN=your_token_here vx-that-for-me
```

## Deploy

Merging to `main` deploys. CI (`.github/workflows/ci.yml`) checks formatting, runs `go vet` and the tests on every PR. After a merge it publishes `ghcr.io/guifrrs/vx-that-for-me` tagged `latest` and the commit SHA.

On the server the bot runs as a user Quadlet with `AutoUpdate=registry`. The unit, `vx-that-for-me.container`, lives in the dotfiles. `podman-auto-update.timer` checks for a new image every 15 minutes and restarts the container. The token goes in `~/.config/vx-that-for-me/env`. Logs: `journalctl --user -u vx-that-for-me`.

Only one instance may run per token. If two run at once, Telegram answers the second one's long polling with 409 Conflict.

## Usage

1. Add the bot to a Telegram group chat
2. Send a Twitter/X status link (e.g., `https://x.com/user/status/123456`) or a Reddit post link
3. The bot will:
   - Send a friendly message mentioning you
   - Reply with the fixed link
   - Delete your original message

## Development

| Command | Description |
|---------|-------------|
| `go test ./...` | Run all tests |
| `go test -run TestName ./...` | Run specific test |
| `go fmt ./...` | Format code |
| `go vet ./...` | Check for issues |
| `go mod tidy` | Clean up dependencies |

## Environment Variables

| Variable | Description | Required |
|----------|-------------|----------|
| `TELEGRAM_TOKEN` | Your Telegram bot token from @BotFather | Yes |

## License

MIT
