# Padel Court Booking App - Architecture

## Overview
A mobile application for booking padel courts with user authentication, payment processing, booking management, and admin features. Built using Clean Architecture principles.

## Clean Architecture Structure

### 1. Data Layer (`lib/data/`)
- **Models**: Plain data classes with JSON serialization
- **Repositories**: Concrete implementations of domain repository interfaces
- **Local Data Sources**: Shared preferences, local storage

### 2. Domain Layer (`lib/domain/`)
- **Entities**: Pure business objects (User, Court, Booking, etc.)
- **Repository Interfaces**: Abstract contracts for data access
- **Use Cases**: Business logic operations

### 3. Presentation Layer (`lib/presentation/`)
- **Screens**: UI implementations
- **Widgets**: Reusable UI components
- **State Management**: Simple setState or ValueNotifier

## Data Models

### User
- id, name, surname, email, phone, password (hashed), points, isAdmin, createdAt, updatedAt

### Court
- id, name, description, photoUrl, pricePerHour, createdAt, updatedAt

### TimeSlot
- id, courtId, startTime, endTime, isBooked, bookedBy (userId)

### Booking
- id, userId, courtId, date, startTime, endTime, totalPrice, paymentMethod, status, createdAt, updatedAt

### PointTransaction
- id, userId, amount, transactionType (recharge/debit), relatedBookingId, adminId, createdAt

## Features Implementation Plan

### Phase 1: Core Setup
1. Update theme with modern padel-themed colors (vibrant greens, blues)
2. Add dependencies (shared_preferences, intl, table_calendar)
3. Create data models with Clean Architecture structure
4. Implement local storage repositories
5. Create sample data for courts and initial admin user

### Phase 2: Authentication & Onboarding
1. Onboarding screens (3 slides introducing the app)
2. Registration screen with form validation
3. Login screen
4. Auth state management
5. Session persistence

### Phase 3: User Features
1. Home screen with courts list and calendar view
2. Court details screen with booking option
3. Time slot selection interface
4. Booking confirmation
5. Payment method selection (Click-to-Pay / Points)
6. Booking history screen
7. User settings/profile screen

### Phase 4: Admin Features
1. Admin dashboard/navigation
2. All reservations view with filters
3. Reservation management (view, cancel)
4. Points recharge interface
5. Point transaction history
6. Client list with booking details

### Phase 5: Polish & Testing
1. Add transitions and animations
2. Error handling and loading states
3. Form validations
4. Compile and fix errors
5. Testing with realistic data

## UI Design Approach
**Vibrant & Energetic** - Perfect for a sports booking app
- Light mode: Clean white backgrounds with vibrant green (#00C853, #1DE9B6) and blue (#00B0FF) accents
- Dark mode: Dark backgrounds (#121212) with bright green and blue accents
- Modern card-based layouts with generous spacing
- Rounded corners and minimal shadows
- Calendar-centric interface for booking
- Sport-themed icons and imagery

## Navigation Structure
```
Root
├── Onboarding (first launch)
├── Auth (Login/Register)
└── Main App
    ├── User Flow
    │   ├── Home (Courts + Calendar)
    │   ├── Court Details
    │   ├── Booking Screen
    │   ├── Booking History
    │   └── Settings
    └── Admin Flow
        ├── Admin Dashboard
        ├── All Reservations
        ├── Points Management
        └── Client Management
```

## Storage Strategy
Using local storage (shared_preferences) with sample data:
- 5 padel courts with different features
- Admin user (email: admin@padel.com, password: admin123)
- Sample users with booking history
- Initial time slots for current and next 30 days
