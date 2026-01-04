#!/bin/bash
# Runs the ChatGPT message script on a loop
# Usage: ./run_chatgpt_loop.sh [-i SECONDS]
# Press Ctrl+C to stop

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
INTERVAL=120  # Default: 2 minutes

# Parse arguments
while [[ $# -gt 0 ]]; do
  case $1 in
    -i|--interval)
      INTERVAL="$2"
      shift 2
      ;;
    *)
      echo "Usage: $0 [-i|--interval SECONDS]"
      echo "  -i, --interval  Loop interval in seconds (default: 120)"
      exit 1
      ;;
  esac
done

echo "Starting ChatGPT automation loop (every $INTERVAL seconds)"
echo "Press Ctrl+C to stop"
echo ""

while true; do
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] Sending 'check now' to ChatGPT..."
  osascript "$SCRIPT_DIR/send_chatgpt_message.applescript"
  if [ $? -eq 0 ]; then
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] Message sent successfully"
  else
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] Error sending message"
  fi
  echo "Waiting $INTERVAL seconds..."
  sleep $INTERVAL
done
