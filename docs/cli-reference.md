# OpenClaw CLI Reference

This document provides a comprehensive reference for all OpenClaw CLI commands, parameters, and usage examples.

## Table of Contents

- [Installation](#installation)
- [Quick Start](#quick-start)
- [Main Commands](#main-commands)
  - [`openclaw onboard`](#openclaw-onboard)
  - [`openclaw gateway`](#openclaw-gateway)
  - [`openclaw agent`](#openclaw-agent)
  - [`openclaw message send`](#openclaw-message-send)
  - [`openclaw pairing approve`](#openclaw-pairing-approve)
  - [`openclaw doctor`](#openclaw-doctor)
  - [`openclaw update`](#openclaw-update)
- [Advanced Configuration](#advanced-configuration)
- [Troubleshooting](#troubleshooting)
- [Examples](#examples)

## Installation

### Prerequisites
- **Node.js ≥ 22**
- **npm, pnpm, or bun** package manager

### Install OpenClaw
```bash
# Using npm
npm install -g openclaw@latest

# Using pnpm  
pnpm add -g openclaw@latest

# Using bun
bun add -g openclaw@latest
```

## Quick Start

The recommended way to get started is using the onboarding wizard:

```bash
openclaw onboard --install-daemon
```

This command:
- Guides you through setting up the gateway
- Configures your workspace
- Sets up channels and skills
- Installs the Gateway daemon (launchd/systemd user service)

## Main Commands

### `openclaw onboard`

Run the interactive onboarding wizard to set up OpenClaw.

#### Parameters
| Parameter | Description | Default |
|-----------|-------------|---------|
| `--install-daemon` | Install Gateway as a system daemon | `false` |
| `--help` | Show help information | |

#### Examples
```bash
# Basic setup
openclaw onboard

# Setup with daemon installation
openclaw onboard --install-daemon

# Re-run setup wizard
openclaw onboard
```

### `openclaw gateway`

Start the OpenClaw Gateway server.

#### Parameters
| Parameter | Description | Default |
|-----------|-------------|---------|
| `--port` | Port to run the gateway on | `18789` |
| `--verbose` | Enable verbose logging | `false` |
| `--help` | Show help information | |

#### Examples
```bash
# Start gateway on default port
openclaw gateway

# Start gateway on custom port with verbose logging
openclaw gateway --port 18789 --verbose

# Start gateway in background (if not running as daemon)
openclaw gateway --port 18789 &
```

### `openclaw agent`

Send a message directly to the OpenClaw assistant.

#### Parameters
| Parameter | Description | Default |
|-----------|-------------|---------|
| `--message` | Message to send to the assistant | Required |
| `--thinking` | Thinking level (`off`, `minimal`, `low`, `medium`, `high`, `xhigh`) | `medium` |
| `--model` | Model to use for this request | Configured default |
| `--help` | Show help information | |

#### Examples
```bash
# Basic message
openclaw agent --message "What's the weather today?"

# Message with high thinking level
openclaw agent --message "Analyze this code" --thinking high

# Message with specific model
openclaw agent --message "Help me debug" --model "anthropic/claude-opus-4-6"
```

### `openclaw message send`

Send a message to a specific channel or contact.

#### Parameters
| Parameter | Description | Default |
|-----------|-------------|---------|
| `--to` | Recipient identifier (phone number, username, etc.) | Required |
| `--message` | Message content | Required |
| `--channel` | Channel to send through (`whatsapp`, `telegram`, `slack`, etc.) | Auto-detect |
| `--help` | Show help information | |

#### Examples
```bash
# Send to WhatsApp contact
openclaw message send --to +1234567890 --message "Hello from OpenClaw"

# Send to Telegram user
openclaw message send --to @username --message "Check this out!" --channel telegram

# Send to Slack channel
openclaw message send --to "#general" --message "Daily update" --channel slack
```

### `openclaw pairing approve`

Approve a pairing request from an unknown sender.

#### Parameters
| Parameter | Description | Default |
|-----------|-------------|---------|
| `<channel>` | Channel name (`whatsapp`, `telegram`, etc.) | Required |
| `<code>` | Pairing code received from the sender | Required |
| `--help` | Show help information | |

#### Examples
```bash
# Approve WhatsApp pairing
openclaw pairing approve whatsapp ABC123

# Approve Telegram pairing  
openclaw pairing approve telegram XYZ789
```

### `openclaw doctor`

Run diagnostics and health checks on your OpenClaw installation.

#### Parameters
| Parameter | Description | Default |
|-----------|-------------|---------|
| `--fix` | Attempt to automatically fix detected issues | `false` |
| `--verbose` | Show detailed diagnostic information | `false` |
| `--help` | Show help information | |

#### Examples
```bash
# Run basic diagnostics
openclaw doctor

# Run diagnostics with automatic fixes
openclaw doctor --fix

# Run verbose diagnostics
openclaw doctor --verbose
```

### `openclaw update`

Update OpenClaw to a different development channel.

#### Parameters
| Parameter | Description | Default |
|-----------|-------------|---------|
| `--channel` | Channel to switch to (`stable`, `beta`, `dev`) | `stable` |
| `--help` | Show help information | |

#### Examples
```bash
# Switch to stable channel
openclaw update --channel stable

# Switch to beta channel
openclaw update --channel beta

# Switch to development channel
openclaw update --channel dev
```

## Advanced Configuration

### CLI Backends (Fallback Runtime)

OpenClaw supports local AI CLIs as text-only fallbacks when API providers fail.

#### Configuration Example
```json5
{
  agents: {
    defaults: {
      cliBackends: {
        "claude-cli": {
          command: "/opt/homebrew/bin/claude",
        },
        "codex-cli": {
          command: "codex",
        }
      }
    }
  }
}
```

#### Usage
```bash
# Use Claude CLI as fallback
openclaw agent --message "hi" --model claude-cli/opus-4-6

# Use Codex CLI as fallback  
openclaw agent --message "hi" --model codex-cli/gpt-5-3-codex
```

## Troubleshooting

### Common Issues

#### 1. CLI Not Found
**Error**: `command not found: openclaw`
**Solution**: Ensure Node.js ≥ 22 is installed and OpenClaw is installed globally.

#### 2. Gateway Not Starting
**Error**: `Address already in use`
**Solution**: Check if another instance is running or change the port:
```bash
openclaw gateway --port 18790
```

#### 3. Channel Authentication Failed
**Error**: `Authentication failed for channel`
**Solution**: Verify your channel credentials in `~/.openclaw/openclaw.json` or environment variables.

#### 4. Model Not Available
**Error**: `Model not found`
**Solution**: Check your model configuration and ensure you have proper API keys or CLI installations.

### Diagnostic Commands

```bash
# Check OpenClaw version
openclaw --version

# Get help for any command
openclaw <command> --help

# Run comprehensive diagnostics
openclaw doctor --verbose
```

## Examples

### Basic Setup Workflow
```bash
# 1. Install OpenClaw
npm install -g openclaw@latest

# 2. Run onboarding wizard
openclaw onboard --install-daemon

# 3. Start gateway (if not running as daemon)
openclaw gateway --port 18789 --verbose &

# 4. Send test message
openclaw agent --message "Hello, OpenClaw!"

# 5. Send message to external channel
openclaw message send --to +1234567890 --message "Test message"
```

### Multi-Channel Setup
```bash
# Configure multiple channels in ~/.openclaw/openclaw.json
{
  channels: {
    whatsapp: {
      // WhatsApp configuration
    },
    telegram: {
      botToken: "your-telegram-bot-token"
    },
    slack: {
      botToken: "your-slack-bot-token",
      appToken: "your-slack-app-token"
    }
  }
}

# Send messages to different channels
openclaw message send --to +1234567890 --message "WhatsApp" --channel whatsapp
openclaw message send --to @user --message "Telegram" --channel telegram  
openclaw message send --to "#channel" --message "Slack" --channel slack
```

### Advanced Agent Usage
```bash
# High-thinking analysis
openclaw agent --message "Analyze this repository structure and suggest improvements" --thinking high

# Specific model usage
openclaw agent --message "Code review" --model "anthropic/claude-opus-4-6"

# Fallback to local CLI
openclaw agent --message "Local processing" --model "claude-cli/opus-4-6"
```

---

**Note**: This documentation covers the most common CLI usage scenarios. For advanced configuration options, refer to the [Full Configuration Reference](https://docs.openclaw.ai/gateway/configuration).