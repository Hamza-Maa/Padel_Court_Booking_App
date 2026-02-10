# 🎾 Padel Court Booking App

A modern cross-platform application for booking padel courts, built with **Flutter** and **Supabase**, following **Clean Architecture** principles.

The app enables users to reserve padel courts in real time using a point-based payment system, while administrators manage reservations, users, and transactions through a dedicated admin interface.

---

## 🚀 Features

### 👤 User Features
- User registration & authentication (Supabase Auth)
- Profile management
- Browse available padel courts
- View court details (price, description, images)
- Calendar-based time slot selection
- Instant booking confirmation
- Payment using:
  - Points system ✅
  - Click-to-Pay (planned)
- Booking history
- Light & Dark mode
- Multi-language support (EN / FR / AR)

---

### 👨‍💼 Admin Features
- Admin dashboard with key statistics
- View and manage reservations
- Filter bookings by date and status
- Client management
- Recharge / deduct user points
- Point transaction history tracking

---

## 🏗 Architecture

The project follows **Clean Architecture** to ensure scalability, maintainability, and testability.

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

### Architecture Layers
- **Data Layer**: Models, repositories, remote & local data sources
- **Domain Layer**: Business logic and use cases
- **Presentation Layer**: UI, widgets, and state management

---

## 🧩 Core Models
- User
- Court
- TimeSlot
- Booking
- PointTransaction

---

## 🛠 Tech Stack
- **Flutter**
- **Supabase** (Authentication & Database)
- **Provider** (State management)
- **Intl** (Localization)
- **Table Calendar**
- **Material 3 UI**

---

## 🎨 UI / UX
- Sport-inspired modern design
- Card-based layouts
- Calendar-centered booking experience
- Smooth animations & transitions
- Light & Dark themes

---

## 📸 Screenshots

### 🚀 Splash Screens
<p float="left">
  <img src="assets/screenshots/splash_1.jpg" width="250"/>
  <img src="assets/screenshots/splash_2.jpg" width="250"/>
  <img src="assets/screenshots/splash_3.jpg" width="250"/>
</p>

---

### 🔐 Authentication
<p float="left">
  <img src="assets/screenshots/auth_1.jpg" width="250"/>
  <img src="assets/screenshots/auth_2.jpg" width="250"/>
</p>

---

### 🏠 Home (Light & Dark Mode)
<p float="left">
  <img src="assets/screenshots/home_1.jpg" width="250"/>
  <img src="assets/screenshots/home_2.jpg" width="250"/>
</p>

---

### 📅 My Bookings
<p float="left">
  <img src="assets/screenshots/bookings_1.jpg" width="250"/>
  <img src="assets/screenshots/bookings_2.jpg" width="250"/>
</p>

---

### ➕ Add Booking Flow
<p float="left">
  <img src="assets/screenshots/add_booking_1.jpg" width="250"/>
  <img src="assets/screenshots/add_booking_2.jpg" width="250"/>
  <img src="assets/screenshots/add_booking_3.jpg" width="250"/>
</p>

---

### ⚙️ Settings
<img src="assets/screenshots/settings.jpg" width="250"/>

---

## 🛡 Admin Panel Screens

### 📊 Admin Dashboard
<p float="left">
  <img src="assets/screenshots/admin_dashboard_1.jpg" width="250"/>
  <img src="assets/screenshots/admin_dashboard_2.jpg" width="250"/>
</p>

---

### 📅 Reservations Management
<img src="assets/screenshots/admin_reservations.jpg" width="250"/>

---

### 👥 Client Management
<img src="assets/screenshots/client_managment.jpg" width="250"/>

---

### 💰 Points Management
<p float="left">
  <img src="assets/screenshots/admin_point_1.jpg" width="250"/>
  <img src="assets/screenshots/admin_point_2.jpg" width="250"/>
  <img src="assets/screenshots/admin_point_3.jpg" width="250"/>
</p>

---

## 📱 Supported Platforms
- Android
- iOS
- Web

---

## 🔐 Security
- Secure authentication via Supabase
- Role-based access control (User / Admin)
- Traceable point transactions
- Best practices for data protection

---

## 📌 Project Status
- Core booking flow: ✅ Completed
- Points system: ✅ Active
- Admin dashboard: ✅ Implemented
- Click-to-Pay integration: 🚧 In progress

---

## 👨‍💻 Author
Developed with ❤️ using **Flutter** & **Supabase**
```
