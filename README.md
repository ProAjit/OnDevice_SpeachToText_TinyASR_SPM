# On Device AI: Speech to Text (iOS)

A SwiftUI demo of on-device speech recognition in **English, Hindi and Marathi**, using the
[TinyASRKit](https://github.com/ProAjit/TinyASRKit) Swift package, built on
[TinyASR](https://huggingface.co/TelegramMessenger/TinyASR). 
Speech is processed on the iPhone.
An independent proof of concept showing multilingual, on-device speech recognition in a native SwiftUI app. 
Not affiliated with or endorsed by Telegram.

## Demo
| English | Hindi | Marathi with English words |
|---|---|---|
| <img src="Results/IMG_9116.PNG" width="250" alt="English transcript"> | <img src="Results/IMG_9114.PNG" width="250" alt="Hindi transcript"> | <img src="Results/IMG_9115.PNG" width="250" alt="Marathi transcript with English words"> |

[▶ Watch the screen recording](Results/ScreenRecording_12-31-2026%2015-52-20_1.MP4)

## Features
- Live transcription: words that may still change are shown in grey
- English, Hindi and Marathi, chosen before you start speaking
- English words spoken within Marathi can appear in English script
- "Take me to ...", "navigate to ..." or "drop me at ..." shows a destination (English only)

## Requirements
- Mac with Xcode 27.3
- iPhone with iOS 27.3 or later
- Access to the TinyASRKit package (1.0.3 is the version used here)

## Run
1. Clone this repository and open `OnDevice_SpeachToText_TinyASR_SPM.xcodeproj`.
2. Wait for Xcode to download the package.
3. Under Signing & Capabilities, select your team and use your own bundle identifier.
4. Run on your iPhone, allow microphone access and tap **Start speaking**.

## Known limits
- Demo quality: names, numbers and dates may be transcribed wrongly.
- Calls, audio route changes and backgrounding are not handled.

## Licence
The app code is under the [MIT License](LICENSE), Copyright (c) 2026 Ajit Anant Satarkar.

Third-party components keep their own licences:
- TinyASRKit wrapper and TinyASR: Apache 2.0
- Silero VAD: MIT, Copyright (c) 2020-present Silero Team
- Training data: [YODAS v3](https://huggingface.co/datasets/espnet/yodas3), [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/)

This project is not affiliated with or endorsed by Telegram.
