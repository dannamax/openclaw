#!/bin/bash
# OpenClaw Basic Setup Example
# This script demonstrates the basic setup workflow for OpenClaw

echo "=== OpenClaw Basic Setup ==="

# 1. Install OpenClaw
echo "1. Installing OpenClaw..."
npm install -g openclaw@latest

# 2. Run the onboarding wizard
echo "2. Running onboarding wizard..."
openclaw onboard --install-daemon

# 3. Start the gateway
echo "3. Starting gateway..."
openclaw gateway --port 18789 --verbose &

# 4. Send a test message
echo "4. Sending test message..."
openclaw message send --to +1234567890 --message "Hello from OpenClaw!"

# 5. Talk to the assistant
echo "5. Talking to assistant..."
openclaw agent --message "What can you do?" --thinking high

echo "=== Setup Complete ==="