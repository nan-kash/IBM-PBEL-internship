#!/usr/bin/env bash


TTS_API_KEY="A6PfUL0rgT4sZlLV3HIxvtV_D2W8KXGWbI1982OHIwCT"
TTS_URL="https://api.au-syd.text-to-speech.watson.cloud.ibm.com/instances/98413851-9c9e-47d2-827d-542d72968a3a"

# Text to Speech -> saves WAV audio
curl -X POST -u "apikey:${A6PfUL0rgT4sZlLV3HIxvtV_D2W8KXGWbI1982OHIwCT}" \
  --header "Content-Type: application/json" \
  --header "Accept: audio/wav" \
  --data '{"text":"Testing IBM Text to Speech for my PBEL internship."}' \
  --output audio/tts_output.wav \
  "${https://api.au-syd.text-to-speech.watson.cloud.ibm.com/instances/98413851-9c9e-47d2-827d-542d72968a3a}/v1/synthesize?voice=en-US_MichaelV3Voice"
