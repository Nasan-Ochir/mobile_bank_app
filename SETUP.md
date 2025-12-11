# Mobile Bank - Setup Guide

## Prerequisites

1. **Flutter SDK** (3.0.0 or higher)
   - Download from: https://flutter.dev/docs/get-started/install
   - Verify installation: `flutter doctor`

2. **Firebase Account**
   - Create a Firebase project at: https://console.firebase.google.com/

## Project Setup

### 1. Install Dependencies

```bash
flutter pub get
```

### 2. Firebase Configuration

#### For Android:

1. Go to Firebase Console → Project Settings → Your apps
2. Add Android app (package: `com.mobilebank.app`)
3. Download `google-services.json`
4. Place it in: `android/app/google-services.json`

#### For iOS:

1. Go to Firebase Console → Project Settings → Your apps
2. Add iOS app (bundle ID: `com.mobilebank.app`)
3. Download `GoogleService-Info.plist`
4. Place it in: `ios/Runner/GoogleService-Info.plist`

#### Enable Firebase Services:

1. **Authentication**: 
   - Go to Firebase Console → Authentication → Sign-in method
   - Enable Email/Password authentication

2. **Firestore Database**:
   - Go to Firebase Console → Firestore Database
   - Create database in test mode (for development)
   - Set up security rules (see below)

3. **Storage** (optional, for receipt storage):
   - Go to Firebase Console → Storage
   - Enable Storage

### 3. Firestore Security Rules

Add these rules in Firebase Console → Firestore Database → Rules:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users collection
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Transactions collection
    match /transactions/{transactionId} {
      allow read, write: if request.auth != null && 
        request.auth.uid == resource.data.userId;
    }
    
    // Bills collection
    match /bills/{billId} {
      allow read, write: if request.auth != null && 
        request.auth.uid == resource.data.userId;
    }
  }
}
```

### 4. Run the App

```bash
# For Android
flutter run

# For iOS
flutter run -d ios

# For specific device
flutter devices  # List available devices
flutter run -d <device-id>
```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── config/
│   └── theme.dart           # Design system
├── models/                  # Data models
│   ├── user_model.dart
│   ├── transaction_model.dart
│   └── bill_model.dart
├── services/                # Firebase services
│   └── firebase_service.dart
├── screens/                 # All app screens
│   ├── auth/
│   │   └── login_screen.dart
│   ├── home/
│   │   └── dashboard_screen.dart
│   ├── wallet/
│   │   ├── wallet_summary_screen.dart
│   │   ├── wallet_topup_screen.dart
│   │   ├── connect_wallet_screen.dart
│   │   └── confirm_wallet_connection_screen.dart
│   ├── transactions/
│   │   ├── transaction_list_screen.dart
│   │   ├── add_income_screen.dart
│   │   └── add_expense_screen.dart
│   └── bills/
│       ├── bill_list_screen.dart
│       ├── bill_details_screen.dart
│       ├── bill_payment_screen.dart
│       └── payment_confirmation_screen.dart
└── widgets/                 # Reusable components
    ├── custom_button.dart
    ├── transaction_card.dart
    └── bill_card.dart
```

## Screen Flow

### Week 1 Screens (4 screens)
1. **Login Screen** (`screens/auth/login_screen.dart`)
   - User registration and login
   - Email/password authentication

2. **Dashboard Screen** (`screens/home/dashboard_screen.dart`)
   - Wallet balance overview
   - Quick actions (Add Income, Add Expense, Bills, Transactions)
   - Recent transactions preview

3. **Wallet Summary Screen** (`screens/wallet/wallet_summary_screen.dart`)
   - Current balance display
   - Top-up and connect wallet options
   - Statistics (income, expenses, net balance)

4. **Transaction List Screen** (`screens/transactions/transaction_list_screen.dart`)
   - Filterable transaction list
   - All transaction types (income, expense, top-up, bill payment)

### Week 2 Screens (3 screens)
5. **Add Income Screen** (`screens/transactions/add_income_screen.dart`)
   - Form to add income transactions
   - Category selection
   - Amount, title, description

6. **Add Expense Screen** (`screens/transactions/add_expense_screen.dart`)
   - Form to add expense transactions
   - Category selection
   - Wallet balance validation

7. **Wallet Top-Up Screen** (`screens/wallet/wallet_topup_screen.dart`)
   - Top-up amount input
   - Quick amount buttons
   - Payment method selection

### Week 3 Screens (3 screens)
8. **Connect Wallet Screen** (`screens/wallet/connect_wallet_screen.dart`)
   - External wallet selection (PayPal, Stripe, Apple Pay, Google Pay)

9. **Confirm Wallet Connection Screen** (`screens/wallet/confirm_wallet_connection_screen.dart`)
   - Account details input
   - Connection confirmation

10. **Add Expense Screen** (variant - same as Week 2, can be customized)

### Final Screens (3 screens)
11. **Bill Details Screen** (`screens/bills/bill_details_screen.dart`)
    - Bill information display
    - Payment status
    - Pay bill action

12. **Bill Payment Screen** (`screens/bills/bill_payment_screen.dart`)
    - Payment method selection
    - Payment processing
    - Wallet balance check

13. **Payment Confirmation Screen** (`screens/bills/payment_confirmation_screen.dart`)
    - Payment success confirmation
    - Receipt display
    - QR code generation for receipt

## Design System

### Colors
- **Primary**: #6366F1 (Indigo)
- **Secondary**: #8B5CF6 (Purple)
- **Success**: #10B981 (Green)
- **Error**: #EF4444 (Red)
- **Warning**: #F59E0B (Amber)
- **Background**: #F9FAFB (Light Gray)

### Typography
- **Font Family**: Inter
- **Headings**: Bold, 20-32px
- **Body**: Regular, 12-16px
- **Buttons**: SemiBold, 16px

### Components
- Cards with rounded corners (12px radius)
- Consistent spacing (4px, 8px, 16px, 24px, 32px)
- Primary and secondary button styles
- Form inputs with consistent styling

## Features

### Implemented
- ✅ User authentication (Firebase Auth)
- ✅ Wallet balance management
- ✅ Income/Expense tracking
- ✅ Transaction history
- ✅ Bill payment flow
- ✅ Receipt generation with QR code
- ✅ Modern, clean UI/UX

### To Enhance (Future)
- State management with Provider/Riverpod
- Image upload for receipts
- Bill reminders/notifications
- Transaction export (PDF/CSV)
- Charts and analytics
- Multi-currency support
- Recurring bills/transactions

## Troubleshooting

### Firebase Not Initialized
- Ensure `google-services.json` (Android) and `GoogleService-Info.plist` (iOS) are in correct locations
- Run `flutter clean` and `flutter pub get`

### Build Errors
- Check Flutter version: `flutter --version` (should be 3.0.0+)
- Update dependencies: `flutter pub upgrade`
- Clean build: `flutter clean && flutter pub get`

### Authentication Issues
- Verify Email/Password is enabled in Firebase Console
- Check Firestore security rules
- Ensure user is properly authenticated before accessing data

## Development Notes

- All screens are ready for Firebase integration
- Models are structured for Firestore
- Services handle Firebase operations
- UI components are reusable and consistent
- Navigation uses Material routes (can be upgraded to go_router)

## Next Steps

1. Set up Firebase project and add configuration files
2. Test authentication flow
3. Test transaction creation and retrieval
4. Test bill payment flow
5. Add state management (Provider/Riverpod) for better data handling
6. Add error handling and loading states
7. Implement receipt storage in Firebase Storage
8. Add unit and widget tests

