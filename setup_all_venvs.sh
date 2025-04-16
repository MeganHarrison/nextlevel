#!/bin/bash

# Script to automate venv setup and dependency installation for all agent folders
# Scans for requirements.txt in each subfolder of ottomator-agents and sets up a venv if not present

set -e

AGENTS_DIR="ottomator-agents"

find "$AGENTS_DIR" -type f -name requirements.txt | while read reqfile; do
  agent_dir="$(dirname "$reqfile")"
  echo "\n=== Setting up venv for $agent_dir ==="
  cd "$agent_dir"
  if [ ! -d ".venv" ]; then
    python3 -m venv .venv
    echo "Created venv in $agent_dir/.venv"
  else
    echo "Venv already exists in $agent_dir/.venv"
  fi
  source .venv/bin/activate
  pip install --upgrade pip
  pip install -r requirements.txt
  deactivate
  cd - > /dev/null
done

echo "\nAll agent venvs set up and dependencies installed."