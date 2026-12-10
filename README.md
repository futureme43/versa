<div align="center">
  <img src="assets/versabanner.jpeg" alt="Versa Streaming Banner" width="100%" />

  <h1>Versa</h1>
  <p><strong>Next-generation Android movie and TV streaming with a 3-tier multi-route playback engine, visual subtitle sync, AI curation, offline downloads, and wireless Android TV remote control.</strong></p>

  <p>
    <a href="https://github.com/futureme43/versa/releases/latest">
      <img src="https://img.shields.io/github/v/release/futureme43/versa?style=for-the-badge&color=0038FF&labelColor=020611" alt="Latest Release" />
    </a>
    <a href="https://github.com/futureme43/versa/releases">
      <img src="https://img.shields.io/github/downloads/futureme43/versa/total?style=for-the-badge&color=0F172A&labelColor=020611" alt="Total Downloads" />
    </a>
    <img src="https://img.shields.io/badge/Platform-Android%208.0%2B-0F172A?style=for-the-badge&labelColor=020611" alt="Android 8.0+" />
    <img src="https://img.shields.io/badge/Display-OLED%20Dark%20UI-0038FF?style=for-the-badge&labelColor=020611" alt="OLED Dark UI" />
  </p>

  <p>
    <a href="https://github.com/futureme43/versa/releases/latest"><strong>Download Latest APK</strong></a> &nbsp;|&nbsp;
    <a href="#key-features">Features</a> &nbsp;|&nbsp;
    <a href="#screenshots">Screenshots</a> &nbsp;|&nbsp;
    <a href="#installation">Installation</a> &nbsp;|&nbsp;
    <a href="CHANGELOG.md">Changelog</a>
  </p>
</div>

---

## Overview

**Versa** is a high-performance Android streaming client engineered around a deep obsidian and cobalt OLED interface (`#020611`). Powered by an intelligent 3-tier stream resolution engine, a gesture-driven pro video player, real-time cloud profile synchronization, and an integrated wireless TV controller, Versa delivers fast, uninterrupted cinema on mobile and Android TV.

---

## Key Features

### 3-Tier Multi-Route Stream Engine
- **Staggered Express Racing & Smart Auto-Switch** — Automatically races primary Express routes, secondary Ultra mirrors, and Reserve fallbacks with persistent route health scoring.
- **Buffer Watchdog & Zero-Interruption Failover** — Monitors playback stalls in real time and seamlessly switches to the next healthiest stream route while preserving your exact playback timestamp.
- **Manual Route & Quality Control** — Inspect live route readiness (`Express`, `Ultra`, `Reserve`), switch servers on the fly, or lock resolutions (`Auto`, `4K`, `1080p`, `720p`, `480p`).

### Versa Player Pro & Visual Subtitle Sync
- **Gesture-Driven Cinema Controls** — Left-edge vertical swipe for brightness, right-edge swipe for volume boost (up to 200%), double-tap seek, screen lock, Picture-in-Picture (PiP), and variable playback speeds (`0.75x`–`2.0x`).
- **Visual Tap-to-Sync Subtitle Transcript** — Open the live dialogue transcript drawer and tap the exact line you just heard to lock subtitle timing to the millisecond, with support for English, Spanish, French, Arabic, and Portuguese.
- **Live Subtitle Styler** — Customize subtitle text color, font size, translucent backdrop box, and drag-and-drop vertical screen placement with real-time preview.
- **Smart Playback Automation** — Automatic intro skipping, sprite-sheet thumbnail scrubbing previews, and a 10-second Next Episode countdown card.

### Catalogs, Network Hubs & AI Discovery
- **Dedicated Streaming Network Hubs** — Browse curated rows and top-10 charts tailored to **Netflix**, **Disney+** (Disney, Pixar, Marvel, Star Wars, Nat Geo), **Prime Video**, **Max** (HBO, DC, Wizarding World), **Apple TV+**, and **Hulu**.
- **50+ Genre & Vibe Hubs** — Switch instantly between Movies and TV Shows across 50+ curated categories—from Sci-Fi, Anime, and K-Drama to Cyberpunk, Heist, and Mind-Bending thrillers.
- **AI Versa Curator & Voice Search** — Uses watch-history taste vector analysis (plus a 3-question calibration flow for new accounts) to recommend tailored films, paired with hands-free speech-to-text search and hold-to-preview trailers.

### Multi-Profile Sync, Offline Downloads & TV Remote
- **Multi-Profile Accounts & Kids Mode** — Create up to 5 custom profiles with 40+ iconic character avatars plus a dedicated **Versa Kids** mode with age-appropriate filtering and 4-digit PIN locks for `R` / `TV-MA` titles.
- **Cross-Device Cloud Sync** — Real-time Watchlist and Continue Watching progress synchronization across devices.
- **Offline Multi-Threaded Downloads** — Download movies and TV episodes with concurrent chunk workers and full audio/video track muxing for airplane-ready offline playback.
- **Wireless Android TV Remote & Casting** — Pair your phone with Versa on Android TV via an 8-character room code for ultra-low-latency D-pad navigation, volume control, and one-tap mobile-to-TV playback launching, alongside Google Cast support.
- **Global Connect Community Chat** — Real-time community chat room to discuss titles, share inline movie/show recommendations, and reply to other members.

---

## Screenshots

| Home & Spotlight | Explore & Networks | Title Details & Cast | Versa Player Pro |
| :---: | :---: | :---: | :---: |
| <img src="assets/screenshots/versahome.jpeg" width="200" alt="Versa Home Screen" /> | <img src="assets/screenshots/versaexplore.jpeg" width="200" alt="Versa Explore & Networks" /> | <img src="assets/screenshots/versadetails.jpeg" width="200" alt="Versa Details Screen" /> | <img src="assets/screenshots/versaplayer.jpeg" width="200" alt="Versa Player Pro" /> |

---

## Installation

1. Open the **[Latest Release](https://github.com/futureme43/versa/releases/latest)** page on your Android device.
2. Under **Assets**, tap `versa-v1.1.0.apk` to download the installer.
3. Open the downloaded `.apk` file from your browser downloads or file manager.
4. If prompted by Android, tap **Settings** and enable **Allow from this source** for your browser or file manager.
5. Tap **Install** and launch **Versa**.

### Over-The-Air (OTA) & In-App Updates
Versa checks for updates automatically on launch. Minor improvements apply seamlessly Over-The-Air with a "What's New" summary, while major binary releases prompt an in-app download and package install without erasing your offline downloads or profile settings.

---

## Troubleshooting & Tips

- **App Not Installed Error:** If you previously installed an older debug build with a different signing signature, uninstall it first before installing the official release APK.
- **Smooth Background Downloads:** Set Android **Settings > Apps > Versa > Battery** to **Unrestricted** so large offline downloads are not paused when your screen locks.
- **Pairing Your TV:** Open **Profile > Pair Phone Remote** on Versa for Android TV, then enter the 8-character room code in the mobile **Remote** tab.

---

## Feedback & Bug Reports

Spotted a broken route, subtitle timing issue, or UI bug? Open an issue in the **[Issues](https://github.com/futureme43/versa/issues)** tab using the bug report or feature request template.
