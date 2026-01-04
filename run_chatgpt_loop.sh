#!/bin/bash
# Runs the ChatGPT message script every 60 seconds
# Press Ctrl+C to stop

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "Starting ChatGPT automation loop (every 120 seconds)"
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
  echo "Waiting 120 seconds..."
  sleep 120
done
