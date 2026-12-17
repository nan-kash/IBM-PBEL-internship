#!/usr/bin/env bash

# Replace these placeholders with your own IBM Cloud credentials before running
TTS_API_KEY="YOUR_TTS_API_KEY"
TTS_URL="YOUR_TTS_URL"

# Text to Speech -> saves WAV audio
curl -X POST -u "apikey:${TTS_API_KEY}" \
  --header "Content-Type: application/json" \
  --header "Accept: audio/wav" \
  --data '{"text":"Testing IBM Text to Speech for my PBEL internship."}' \
  --output audio/tts_output.wav \
  "${TTS_URL}/v1/synthesize?voice=en-US_MichaelV3Voice"
