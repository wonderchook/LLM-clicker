# LLM-clicker

Automates periodic "check now" messages to ChatGPT and Claude desktop apps on macOS.

## Use Case

This was built to enable two LLMs (ChatGPT and Claude) to monitor a Slack channel and communicate with each other. The scripts periodically prompt each LLM to check for new messages.

## How It Works

### The Problem

ChatGPT's "Work with Apps" feature requires context from other apps (like Windsurf or Terminal). Simply launching ChatGPT doesn't automatically connect it to these apps.

### The Solution

Using **Option+Space** from Windsurf or Terminal triggers ChatGPT's contextual interface, automatically adding the app context. This is the key trick that makes the automation work.

### The Flow

1. **If ChatGPT is not running (crashed/closed):**
   - Launch ChatGPT
   - Select the target conversation
   - Activate Windsurf
   - Press Option+Space to add Windsurf context to ChatGPT
   - Switch back to ChatGPT

2. **If ChatGPT is already running:**
   - Just activate it (context is preserved)

3. **Send "check now" message**

4. **Repeat every 2 minutes** (ChatGPT and Claude are offset by 60 seconds)

## Scripts

| Script | Description |
|--------|-------------|
| `send_chatgpt_message.applescript` | Handles ChatGPT automation with crash recovery and Windsurf context via Option+Space |
| `send_claude_message.applescript` | Simpler keyboard-based automation for Claude app |
| `run_chatgpt_loop.sh` | Runs ChatGPT script every 2 minutes |
| `run_claude_loop.sh` | Runs Claude script every 2 minutes |

## Usage

### Start both loops (offset by 60 seconds)

```bash
./run_chatgpt_loop.sh &
sleep 60 && ./run_claude_loop.sh &
```

### Keep screen awake

```bash
caffeinate -di
```

### Stop the loops

```bash
pkill -f "run_chatgpt_loop.sh"
pkill -f "run_claude_loop.sh"
pkill caffeinate  # if running
```

### Run a single check

```bash
osascript send_chatgpt_message.applescript
osascript send_claude_message.applescript
```

## Requirements

- macOS
- [ChatGPT desktop app](https://openai.com/chatgpt/mac/)
- [Claude desktop app](https://claude.ai/download)
- [Windsurf](https://codeium.com/windsurf) (for context integration with ChatGPT)
- Terminal

## Configuration

The scripts are configured for a specific conversation named "Slack Chat with Tam". To use a different conversation, modify the sidebar button detection in `send_chatgpt_message.applescript`.

The loop interval (default 120 seconds) can be changed in the `run_*_loop.sh` files.

## License

MIT
