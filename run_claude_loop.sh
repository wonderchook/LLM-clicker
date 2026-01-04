#!/bin/bash
# Runs the Claude message script every 60 seconds
# Press Ctrl+C to stop

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "Starting Claude automation loop (every 120 seconds)"
echo "Press Ctrl+C to stop"
echo ""

while true; do
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] Sending 'check now' to Claude..."
  osascript "$SCRIPT_DIR/send_claude_message.applescript"
  if [ $? -eq 0 ]; then
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] Message sent successfully"
  else
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] Error sending message"
  fi
  echo "Waiting 120 seconds..."
  sleep 120
done
