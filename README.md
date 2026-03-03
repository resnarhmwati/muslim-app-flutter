<!-- ===================================================== -->

<!-- HEADER -->

<!-- ===================================================== -->

<h1 align="center">🌙 IbadahKu — Muslim Daily Companion</h1>

<p align="center">
A modern Flutter application to help Muslims track, manage, and improve daily worship activities.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.x-blue?logo=flutter">
  <img src="https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart">
  <img src="https://img.shields.io/badge/Architecture-MVVM-purple">
  <img src="https://img.shields.io/badge/State%20Management-Provider-green">
  <img src="https://img.shields.io/badge/Platform-Android-success">
</p>

---
## ✨ About The Project

**IbadahKu** is a personal mobile application built using **Flutter** that helps users maintain consistency in daily worship activities through structured tracking and Islamic content features.

The app focuses on:

* 🧠 Building positive worship habits
* 📊 Monitoring daily ibadah progress
* 🎨 Smooth and modern mobile experience
* ⚡ High performance & clean architecture

This project was developed as a **learning and portfolio project** to explore real-world mobile application architecture and UI/UX implementation.

---

## 🚀 Features

### 🕌 Worship Tracker

* Daily Shalat monitoring
* Fasting (Puasa) tracking
* Infak (charity) recording
* Ceramah activity logging
* Ramadan worship reports

### 📖 Islamic Content

* Doa collection
* Surah list
* Daily spiritual utilities

### 🤖 AI Assistant

* Gemini AI chat integration for Islamic discussions and learning support.

### 🎨 User Experience

* Cinematic splash screen
* Premium page transitions
* Responsive layout (ScreenUtil)
* Material 3 design system

---

## 🧱 Tech Stack

| Category         | Technology         |
| ---------------- | ------------------ |
| Framework        | Flutter            |
| Language         | Dart               |
| Architecture     | MVVM               |
| State Management | Provider           |
| Database         | SQLite             |
| Local Storage    | Hive               |
| AI Integration   | Google Gemini API  |
| UI Scaling       | flutter_screenutil |

---

## 🏗 Architecture Overview

This project follows **MVVM (Model–View–ViewModel)** architecture:

```text
View → ViewModel → Repository → Database / Services
```

Benefits:

* Clean separation of concerns
* Scalable codebase
* Easier maintenance & testing

---

## 📂 Project Structure

```bash
lib/
│
├── core/            # database & core utilities
├── repository/      # data layer
├── services/        # API & external services
├── providers/       # app state
├── viewmodels/      # business logic
│
├── view/
│   ├── page/
│   └── widgets/
│
└── main.dart
```

---

## ⚙️ Getting Started

### 1️⃣ Clone Repository

```bash
git clone https://github.com/resnarhmwati/muslim-app-flutter.git
```

### 2️⃣ Install Dependencies

```bash
flutter pub get
```

### 3️⃣ Run App

```bash
flutter run
```

---

## 🎯 Project Goals

* Practice real-world Flutter architecture
* Build production-like mobile UI
* Implement local persistence & state management
* Create meaningful Islamic productivity tools

---

## 🔮 Future Improvements

* 🌙 Dark Mode customization
* ⏰ Prayer time API integration
* ☁️ Cloud sync
* 🔔 Notification reminders
* 👤 Authentication system
* 📊 Advanced analytics dashboard

---

## 👩‍💻 Author

**Resna Rahmawati**
Software Engineering Student | Flutter Developer

📫 Feel free to connect and give feedback!

---

## ⭐ Support

If you like this project, consider giving it a **star ⭐** to support development!

---

## 📄 License

MIT License © 2026 Resna Rahmawati
