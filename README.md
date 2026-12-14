# ⚡ J.A.R.V.I.S — Just A Rather Very Intelligent System (Mark VII)

[![Python 3.10+](https://img.shields.io/badge/Python-3.10+-cyan.svg)](https://www.python.org/)
[![FastAPI](https://img.shields.io/badge/Backend-FastAPI-009688.svg)](https://fastapi.tiangolo.com/)
[![React 18](https://img.shields.io/badge/Frontend-React%2018-61dafb.svg)](https://react.dev/)
[![Vite](https://img.shields.io/badge/Build-Vite-646cff.svg)](https://vitejs.dev/)
[![Tailwind CSS](https://img.shields.io/badge/Styling-TailwindCSS-38bdf8.svg)](https://tailwindcss.com/)
[![License](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

An ultra-advanced, futuristic AI personal assistant inspired by Tony Stark's iconic JARVIS interface. Built with **React 18 + Vite + TypeScript + Tailwind CSS** on the frontend, and a modular **FastAPI + WebSockets + Python** neural core on the backend, integrated with **Google Gemini models** and desktop automation protocols.

---

## 🌟 Key Capabilities & Features

### 1. 🌀 Futuristic Iron Man JARVIS Interface
- **Animated Concentric Arc Reactor Core**: Multi-layered rotating holographic rings, calibration tick marks, and pulsing central reactor responding dynamically to states (*Idle*, *Listening*, *Thinking*, *Speaking*).
- **Audio Waveform Equalizer**: Live audio frequency bars synchronized with voice recognition and speech synthesis.
- **Synthesized HUD Audio Effects**: 100% native Web Audio API sound synthesis (tactile UI blips, reactor power-up hums, confirmation chirps, and warning pulses) without external dependencies.
- **Glassmorphism & Holographic Aesthetics**: Frosted cyan glass panels, cyber scanlines, hex-grid backdrop, and glowing HUD borders.
- **Live System Telemetry HUD**: Live digital chronometer, date, CPU load %, RAM usage, SSD status, battery percent, and active neural link status.

### 2. 🧠 Google Gemini AI Brain
- Direct high-speed integration with **Google Gemini models** (`gemini-2.5-flash`, `gemini-1.5-flash`, `gemini-1.5-pro`).
- **Real-Time Streaming**: Bi-directional WebSockets and SSE streaming responses for instant typing feedback.
- **Multi-Turn Context Awareness**: Remembers conversation history for natural multi-step problem solving.
- **Full Coding Assistance**: Formatted syntax-highlighted code blocks with one-click copy buttons.
- **Adaptive Fallback Engine**: If an API key is not yet provided, JARVIS continues operating in local offline mode to execute desktop commands and system diagnostics seamlessly.

### 3. 🎙️ Voice Interaction & Wake-Word
- **Speech-to-Text**: Continuous hands-free transcription via Web Speech API.
- **Wake-Word Activation**: Say *"Jarvis"* or *"Hey Jarvis"* to ignite the neural core and start listening.
- **Text-to-Speech Synthesis**: Articulate British English voice with configurable pitch, speaking rate, and voice selector in Settings.

### 4. 🖥️ Safe Desktop Automation
- **App Launcher**: *"Open Notepad"*, *"Launch Calculator"*, *"Start VS Code"*, *"Open Terminal"*, *"Open Paint"*.
- **Web Navigation**: *"Open YouTube"*, *"Go to GitHub"*, *"Open Reddit"*.
- **Live Web Search**: *"Search Google for quantum computing"*, *"Search the web for latest Mars rover news"*.
- **System Diagnostics**: *"Run diagnostics"*, *"Check CPU load"*, *"Show system specs"*.
- **Chronometer**: *"What time is it?"*, *"Tell me today's date"*.
- **Clipboard Operations**: Read or copy text directly to the OS clipboard.
- **Security Whitelist**: Guarded execution boundaries that block arbitrary destructive shell commands.

---

## 📁 Project Architecture

```
J.A.R.V.I.S/
├── frontend/                     # Futuristic React + Vite + TypeScript HUD
│   ├── src/
│   │   ├── animations/           # Web Audio API sound synthesizer
│   │   ├── components/           # JarvisCore, HeaderHUD, ChatPanel, ControlBar, Modals
│   │   ├── services/             # API client, WebSocket stream, Speech recognition/synthesis
│   │   ├── styles/               # Tailwind CSS directives, scanlines, glassmorphism
│   │   ├── types/                # TypeScript interface definitions
│   │   ├── App.tsx               # Main JARVIS holographic cockpit
│   │   └── main.tsx              # Application entry point
│   ├── package.json
│   ├── tailwind.config.js
│   └── vite.config.ts
├── backend/                      # Python FastAPI Neural Engine
│   ├── app/
│   │   ├── api/                  # REST endpoints (/chat, /system/status, /settings, etc.)
│   │   ├── core/                 # Config loader, security whitelist, settings persistence
│   │   ├── models/               # Pydantic schemas and serialization models
│   │   ├── services/             # Gemini HTTPX streaming service, psutil hardware monitor
│   │   ├── automation/           # Safe application launcher, browser & clipboard dispatcher
│   │   └── main.py               # FastAPI entry point & WebSocket duplex channel (/ws/jarvis)
│   ├── requirements.txt
│   ├── .env.example
│   └── .env
├── run.bat                       # One-click Windows Master Launcher
├── run-backend.bat               # Standalone backend runner
├── run-frontend.bat              # Standalone frontend runner
└── README.md
```

---

## 🚀 Quick Start Guide

### Prerequisites
1. **Python 3.10+**
2. **Node.js 18+** and **npm**

### Step 1: Clone / Navigate to Project
```powershell
cd "c:\Users\Kamal\OneDrive\Desktop\J.A.R.V.I.S"
```

### Step 2: One-Click Launch (Recommended)
Double-click `run.bat` or run:
```powershell
.\run.bat
```
This automatically starts both the Python backend (`http://127.0.0.1:8000`) and the Vite HUD interface (`http://localhost:5173`).

---

### Manual Launch (Alternative)

#### 1. Backend:
```powershell
cd backend
python -m pip install -r requirements.txt
python -m uvicorn app.main:app --host 127.0.0.1 --port 8000 --reload
```

#### 2. Frontend:
```powershell
cd frontend
npm install
npm run dev
```
Open **[http://localhost:5173](http://localhost:5173)** in Chrome or Edge.

---

## ⚙️ Configuration & API Key

You can configure your **Google Gemini API Key** in two ways:
1. **Directly inside the HUD**: Click the **Settings (Gear icon)** in the top right corner of the HUD, paste your Gemini API Key, and click **Save Protocols**.
2. **Inside `.env`**: Edit `backend/.env` and set:
   ```env
   GEMINI_API_KEY=your_gemini_api_key_here
   GEMINI_MODEL=gemini-2.5-flash
   ```

*(Get a free API key at [Google AI Studio](https://aistudio.google.com/app/apikey))*

---

## 💬 Example Directives to Try

| Directive | Description |
|-----------|-------------|
| *"Hey Jarvis, run a full system diagnostic."* | Retrieves live CPU %, RAM GBs, OS, and storage specs |
| *"Jarvis, open calculator."* | Launches Windows Calculator |
| *"Open notepad."* | Launches Windows Notepad |
| *"Search the web for quantum machine learning."* | Opens default browser with Google search results |
| *"Open YouTube"* / *"Open GitHub"* | Direct website navigation |
| *"What time is it, Jarvis?"* | Reads out formatted local chronometer timestamp |
| *"Explain quantum entanglement in simple terms."* | Streams full AI explanation with voice readout |
| *"Write a Python script for a FastAPI WebSocket server."* | Generates clean, formatted code with copy button |

---

## 🛡️ Security Protocols
- Destructive commands (`del /s`, `format`, `rmdir`, `shutdown`) are strictly blocked.
- Whitelisted application verification prevents arbitrary command execution.
- API keys are never exposed in client bundles or public endpoints.
