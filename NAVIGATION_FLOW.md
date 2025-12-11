# Navigation Flow & Screen Structure

## Complete Screen Flow

```
┌─────────────────────────────────────────────────────────────┐
│                    LOGIN/ONBOARDING                         │
│              (screens/auth/login_screen.dart)                 │
│  • Email/Password authentication                             │
│  • User registration                                         │
└──────────────────────┬──────────────────────────────────────┘
                       │
                       ▼
┌─────────────────────────────────────────────────────────────┐
│                      DASHBOARD                               │
│            (screens/home/dashboard_screen.dart)              │
│  • Wallet balance card                                       │
│  • Quick actions (Income, Expense, Bills, Transactions)     │
│  • Recent transactions preview                              │
└───┬──────────┬──────────┬──────────┬───────────────────────┘
    │          │          │          │
    │          │          │          └───► Transaction List
    │          │          │                (transaction_list_screen.dart)
    │          │          │
    │          │          └───► Bill List
    │          │                (bill_list_screen.dart)
    │          │                      │
    │          │                      ▼
    │          │                Bill Details
    │          │                (bill_details_screen.dart)
    │          │                      │
    │          │                      ▼
    │          │                Bill Payment
    │          │                (bill_payment_screen.dart)
    │          │                      │
    │          │                      ▼
    │          │                Payment Confirmation
    │          │                (payment_confirmation_screen.dart)
    │          │                • Receipt with QR Code
    │          │
    │          └───► Wallet Summary
    │                (wallet_summary_screen.dart)
    │                      │
    │                      ├───► Wallet Top-Up
    │                      │     (wallet_topup_screen.dart)
    │                      │
    │                      └───► Connect Wallet
    │                            (connect_wallet_screen.dart)
    │                                  │
    │                                  ▼
    │                            Confirm Connection
    │                            (confirm_wallet_connection_screen.dart)
    │
    └───► Add Income
          (add_income_screen.dart)
          └───► Returns to Dashboard

    └───► Add Expense
          (add_expense_screen.dart)
          └───► Returns to Dashboard
```

## Screen Details

### Week 1: Foundation Screens

#### 1. Login Screen
- **Path**: `screens/auth/login_screen.dart`
- **Features**: 
  - Email/password authentication
  - Toggle between login and signup
  - Form validation
  - Firebase authentication integration
- **Navigation**: → Dashboard (on successful login)

#### 2. Dashboard Screen
- **Path**: `screens/home/dashboard_screen.dart`
- **Features**:
  - Wallet balance display (gradient card)
  - Quick action buttons
  - Recent transactions preview
  - Navigation hub to all features
- **Navigation**: 
  - → Wallet Summary
  - → Transaction List
  - → Add Income
  - → Add Expense
  - → Bill List

#### 3. Wallet Summary Screen
- **Path**: `screens/wallet/wallet_summary_screen.dart`
- **Features**:
  - Current balance display
  - Top-up button
  - Connect wallet button
  - Statistics (income, expenses, net balance)
- **Navigation**:
  - → Wallet Top-Up
  - → Connect Wallet

#### 4. Transaction List Screen
- **Path**: `screens/transactions/transaction_list_screen.dart`
- **Features**:
  - Filterable transaction list (All, Income, Expense, Top Up)
  - Transaction cards with icons
  - Empty state handling
- **Navigation**: ← Dashboard

### Week 2: Data Entry Screens

#### 5. Add Income Screen
- **Path**: `screens/transactions/add_income_screen.dart`
- **Features**:
  - Amount input
  - Title input
  - Category dropdown
  - Description (optional)
  - Wallet balance update on save
- **Navigation**: ← Dashboard → Dashboard (on save)

#### 6. Add Expense Screen
- **Path**: `screens/transactions/add_expense_screen.dart`
- **Features**:
  - Amount input
  - Title input
  - Category dropdown
  - Description (optional)
  - Wallet balance validation
  - Wallet balance update on save
- **Navigation**: ← Dashboard → Dashboard (on save)

#### 7. Wallet Top-Up Screen
- **Path**: `screens/wallet/wallet_topup_screen.dart`
- **Features**:
  - Current balance display
  - Amount input
  - Quick amount buttons ($10, $25, $50, $100, $200, $500)
  - Payment method selection
  - Top-up transaction creation
- **Navigation**: ← Wallet Summary → Wallet Summary (on success)

### Week 3: Wallet Connection Screens

#### 8. Connect Wallet Screen
- **Path**: `screens/wallet/connect_wallet_screen.dart`
- **Features**:
  - External wallet options (PayPal, Stripe, Apple Pay, Google Pay)
  - Wallet selection
  - Visual wallet cards
- **Navigation**: ← Wallet Summary → Confirm Connection

#### 9. Confirm Wallet Connection Screen
- **Path**: `screens/wallet/confirm_wallet_connection_screen.dart`
- **Features**:
  - Account details input
  - Security notice
  - Connection confirmation
- **Navigation**: ← Connect Wallet → Dashboard (on success)

#### 10. Add Expense (Variant)
- Same as Week 2 Add Expense Screen
- Can be customized for specific use cases

### Final: Bill Payment Flow

#### 11. Bill List Screen
- **Path**: `screens/bills/bill_list_screen.dart`
- **Features**:
  - Filterable bill list (All, Pending, Paid, Overdue)
  - Bill cards with status indicators
  - Empty state handling
- **Navigation**: ← Dashboard → Bill Details

#### 12. Bill Details Screen
- **Path**: `screens/bills/bill_details_screen.dart`
- **Features**:
  - Bill information display
  - Amount due
  - Due date (with overdue indicator)
  - Status badge
  - Pay bill button (if not paid)
- **Navigation**: ← Bill List → Bill Payment

#### 13. Bill Payment Screen
- **Path**: `screens/bills/bill_payment_screen.dart`
- **Features**:
  - Bill summary
  - Payment method selection
  - Wallet balance check
  - Payment processing
  - Transaction creation
- **Navigation**: ← Bill Details → Payment Confirmation

#### 14. Payment Confirmation Screen
- **Path**: `screens/bills/payment_confirmation_screen.dart`
- **Features**:
  - Success confirmation
  - Receipt display
  - QR code generation (with transaction data)
  - Download receipt option
  - Back to dashboard
- **Navigation**: ← Bill Payment → Dashboard

## Data Flow

### Transaction Flow
1. User adds income/expense → Transaction created in Firestore
2. Wallet balance updated in user document
3. Transaction appears in transaction list
4. Dashboard shows updated balance

### Bill Payment Flow
1. User views bill → Bill details displayed
2. User selects payment method → Payment processed
3. Transaction created → Bill status updated to "Paid"
4. Receipt generated → QR code created with transaction data
5. Confirmation shown → User can download receipt

### Wallet Top-Up Flow
1. User enters amount → Selects payment method
2. Top-up transaction created → Wallet balance updated
3. User returns to wallet summary → Updated balance displayed

## Navigation Patterns

- **Stack Navigation**: Used for sequential flows (Bill Details → Payment → Confirmation)
- **Replace Navigation**: Used when returning to dashboard after actions
- **Pop Navigation**: Used to go back in navigation stack
- **Push and Remove Until**: Used to reset navigation stack (e.g., after payment confirmation)

## State Management

Currently using:
- Local state (StatefulWidget) for form inputs
- Firebase streams for real-time data
- Future-based operations for async tasks

Recommended enhancement:
- Add Provider or Riverpod for global state management
- Centralize wallet balance state
- Manage transaction list state
- Handle authentication state

