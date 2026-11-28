<div align="center">

<a href="README.md"><img src="https://img.shields.io/badge/lang-English-0A66C2?style=for-the-badge" alt="English (current language)"></a>
<a href="README.pt-BR.md"><img src="https://img.shields.io/badge/idioma-Portugu%C3%AAs-6E7781?style=for-the-badge" alt="Ler em português"></a>

<br><br>

<img src="app/src/main/res/drawable-nodpi/logo_m.png" alt="App logo" width="96">

# Clínica Estética

**Management app for aesthetic clinics, built to run on the clinic's tablet**

No server, no subscription: all data stays on the device itself. The internet is only used to look up company tax IDs (CNPJ) with the Brazilian Federal Revenue.

[![Latest stable patch](https://img.shields.io/github/v/release/vt-santos/clinica-estetica-android?label=stable%20patch&logo=github&color=2E7D32)](https://github.com/vt-santos/clinica-estetica-android/releases/latest)
[![Latest beta](https://img.shields.io/github/v/release/vt-santos/clinica-estetica-android?include_prereleases&label=beta&logo=github&color=8E44AD)](https://github.com/vt-santos/clinica-estetica-android/releases)
[![Tests](https://img.shields.io/github/actions/workflow/status/vt-santos/clinica-estetica-android/testes.yml?branch=main&label=tests&logo=githubactions&logoColor=white)](https://github.com/vt-santos/clinica-estetica-android/actions/workflows/testes.yml)

![Java](https://img.shields.io/badge/Java-17-ED8B00?logo=openjdk&logoColor=white)
![Android](https://img.shields.io/badge/Android-8.0%2B-3DDC84?logo=android&logoColor=white)
![Room](https://img.shields.io/badge/Room-SQLite-003B57?logo=sqlite&logoColor=white)
![Data on the tablet](https://img.shields.io/badge/data-tablet%20only-333333)

[Features](#-features) · [Releases](#-releases) · [Tech stack](#-tech-stack) · [Building the APK](#-building-the-apk)

</div>

---

## ✨ Features

| | |
| :-- | :-- |
| 👩 **Patients** | Registration with the complete Facial Anamnesis Form and each patient's history. |
| 🪪 **CPF or CNPJ** | Brazilian tax ID field with automatic formatting. Checks the digits instantly, warns if the number is already on another record and looks up the CNPJ with the Federal Revenue (legal name and status). Supports the new alphanumeric CNPJ. |
| 🩺 **Organized anamnesis** | Questions grouped by topic (health conditions, medication, women's health, habits, skin). The "Which?" field only opens when the answer is **Yes**. |
| 🔍 **Skin assessment** | Records of spots, lesions, hydration, oiliness and thickness. |
| 💆 **Treatment sessions** | Protocols, products and equipment used in each session. |
| 📅 **Schedule** | Appointments with notification reminders that keep working after the tablet restarts. |
| 🔁 **Follow-up reminder** | 28 days after the appointment, the app reminds you to message the client on WhatsApp. |
| 💰 **Payments** | An appointment is only completed once the payment is recorded. |
| ✍️ **Consent form** | Digital signature on the screen, encrypted together with the form. If the record changes, the app asks for a new signature and shows what changed. |
| 👨‍👧 **Minors** | Age check and consent form signed by the legal guardian. |
| 🛡️ **LGPD and policies** | Specific consent for health data (Brazil's data protection law), privacy notice, terms of use, refund policy, patient data export and an About screen. See [docs/CONFORMIDADE.md](docs/CONFORMIDADE.md) (in Portuguese). |
| ♿ **Accessibility** | WCAG AA contrast, TalkBack descriptions and full physical keyboard support. |

> 🔒 Built for a real client. The repository contains only the code, with no patient data at all.
>
> 🇧🇷 The app itself is in Brazilian Portuguese, the language of the clinic.

## 📦 Releases

Versions are published on the [**Releases**](https://github.com/vt-santos/clinica-estetica-android/releases) page, split into two kinds:

| Kind | Example | What it means |
| :-- | :-- | :-- |
| 🧪 **Beta** | `v0.7.0-beta.1` | New features, still being tested on the clinic's tablet. Shown as a *Pre-release*. |
| 🩹 **Patch** | `v0.2.2` | Small fixes and tweaks, no new features. Shown as a stable release. |

Each release has its date in the title, the release notes in English and Portuguese (open **🇧🇷 Ler em português**) and, for recent versions, the **test APK** to install on the tablet. The full history is in the [**CHANGELOG.md**](CHANGELOG.md) ([Portuguese](CHANGELOG.pt-BR.md)).

| Version | Kind | Date | Highlight |
| :-- | :-- | :-- | :-- |
| [v0.7.0-beta.1](https://github.com/vt-santos/clinica-estetica-android/releases/tag/v0.7.0-beta.1) | 🧪 Beta | 2026-11-27 | Monthly filter in the Schedule with a payment summary |
| [v0.6.0-beta.1](https://github.com/vt-santos/clinica-estetica-android/releases/tag/v0.6.0-beta.1) | 🧪 Beta | 2026-11-27 | CPF/CNPJ field with automatic validation |
| [v0.5.0-beta.1](https://github.com/vt-santos/clinica-estetica-android/releases/tag/v0.5.0-beta.1) | 🧪 Beta | 2026-11-27 | LGPD, policies and accessibility |
| [v0.4.0-beta.1](https://github.com/vt-santos/clinica-estetica-android/releases/tag/v0.4.0-beta.1) | 🧪 Beta | 2026-11-27 | Hypertension question and grouped anamnesis |
| [v0.3.0-beta.1](https://github.com/vt-santos/clinica-estetica-android/releases/tag/v0.3.0-beta.1) | 🧪 Beta | 2026-11-20 | Follow-up reminder and payment on completion |
| [v0.2.2](https://github.com/vt-santos/clinica-estetica-android/releases/tag/v0.2.2) | 🩹 Patch | 2026-11-20 | New icon with the "M" from the logo |
| [v0.2.1](https://github.com/vt-santos/clinica-estetica-android/releases/tag/v0.2.1) | 🩹 Patch | 2026-11-20 | Visible OK/Cancel buttons and new theme |
| [v0.2.0-beta.1](https://github.com/vt-santos/clinica-estetica-android/releases/tag/v0.2.0-beta.1) | 🧪 Beta | 2026-11-20 | Encrypted consent form and age check |
| [v0.1.0-beta.1](https://github.com/vt-santos/clinica-estetica-android/releases/tag/v0.1.0-beta.1) | 🧪 Beta | 2026-11-18 | First version |

## 🧰 Tech stack

- **Java 17** and the Android SDK (minSdk 26, targetSdk 36)
- **Room** (SQLite) for the local database
- **Material Components** for the interface
- **AES-256-GCM** with the key in the Android Keystore for the consent form and signature
- **JUnit** and **Robolectric** for tests of the main flow, running on GitHub Actions

## 🗂️ Project structure

```
app/src/main/java/br/com/clinicaestetica/
├── data/       entities, DAOs, Room database and form catalog
├── reminder/   scheduling and firing of reminders
└── ui/         screens (activities and fragments)
app/src/test/   Robolectric tests
.github/        automated tests and release publishing
```

## 📱 Building the APK

With JDK 21 and the Android SDK installed, on Windows:

```powershell
.\gerar-apk.ps1
```

The test APK is saved to `dist\ClinicaEstetica-debug.apk`. To run the tests:

```powershell
.\gradlew.bat testDebugUnitTest
```

## 🚀 Publishing a version

1. Add the new version at the top of [CHANGELOG.md](CHANGELOG.md) in English, and the same version at the top of [CHANGELOG.pt-BR.md](CHANGELOG.pt-BR.md) in Portuguese (`-beta.N` for a beta, no suffix for a patch).
2. Update `versionName` and `versionCode` in `app/build.gradle`.
3. Merge into `main`. GitHub Actions creates the tag and the bilingual release (English first, Portuguese below) and attaches the APK.

## 👤 Author

**Victor Santos** · [LinkedIn](https://www.linkedin.com/in/victor-santos-572a88347) · [GitHub](https://github.com/vt-santos)
