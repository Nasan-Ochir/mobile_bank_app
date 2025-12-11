import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../../config/theme.dart';
import '../../widgets/custom_button.dart';
import '../../models/bill_model.dart';
import '../../models/transaction_model.dart';
import '../../services/firebase_service.dart';
import 'payment_confirmation_screen.dart';

class BillPaymentScreen extends StatefulWidget {
  final BillModel bill;

  const BillPaymentScreen({
    super.key,
    required this.bill,
  });

  @override
  State<BillPaymentScreen> createState() => _BillPaymentScreenState();
}

class _BillPaymentScreenState extends State<BillPaymentScreen> {
  final _firebaseService = FirebaseService();
  String? _selectedPaymentMethod;
  bool _isLoading = false;

  final List<String> _paymentMethods = [
    'Wallet Balance',
    'Credit Card',
    'Debit Card',
    'Bank Transfer',
  ];

  Future<void> _processPayment() async {
    if (_selectedPaymentMethod == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a payment method')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final user = _firebaseService.currentUser;
      if (user == null) {
        throw Exception('User not logged in');
      }

      // Check wallet balance if paying from wallet
      if (_selectedPaymentMethod == 'Wallet Balance') {
        final userProfile = await _firebaseService.getUserProfile(user.uid);
        if (userProfile == null || userProfile.walletBalance < widget.bill.amount) {
          throw Exception('Insufficient wallet balance');
        }
      }

      // Create payment transaction
      final transaction = TransactionModel(
        id: const Uuid().v4(),
        userId: user.uid,
        type: TransactionType.billPayment,
        amount: widget.bill.amount,
        title: widget.bill.title,
        description: widget.bill.description,
        category: widget.bill.category,
        date: DateTime.now(),
      );

      await _firebaseService.addTransaction(transaction);

      // Update wallet balance if paying from wallet
      if (_selectedPaymentMethod == 'Wallet Balance') {
        final userProfile = await _firebaseService.getUserProfile(user.uid);
        if (userProfile != null) {
          await _firebaseService.updateWalletBalance(
            user.uid,
            userProfile.walletBalance - widget.bill.amount,
          );
        }
      }

      // Update bill status
      await _firebaseService.updateBillStatus(
        widget.bill.id,
        BillStatus.paid,
      );

      // Generate receipt data (QR code will be generated in confirmation screen)
      final receiptData = {
        'transactionId': transaction.id,
        'billId': widget.bill.id,
        'amount': widget.bill.amount,
        'title': widget.bill.title,
        'paymentMethod': _selectedPaymentMethod,
        'date': DateTime.now().toIso8601String(),
      };

      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => PaymentConfirmationScreen(
              bill: widget.bill,
              transaction: transaction,
              receiptData: receiptData,
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pay Bill'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppTheme.spacingMD),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Bill Summary Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppTheme.spacingMD),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Bill Summary',
                      style: AppTheme.heading3,
                    ),
                    const SizedBox(height: AppTheme.spacingMD),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          widget.bill.title,
                          style: AppTheme.bodyLarge.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '\$${widget.bill.amount.toStringAsFixed(2)}',
                          style: AppTheme.heading3.copyWith(
                            color: AppTheme.primaryColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppTheme.spacingLG),
            // Payment Method Selection
            Text(
              'Select Payment Method',
              style: AppTheme.heading3,
            ),
            const SizedBox(height: AppTheme.spacingMD),
            ..._paymentMethods.map((method) {
              final isSelected = _selectedPaymentMethod == method;
              return Card(
                margin: const EdgeInsets.only(bottom: AppTheme.spacingSM),
                child: RadioListTile<String>(
                  title: Text(method),
                  value: method,
                  groupValue: _selectedPaymentMethod,
                  onChanged: (value) {
                    setState(() => _selectedPaymentMethod = value);
                  },
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: AppTheme.spacingMD,
                  ),
                ),
              );
            }),
            const SizedBox(height: AppTheme.spacingXL),
            // Payment Summary
            Card(
              color: AppTheme.primaryColor.withOpacity(0.05),
              child: Padding(
                padding: const EdgeInsets.all(AppTheme.spacingMD),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Total Amount',
                          style: AppTheme.bodyLarge.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '\$${widget.bill.amount.toStringAsFixed(2)}',
                          style: AppTheme.heading3.copyWith(
                            color: AppTheme.primaryColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppTheme.spacingXL),
            // Pay Button
            CustomButton(
              text: 'Pay \$${widget.bill.amount.toStringAsFixed(2)}',
              onPressed: _processPayment,
              isLoading: _isLoading,
            ),
          ],
        ),
      ),
    );
  }
}

