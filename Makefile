# Voice Transcribe Makefile
# Push-to-talk voice transcription with Whisper AI

.PHONY: run start stop install clean help

# Default target - run with right Alt key
run:
	@./voice-transcribe.sh --key alt_r

# Alternative target names
start: run

# Run with different keys
run-space:
	@./voice-transcribe.sh --key space

run-f8:
	@./voice-transcribe.sh --key f8

run-f9:
	@./voice-transcribe.sh --key f9

# Run with different Whisper models
run-tiny:
	@./voice-transcribe.sh --key alt_r --model tiny

run-small:
	@./voice-transcribe.sh --key alt_r --model small

run-medium:
	@./voice-transcribe.sh --key alt_r --model medium

run-large:
	@./voice-transcribe.sh --key alt_r --model large

# Install dependencies (if virtual env exists)
install:
	@if [ -d "voice-transcribe-env" ]; then \
		source voice-transcribe-env/bin/activate && pip install openai-whisper pyaudio pynput pyperclip; \
	else \
		echo "Virtual environment not found. Create it first:"; \
		echo "  python3 -m venv voice-transcribe-env"; \
		echo "  source voice-transcribe-env/bin/activate"; \
		echo "  make install"; \
	fi

# Setup virtual environment and install dependencies
setup:
	@python3 -m venv voice-transcribe-env
	@source voice-transcribe-env/bin/activate && pip install openai-whisper pyaudio pynput pyperclip
	@chmod +x voice-transcribe.sh
	@echo "Setup complete! Run 'make run' to start."

# Clean up
clean:
	@rm -rf voice-transcribe-env
	@echo "Virtual environment removed."

# Show help
help:
	@echo "Voice Transcribe - Push-to-talk voice transcription"
	@echo ""
	@echo "Usage:"
	@echo "  make run        - Start with right Alt key (default)"
	@echo "  make run-space  - Start with space bar"
	@echo "  make run-f8     - Start with F8 key"
	@echo "  make run-f9     - Start with F9 key"
	@echo ""
	@echo "Models:"
	@echo "  make run-tiny   - Use tiny Whisper model (fastest)"
	@echo "  make run-small  - Use small Whisper model"
	@echo "  make run-medium - Use medium Whisper model"
	@echo "  make run-large  - Use large Whisper model (most accurate)"
	@echo ""
	@echo "Setup:"
	@echo "  make setup      - Create virtual environment and install dependencies"
	@echo "  make install    - Install dependencies in existing virtual environment"
	@echo "  make clean      - Remove virtual environment"
	@echo "  make help       - Show this help"