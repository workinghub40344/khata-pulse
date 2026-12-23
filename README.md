# KhataPulse

Personal finance & ledger Android app combining **Udhar Khata**, **Smart EMI Tracker**, and **Credit Card Billing-Cycle Tracker** with SMS automation.

## Features
- **Udhar Khata:** Voice & manual customer ledger with WhatsApp share and TTS summary.
- **EMI Tracker:** Loan-number & NACH/ECS SMS auto-matching (read & unread inbox), per-loan installment history, total paid & installment count, and 2-tab switch (`Registered Loans` | `Recent EMI`).
- **Credit Card Tracker:** Per-card detail view, customizable bill generation day (last 5 billing cycles), real-time SMS spend alert with inline notification reply for spend reason, full edit (Date, Amount, Merchant, Reason), and multi-select bulk delete.
- **3x Daily Sync Reminders:** Lightweight `AlarmManager` reminders without a 24x7 background service.
- **Security:** Mandatory startup PIN + Fingerprint (if available), Fingerprint/PIN check on edits, and `deleteit` + Fingerprint/PIN verification on deletes.
- **5 Theme Presets:** Classic Light, **AMOLED Dark**, Midnight Indigo, Emerald Mint, and Royal Sunset.
- **In-App Auto-Update Checker:** Automatically checks GitHub Releases for newer versions and prompts users with a themed update popup.

## Tech Stack
- Pure Android SDK (`minSdk 24`, `targetSdk 35`) — Java + Smali + SQLite (`udhaar_khata.db` & `khata_pulse.db`).
- Latest release APK available under **GitHub Releases**.
