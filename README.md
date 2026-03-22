<div align="center">
<img width="1200" height="475" alt="GHBanner" src="https://github.com/user-attachments/assets/0aa67016-6eaf-458a-adb2-6e31a0763ed6" />
</div>

# Run and deploy your AI Studio app

This contains everything you need to run your app locally.

View your app in AI Studio: https://ai.studio/apps/drive/1kDSaX2bB9l_saFpFD2SHmJRSWuxT-Ydq

## Run locally (PowerShell)

**Prerequisites:** Node.js + npm available on your PATH.

### Option 1: one command (recommended)

The included PowerShell script validates required commands, installs dependencies, optionally writes your API key, and starts the Vite dev server.

```powershell
# from repo root
./run-local.ps1
```

If you want the script to create/update `.env.local` for you:

```powershell
./run-local.ps1 -ApiKey "your_gemini_api_key"
```

If dependencies are already installed:

```powershell
./run-local.ps1 -SkipInstall
```

### Option 2: manual commands

```powershell
npm install
# Add GEMINI_API_KEY to .env.local
npm run dev
```
