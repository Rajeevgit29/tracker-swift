# NutriMind – AI-Powered Macro Tracker

## Overview
NutriMind is an iOS app that makes tracking your daily nutrition effortless. Just describe what you ate in plain English, and the app uses an AI model to estimate the macronutrients automatically — no manual lookup, no barcode scanning.

A companion watchOS app is planned, letting you log meals directly from your wrist.

## Features
- **Plain-language meal logging** — type naturally, e.g. "two eggs and toast with butter"
- **AI macro estimation** — GPT analyses your meal and returns carbs, fats, and protein in grams
- **Day-by-day history** — view past days at a glance with colour-coded macro cards
- **Local-first storage** — all data persists on-device using SwiftData, no account needed
- **Backdate entries** — log a meal for any date using the built-in date picker

## Screenshots
<img src="images/mainPage.png" height=500px></img>
*Main screen — today's macro summary*

<img src="images/addPage.png" height=500px></img>
*Log a meal — describe what you ate*

<img src="images/addDate.png" height=500px></img>
*Pick a date for backdated entries*

## Getting Started

1. Clone the repo:
    ```bash
    git clone https://github.com/rajeevgaharwar/NutriMind.git
    ```
2. Open in Xcode:
    ```bash
    open MacroTrackerApp.xcodeproj
    ```
3. Add your OpenAI API key to `Secrets.swift`.
4. Build and run on a simulator or device (iOS 17+).

## Tech Stack
| Layer | Choice |
|---|---|
| UI | SwiftUI |
| Persistence | SwiftData |
| AI | OpenAI GPT (function calling) |
| Platform | iOS 17+ |

## Roadmap
- watchOS companion app with independent meal logging
- Calorie goal setting and daily progress rings
- Weekly summary charts
- Export to CSV / Health app integration
