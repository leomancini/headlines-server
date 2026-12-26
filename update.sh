#!/bin/bash
# Run by cron. Loads nvm, since cron does not.
export NVM_DIR="$HOME/.nvm"
. "$NVM_DIR/nvm.sh"
cd "$(dirname "$0")" && timeout 60 node update.js
