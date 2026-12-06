<p align="center">
<a href="CHANGELOG.md"><img src="https://img.shields.io/badge/lang-English-0A66C2?style=for-the-badge" alt="English (current language)"></a>
<a href="CHANGELOG.pt-BR.md"><img src="https://img.shields.io/badge/idioma-Portugu%C3%AAs-6E7781?style=for-the-badge" alt="Ler em português"></a>
</p>

# 📋 Changelog

Every change to the app is recorded here, from newest to oldest.

| Kind | Version format | When we use it |
| :-- | :-- | :-- |
| 🧪 **Beta** | `0.7.0-beta.1` | New features, still being tested on the clinic's tablet |
| 🩹 **Patch** | `0.2.2` | Small fixes and tweaks, no new features |

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and versions follow [Semantic Versioning](https://semver.org/). Each version below automatically becomes a [GitHub Release](https://github.com/vt-santos/clinica-estetica-android/releases) when it reaches `main`, with the notes in English first and in Portuguese right below.

<!--
How to publish a new version:
1. Add a section at the top, in the format "## [X.Y.Z] - YYYY-MM-DD" (patch) or
   "## [X.Y.Z-beta.N] - YYYY-MM-DD" (beta). Do the same in Portuguese in
   CHANGELOG.pt-BR.md, with the exact same version heading.
   At the end of both files, add the link "[X.Y.Z]: .../releases/tag/vX.Y.Z" so the
   version heading points to its release page.
2. Update versionName and versionCode in app/build.gradle.
3. When merged into main, GitHub Actions creates the tag and the release and attaches the APK.
Each version's tag points to the commit that added its heading to this file. When the
version was written later (in another version's commit), point to the right commit with a
commit marker (an HTML comment "commit: abc1234") right below the heading.
-->

## [0.7.1] - 2026-12-05

### 🔧 Changed
- The APK attached to each release is now a **release build signed with the app's official key**, the same one used on the clinic's tablet. Updates install over the previous version without losing data, and Android shows fewer security warnings.

### 🐛 Fixed
- On phones and other narrow screens, labels now appear above their values. Before, values were squeezed into a thin column, one letter per line.


## [0.7.0-beta.1] - 2026-11-27

### ✨ New
- **Monthly filter in the Schedule**: **Day** and **Whole month** buttons. In month mode, every appointment of the chosen month is shown, with a summary at the top: total, completed and paid, past ones without payment and upcoming ones.
- Each appointment shows whether it is **completed and paid** or **unpaid**, in the Schedule, on the Home screen and on the patient's record.

## [0.6.0-beta.1] - 2026-11-27

### ✨ New
- **CPF or CNPJ** field (Brazilian tax ID) on the patient's record (optional), next to the email.
  - **Automatic formatting**: just type the numbers and the app adds the dots, slash and dash.
  - **Automatic validation**: as soon as the number is complete, the app checks the check digits and shows below the field whether it is valid.
  - **Duplicate number**: if the CPF is already on another patient's record, the app warns and does not allow saving. A duplicate CNPJ only shows a warning, because more than one patient may use the same company.
  - **CNPJ lookup with the Federal Revenue**: when online, the app looks up the CNPJ on BrasilAPI and shows the legal name, trade name and status (active, closed, unfit…). A CNPJ that does not exist or is not active is shown in red.
  - Supports the **alphanumeric CNPJ**, with letters, which the Federal Revenue started issuing in July 2026.
- The CPF/CNPJ appears on the patient file, in the data export and in the patient search.

### 🛠️ Improvements
- The Privacy Notice (version 0.2) and the Cookies and Third-Party Services policy explain the CNPJ lookup.

### 🔒 Privacy
- The app now has internet permission, used **only** for the CNPJ lookup, and only over HTTPS. Only the CNPJ number leaves the tablet, never patient data. The **CPF is never looked up outside the tablet**: there is no free Federal Revenue service for it, and it is personal data.
- An automated test fails if any other part of the app opens an internet connection.

### 🔧 Internal
- Database version 5: `taxId` column with an index. Existing records stay the same, with the field empty.
- New tests for CPF, numeric and alphanumeric CNPJ, formatting, duplicate numbers and the Federal Revenue response (simulated, offline).

## [0.5.0-beta.1] - 2026-11-27
<!-- commit: 8fca1bf -->

### ✨ New
- **About** screen in the menu, with the company details, Privacy Notice, Terms of Use, Cancellation and Refund Policy, Cookies and Accessibility Statement. The texts are templates and need legal review.
- **LGPD consent** for health data in the consent form, in its own mandatory checkbox, stored in the encrypted package together with the notice version.
- **Export data** of the patient from the patient file (LGPD art. 18).

### 🛠️ Improvements
- **Accessibility (WCAG AA)**: higher contrast, TalkBack descriptions, headings and full physical keyboard support. Buttons with clearer names, such as "Complete and receive".

### 🔧 Internal
- Map of the 19 compliance items in `docs/CONFORMIDADE.md`.

## [0.4.0-beta.1] - 2026-11-27
<!-- commit: b489481 -->

### ✨ New
- New anamnesis question: **"Do you have hypertension (high blood pressure)?"**, right below "Do you have diabetes?".

### 🛠️ Improvements
- The history questions are now **grouped by topic**, with a heading for each group:
  - **Health conditions**: diabetes, hypertension, heart problems, pacemaker, epilepsy, cancer and allergy history.
  - **Treatments, medication and prostheses**: medical treatment, medication, metal and dental prostheses.
  - **Women's health**: pregnancy, menstrual cycle and contraceptives.
  - **Lifestyle habits**: smoking, diet, bowel habits, sports and sun exposure.
  - **Skin and aesthetic care**: previous treatments, acids and daily care.
- The patient file shows the answers with the same groups.
- The **"Which?"** field is only available when the answer is **Yes**. With **No** (or no answer) it is locked and its text is cleared. The "Notes" and "Children? How many?" fields stay unlocked, because they apply to any answer.
- Records already saved open with the same answers as before.

### 🔧 Internal
- The build works outside Windows, which allows running the tests and building the APK on GitHub Actions.
- New tests for the grouping and for locking the "Which?" field.

## [0.3.0-beta.1] - 2026-11-20
<!-- commit: a9d77ce -->

### ✨ New
- **Follow-up reminder**: 28 days after each completed appointment, at 9 a.m., the tablet reminds you to contact the client. Tapping the notification opens WhatsApp with the message ready.
- **Complete appointment** opens the payment entry: the appointment is only completed once the payment is saved.

### 🛠️ Improvements
- The Home screen cards go straight to Patients, Schedule and Payments.
- "To receive" became "Received this month".

## [0.2.2] - 2026-11-20
<!-- commit: 6d00fdb -->

### 🎨 Visual
- New app icon with the "M" from the logo, centered so the launcher does not crop it.
- The "M" also appears at the top of the side menu.

## [0.2.1] - 2026-11-20
<!-- commit: e0213e1 -->

### 🐛 Fixes
- The **OK** and **Cancel** buttons in the date and time pickers showed up white on white on the Samsung tablet. They are now visible.

### 🎨 Visual
- New, cleaner theme: paper-colored background, white cards, rounded fields and buttons, serif headings.
- Content centered on wide screens and a Home greeting based on the time of day.

## [0.2.0-beta.1] - 2026-11-20
<!-- commit: c294d31 -->

### 🔒 Security
- The consent form, the acceptance and the signature are **encrypted together** (AES-256-GCM, with the key stored in the Android Keystore).

### ✨ New
- **Age check**: the date of birth is now required. For patients under 18, the app asks for the legal guardian (name, CPF and relationship) and uses the consent form for minors.
- The consent form on screen updates instantly, and the signature is cleared if the text changes.
- The patient file shows the legal guardian and the signature history.

## [0.1.0-beta.1] - 2026-11-18
<!-- commit: 8f2fdb9 -->

### ✨ First version
- Patient registration with the complete **Facial Anamnesis Form**.
- Skin assessment, treatment sessions and equipment used.
- Schedule with notification reminders that keep working after the tablet restarts.
- Payment records.
- Consent form with a **digital signature** made on the screen.

[0.7.1]: https://github.com/vt-santos/clinica-estetica-android/releases/tag/v0.7.1
[0.7.0-beta.1]: https://github.com/vt-santos/clinica-estetica-android/releases/tag/v0.7.0-beta.1
[0.6.0-beta.1]: https://github.com/vt-santos/clinica-estetica-android/releases/tag/v0.6.0-beta.1
[0.5.0-beta.1]: https://github.com/vt-santos/clinica-estetica-android/releases/tag/v0.5.0-beta.1
[0.4.0-beta.1]: https://github.com/vt-santos/clinica-estetica-android/releases/tag/v0.4.0-beta.1
[0.3.0-beta.1]: https://github.com/vt-santos/clinica-estetica-android/releases/tag/v0.3.0-beta.1
[0.2.2]: https://github.com/vt-santos/clinica-estetica-android/releases/tag/v0.2.2
[0.2.1]: https://github.com/vt-santos/clinica-estetica-android/releases/tag/v0.2.1
[0.2.0-beta.1]: https://github.com/vt-santos/clinica-estetica-android/releases/tag/v0.2.0-beta.1
[0.1.0-beta.1]: https://github.com/vt-santos/clinica-estetica-android/releases/tag/v0.1.0-beta.1
