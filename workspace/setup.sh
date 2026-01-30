#!/usr/bin/env bash
# Workspace setup script for Data Mining and Analysis course
# Usage: bash workspace/setup.sh

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

echo "=== Data Mining Workspace Setup ==="
echo "Project directory: $PROJECT_DIR"

# Create virtual environment if it doesn't exist
if [ ! -d "$PROJECT_DIR/venv" ]; then
    echo "Creating Python virtual environment..."
    python3 -m venv "$PROJECT_DIR/venv"
    echo "Virtual environment created at $PROJECT_DIR/venv"
else
    echo "Virtual environment already exists."
fi

# Activate virtual environment
source "$PROJECT_DIR/venv/bin/activate"
echo "Activated virtual environment: $(which python)"

# Install dependencies
echo "Installing dependencies from requirements.txt..."
pip install --upgrade pip
pip install -r "$PROJECT_DIR/requirements.txt"

# Ensure workspace directories exist
mkdir -p "$PROJECT_DIR/workspace/notebooks"
mkdir -p "$PROJECT_DIR/workspace/scripts"
mkdir -p "$PROJECT_DIR/workspace/output"

echo ""
echo "=== Setup Complete ==="
echo "To activate the environment, run:"
echo "  source venv/bin/activate"
echo ""
echo "To start Jupyter Notebook, run:"
echo "  jupyter notebook"
echo ""
echo "Workspace directories:"
echo "  workspace/notebooks/  - Your working notebooks"
echo "  workspace/scripts/    - Python scripts"
echo "  workspace/output/     - Generated output files"
echo "  data/                 - Course datasets"
echo "  exercise/             - Exercise templates and answers"
