# Speech to Text (IBM Watson)

## Files in This Section
- **Code:** `speech_to_text.sh` (uses `YOUR_STT_API_KEY` and `YOUR_STT_URL` placeholders)
- **Output:** `stt_output.json` (JSON transcription of `../text-to-speech/tts_output.wav`)

## Sample Output
    {
      "transcript": "testing IBM text to speech for my P. B. L. internship ",
      "confidence": 0.91
    }

## How to Run
1. Replace `YOUR_STT_API_KEY` and `YOUR_STT_URL` in `speech_to_text.sh` locally with your IBM Cloud Speech to Text credentials.
2. Run `bash speech_to_text.sh` from inside `speech-to-text/` to generate `stt_output.json`.
