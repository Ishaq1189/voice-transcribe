#!/bin/bash

# Voice Transcribe Wrapper Script
# This script automatically activates the virtual environment and runs the voice transcriber

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VENV_PATH="$SCRIPT_DIR/voice-transcribe-env"
PYTHON_SCRIPT="$SCRIPT_DIR/voice-transcribe.py"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if virtual environment exists
if [ ! -d "$VENV_PATH" ]; then
    print_error "Virtual environment not found at $VENV_PATH"
    echo "Please run the setup first:"
    echo "  cd ~/voice-transcribe"
    echo "  python3 -m venv voice-transcribe-env"
    echo "  source voice-transcribe-env/bin/activate"
    echo "  pip install openai-whisper pyaudio pynput pyperclip"
    exit 1
fi

# Check if Python script exists
if [ ! -f "$PYTHON_SCRIPT" ]; then
    print_error "Python script not found at $PYTHON_SCRIPT"
    echo "Please ensure voice-transcribe.py is in the same directory as this script"
    exit 1
fi

# Activate virtual environment and run the script
print_status "Activating virtual environment..."
source "$VENV_PATH/bin/activate"

print_status "Starting voice transcriber..."
echo "Arguments: $@"

# Run the Python script with all passed arguments
python "$PYTHON_SCRIPT" "$@"

# Exit code from Python script
exit_code=$?

print_status "Voice transcriber exited with code $exit_code"
exit $exit_code
