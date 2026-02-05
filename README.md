# 🎾 Padel Court Booking App

A modern cross-platform mobile application for booking padel courts, featuring user authentication, point-based payments, real-time reservations, and an admin dashboard.
Built with **Flutter**, **Supabase**, and **Clean Architecture** principles.

---

## 🚀 Features

### 👤 User Features

* User registration & login (Supabase Auth)
* Profile management
* Browse available padel courts
* View court details (price, description, images)
* Calendar-based time slot selection
* Court booking with instant confirmation
* Payment via:

  * Points system ✅
  * Click-to-Pay (planned)
* Booking history & details
* Light / Dark mode
* Multi-language support (EN / FR / AR)

---

### 👨‍💼 Admin Features

* Admin dashboard with key statistics
* View and manage all reservations
* Filter reservations by date and status
* Manage users
* Recharge / deduct user points
* View point transaction history

---

## 🏗 Architecture

The project follows **Clean Architecture** for scalability and maintainability.

```
lib/
├── data/
│   ├── models/
│   ├── repositories/
│   └── datasources/
├── domain/
│   ├── entities/
│   ├── repositories/
│   └── usecases/
└── presentation/
    ├── screens/
    ├── widgets/
    └── state/
```

### Layers Overview

* **Data Layer**: Models, repositories, local & remote data sources
* **Domain Layer**: Business logic, entities, use cases
* **Presentation Layer**: UI screens, widgets, state management

---

## 🧩 Core Models

* **User**
* **Court**
* **TimeSlot**
* **Booking**
* **PointTransaction**

---

## 🛠 Tech Stack

* **Flutter**
* **Supabase (Auth + Database)**
* **Provider** (state management)
* **Intl** (localization)
* **Table Calendar**
* **Material 3 UI**

---

## 🎨 UI / UX

* Modern, sport-inspired design
* Card-based layouts
* Calendar-centric booking flow
* Smooth animations & transitions
* Dark & Light themes

---

## 📱 Supported Platforms

* Android
* iOS
* Web

---

## 🔐 Security

* Secure authentication via Supabase
* Role-based access (User / Admin)
* Traceable point transactions
* Data protection best practices

---

## 📌 Project Status

* Core booking flow: ✅ Completed
* Points system: ✅ Active
* Admin dashboard: ✅ Implemented
* Click-to-Pay: 🚧 In progress

---

## 👨‍💻 Author

Developed with ❤️ using Flutter & Supabase.
