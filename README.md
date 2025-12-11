# Mobile Bank - Personal Finance App

A modern Flutter mobile application for personal finance management, featuring income/expense tracking, wallet management, and bill payments.

## 🚀 Features

- ✅ User registration and authentication (Firebase)
- ✅ Wallet balance management and top-up
- ✅ Income and expense tracking
- ✅ Transaction history with filtering
- ✅ Bill payment with receipt generation
- ✅ QR code generation for receipts
- ✅ Clean, modern UI/UX design
- ✅ 13 complete screens with full navigation flow

## 📱 Screens Overview

### Week 1: Foundation (4 screens)
1. **Login/Onboarding** - User authentication and registration
2. **Dashboard** - Home screen with wallet balance and quick actions
3. **Wallet Summary** - Detailed wallet view with statistics
4. **Transaction List** - Filterable list of all transactions

### Week 2: Data Entry (3 screens)
5. **Add Income** - Form to record income transactions
6. **Add Expense** - Form to record expense transactions
7. **Wallet Top-Up** - Add funds to wallet with payment method selection

### Week 3: Wallet Integration (3 screens)
8. **Connect Wallet** - Link external payment wallets
9. **Confirm Wallet Connection** - Verify and complete wallet connection
10. **Add Expense** (variant) - Alternative expense entry flow

### Final: Bill Payment (3 screens)
11. **Bill Details** - View bill information and payment status
12. **Bill Payment** - Process bill payment with method selection
13. **Payment Confirmation** - Receipt with QR code generation

## 🏗️ Project Structure

```
lib/
├── main.dart                    # App entry point
├── config/
│   └── theme.dart              # Design system (colors, typography)
├── models/                     # Data models
│   ├── user_model.dart
│   ├── transaction_model.dart
│   └── bill_model.dart
├── services/                   # Firebase services
│   └── firebase_service.dart
├── screens/                    # All app screens
│   ├── auth/                   # Authentication
│   │   └── login_screen.dart
│   ├── home/                   # Dashboard
│   │   └── dashboard_screen.dart
│   ├── wallet/                 # Wallet management
│   │   ├── wallet_summary_screen.dart
│   │   ├── wallet_topup_screen.dart
│   │   ├── connect_wallet_screen.dart
│   │   └── confirm_wallet_connection_screen.dart
│   ├── transactions/           # Transactions
│   │   ├── transaction_list_screen.dart
│   │   ├── add_income_screen.dart
│   │   └── add_expense_screen.dart
│   └── bills/                  # Bill payments
│       ├── bill_list_screen.dart
│       ├── bill_details_screen.dart
│       ├── bill_payment_screen.dart
│       └── payment_confirmation_screen.dart
└── widgets/                    # Reusable components
    ├── custom_button.dart
    ├── transaction_card.dart
    └── bill_card.dart
```

## 🎨 Design System

- **Primary Color**: #6366F1 (Indigo)
- **Secondary Color**: #8B5CF6 (Purple)
- **Success**: #10B981 (Green)
- **Error**: #EF4444 (Red)
- **Warning**: #F59E0B (Amber)
- **Background**: #F9FAFB (Light Gray)
- **Typography**: Inter font family
- **Components**: Cards, buttons, forms with consistent styling

## 🛠️ Quick Start

1. **Install Flutter SDK** (3.0.0 or higher)
   ```bash
   flutter --version
   ```

2. **Install Dependencies**
   ```bash
   flutter pub get
   ```

3. **Set up Firebase**
   - Create Firebase project at https://console.firebase.google.com/
   - Add Android app (package: `com.mobilebank.app`)
   - Add iOS app (bundle ID: `com.mobilebank.app`)
   - Download configuration files:
     - `android/app/google-services.json`
     - `ios/Runner/GoogleService-Info.plist`
   - Enable Authentication (Email/Password)
   - Create Firestore database
   - See [SETUP.md](SETUP.md) for detailed instructions

4. **Run the App**
   ```bash
   flutter run
   ```

## 📚 Documentation

- **[SETUP.md](SETUP.md)** - Detailed setup and configuration guide
- **[NAVIGATION_FLOW.md](NAVIGATION_FLOW.md)** - Complete navigation flow and screen details

## 🔧 Technologies

- **Flutter** - UI framework
- **Firebase Auth** - User authentication
- **Cloud Firestore** - Database
- **QR Flutter** - QR code generation
- **Material Design 3** - UI components

## 📋 Requirements

- Flutter SDK 3.0.0+
- Dart 3.0.0+
- Firebase project
- Android Studio / Xcode (for mobile builds)

## 🎯 Next Steps

1. Set up Firebase project and add configuration files
2. Test authentication flow
3. Test transaction creation and retrieval
4. Test bill payment flow
5. Add state management (Provider/Riverpod)
6. Implement receipt storage in Firebase Storage
7. Add unit and widget tests

## 📝 Notes

- All screens are fully implemented and ready for Firebase integration
- Models are structured for Firestore compatibility
- Services handle all Firebase operations
- UI components are reusable and follow design system
- Navigation uses Material routes (can be upgraded to go_router)

