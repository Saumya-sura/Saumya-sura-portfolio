# Saumya Sura — Interactive Device Portfolio

> **A Flutter Web developer portfolio styled as a live interactive smartphone, tablet, and desktop experience.**

[![Live Site](https://img.shields.io/badge/Live%20Portfolio-GitHub%20Pages-2563EB?style=for-the-badge&logo=googlechrome&logoColor=white)](https://saumya-sura.github.io/Saumya-sura-portfolio/)

🌐 **Live Site:** [https://saumya-sura.github.io/Saumya-sura-portfolio/](https://saumya-sura.github.io/Saumya-sura-portfolio/)

Instead of a static single-page scroll, visitors interact with a virtual phone/tablet OS featuring a dynamic status bar, theme color switcher, web audio feedback, a working terminal, and interactive cloud/CI-CD visualizers.

---

## Highlights & In-App Screens

- **Multi-Device Frame Switcher:** Toggle live between **iPhone 13 Pro Max**, **Android (Samsung Galaxy A50)**, and **iPad** layouts powered by `device_frame`.
- **Interactive Terminal (`SAUMYA-OS v2.8`):** Run commands (`help`, `about`, `architecture`, `cicd`, `experience`, `projects`, `skills`, `leadership`, `research`, `education`, `contact`, `hire`, `matrix`, `clear`) or tap quick-command chips.
- **DevOps & Cloud Lab (`DevOpsVisualizerPage`):** Two-tab interactive explorer showcasing a **GCP Infrastructure Topology** diagram and a **5-stage GitHub Actions CI/CD Pipeline** visualizer.
- **Projects & Filtering (`ProjectsPage`):** Filter projects across *All*, *Cloud & DevOps*, *Flutter & Mobile*, and *AI & Chatbots* (`GCP Infrastructure`, `FindLy / Dhundo`, `MPSTME OnTrack`, `Brown Bird Pet Care AI`, `WellVerse`).
- **Experience, Leadership & Resume Modal:** Dedicated apps for internships (`Viscosity India`, `Sayge Tech`, `Brown Bird Ventures`), FinDrome leadership & Springer FICTA 2025 research, academic timeline, and a quick PDF resume modal.
- **Live Theme Switcher & Sound Feedback:** Accent color picker (`Provider`), starfield background (`starsview`), shimmer effects, and muteable UI sound effects (`SoundService`).

---

## Tech Stack

- **Framework:** Flutter Web (Dart) with path URL strategy (`flutter_web_plugins`)
- **State Management:** `provider` (`ColorProvider`, `PhoneStateProvider`)
- **UI & Motion:** `device_frame`, `google_fonts`, `simple_icons`, `starsview`, `shimmer`, `animations`, `animated_text_kit`, `toastification`
- **Networking & Links:** `dio`, `url_launcher`

---

## Project Structure

```text
lib/
├── main.dart
├── providers/
│   ├── color_provider.dart
│   └── phone_state_provider.dart
├── services/
│   ├── dio_service.dart
│   └── sound_service.dart
└── presentation/
    ├── home_page.dart                   # Desktop shell, device-frame switcher & side panels
    ├── components/                      # About card, glass containers & color picker
    └── mobile_screens/
        ├── mobile_home_page.dart        # App launcher grid & Dynamic Island status bar
        ├── about_page.dart
        ├── experience_page.dart
        ├── projects_page.dart
        ├── devops_visualizer_page.dart  # GCP topology & CI/CD pipeline tabs
        ├── skills_page.dart
        ├── leadership_page.dart
        ├── education_page.dart
        └── terminal_page.dart           # Interactive command terminal + Matrix mode
```

---

## Running Locally

```bash
flutter pub get
flutter run -d chrome
```
