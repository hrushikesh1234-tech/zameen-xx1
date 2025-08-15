# ZameenX - Land Portfolio & Matchmaking App

A Flutter mobile application for connecting landowners, agents, and buyers in the Lonavala-Pune region.

## Features

### Core Features (MVP)
- **Role-based Authentication**: Agent, Buyer, and Admin roles with OTP verification
- **Agent Dashboard**: Property listing management with media and document uploads
- **Buyer Dashboard**: Property search with advanced filters and map view
- **Enquiry Management**: All buyer enquiries routed through admin for coordination
- **Document Management**: Support for 7/12, Ferfar, NA papers, and court case documents
- **Google Maps Integration**: Location-based property search and mapping

### User Roles
- **Agent**: List and manage land properties, view enquiries
- **Buyer**: Search properties, send enquiries through admin
- **Admin**: Manage all enquiries, coordinate between buyers and agents

## Tech Stack

- **Frontend**: Flutter (Dart)
- **Backend**: Firebase (Auth, Firestore, Storage)
- **Maps**: Google Maps API
- **State Management**: Riverpod
- **Navigation**: GoRouter
- **Image Handling**: Image Picker, Cached Network Image

## Getting Started

### Prerequisites
- Flutter SDK (>=3.10.0)
- Dart SDK (>=3.0.0)
- Android Studio / Xcode for mobile development
- Firebase project setup

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd zameenx
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Firebase Setup**
   - Create a new Firebase project
   - Enable Authentication (Phone), Firestore, and Storage
   - Download `google-services.json` (Android) and `GoogleService-Info.plist` (iOS)
   - Place them in respective platform folders
   - Update `firebase_options.dart` with your project configuration

4. **Google Maps Setup**
   - Get Google Maps API key from Google Cloud Console
   - Enable Maps SDK for Android/iOS
   - Update API key in:
     - `android/app/src/main/AndroidManifest.xml`
     - `lib/core/config/app_config.dart`

5. **Run the app**
   ```bash
   flutter run
   ```

## Project Structure

```
lib/
├── core/
│   ├── config/          # App configuration
│   ├── models/          # Data models
│   ├── router/          # Navigation setup
│   └── theme/           # App theming
├── features/
│   ├── auth/            # Authentication
│   ├── agent/           # Agent functionality
│   ├── buyer/           # Buyer functionality
│   ├── admin/           # Admin functionality
│   ├── onboarding/      # App onboarding
│   └── profile/         # User profile
└── main.dart
```

## Configuration

### Firebase Configuration
Update `lib/firebase_options.dart` with your Firebase project details:
- Project ID
- API Keys
- App IDs
- Storage bucket

### Google Maps Configuration
Update `lib/core/config/app_config.dart`:
```dart
static const String googleMapsApiKey = 'YOUR_GOOGLE_MAPS_API_KEY';
```

### Permissions
The app requires the following permissions:
- **Location**: For property location and nearby search
- **Camera**: For property photo capture
- **Storage**: For document and media uploads
- **SMS**: For OTP verification

## Database Schema

### Users Collection
```
users/{userId}
├── email: string
├── phone: string
├── name: string
├── role: string (agent|buyer|admin)
├── isVerified: boolean
├── createdAt: timestamp
└── updatedAt: timestamp
```

### Properties Collection
```
properties/{propertyId}
├── agentId: string
├── title: string
├── description: string
├── size: number (acres)
├── price: number
├── location: object
├── images: array
├── documents: array
├── landTypes: array
├── status: string
├── createdAt: timestamp
└── updatedAt: timestamp
```

### Enquiries Collection
```
enquiries/{enquiryId}
├── buyerId: string
├── propertyId: string
├── agentId: string
├── buyerName: string
├── buyerPhone: string
├── message: string
├── status: string
├── createdAt: timestamp
└── updatedAt: timestamp
```

## Business Model

### Monetization
- **Verified Listings**: ₹499-₹1999 per listing
- **Lead Credits**: ₹999 for 10 enquiries
- **JV Coordination**: 1-2% commission on deals

### Target Metrics
- 500+ agents onboarded (6 months)
- 1,000+ properties listed
- ₹5L+ revenue (Year 1)
- 100+ JV inquiries handled

## Development Guidelines

### Code Style
- Follow Flutter/Dart style guidelines
- Use meaningful variable and function names
- Add comments for complex logic
- Maintain consistent file structure

### State Management
- Use Riverpod for state management
- Separate business logic from UI
- Use providers for data fetching and caching

### Error Handling
- Implement proper error handling for all async operations
- Show user-friendly error messages
- Log errors for debugging

## Testing

Run tests using:
```bash
flutter test
```

## Building for Production

### Android
```bash
flutter build apk --release
# or
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

This project is proprietary software. All rights reserved.

## Support

For support and queries, contact: support@zameenx.com

## Roadmap

### Phase 1 (MVP) - Completed
- [x] Authentication system
- [x] Basic property listing
- [x] Enquiry management
- [x] Role-based dashboards

### Phase 2 (Post-MVP)
- [ ] Smart matchmaking engine
- [ ] In-app chat system
- [ ] Payment gateway integration
- [ ] Advanced analytics
- [ ] Push notifications
- [ ] Offline support

### Phase 3 (Future)
- [ ] AI-powered property recommendations
- [ ] Virtual property tours
- [ ] Document verification system
- [ ] Multi-language support
- [ ] Web admin panel