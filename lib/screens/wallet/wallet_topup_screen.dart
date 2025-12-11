import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../../config/theme.dart';
import '../../widgets/custom_button.dart';
import '../../models/transaction_model.dart';
import '../../services/firebase_service.dart';

class WalletTopUpScreen extends StatefulWidget {
  const WalletTopUpScreen({super.key});

  @override
  State<WalletTopUpScreen> createState() => _WalletTopUpScreenState();
}

class _WalletTopUpScreenState extends State<WalletTopUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _firebaseService = FirebaseService();
  String? _selectedMethod;
  bool _isLoading = false;

  final List<String> _paymentMethods = [
    'Credit Card',
    'Debit Card',
    'Bank Transfer',
    'Digital Wallet',
  ];

  final List<double> _quickAmounts = [10, 25, 50, 100, 200, 500];

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  void _selectQuickAmount(double amount) {
    setState(() {
      _amountController.text = amount.toStringAsFixed(2);
    });
  }

  Future<void> _processTopUp() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    if (_selectedMethod == null) {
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

      final amount = double.parse(_amountController.text);

      // Create top-up transaction
      final transaction = TransactionModel(
        id: const Uuid().v4(),
        userId: user.uid,
        type: TransactionType.topUp,
        amount: amount,
        title: 'Wallet Top-Up',
        description: 'Top-up via $_selectedMethod',
        category: _selectedMethod,
        date: DateTime.now(),
      );

      await _firebaseService.addTransaction(transaction);

      // Update wallet balance
      final userProfile = await _firebaseService.getUserProfile(user.uid);
      if (userProfile != null) {
        await _firebaseService.updateWalletBalance(
          user.uid,
          userProfile.walletBalance + amount,
        );
      }

      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Wallet topped up with \$${amount.toStringAsFixed(2)}')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Top Up Wallet'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppTheme.spacingMD),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Current Balance Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppTheme.spacingMD),
                  child: Column(
                    children: [
                      Text(
                        'Current Balance',
                        style: AppTheme.bodySmall,
                      ),
                      const SizedBox(height: AppTheme.spacingXS),
                      const Text(
                        '\$0.00',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppTheme.spacingLG),
              // Amount Field
              TextFormField(
                controller: _amountController,
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: 'Top-Up Amount',
                  prefixIcon: Icon(Icons.attach_money),
                  hintText: '0.00',
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter an amount';
                  }
                  final amount = double.tryParse(value);
                  if (amount == null || amount <= 0) {
                    return 'Please enter a valid amount';
                  }
                  if (amount < 1) {
                    return 'Minimum top-up amount is \$1.00';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppTheme.spacingMD),
              // Quick Amount Buttons
              Text(
                'Quick Amount',
                style: AppTheme.bodyMedium.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: AppTheme.spacingSM),
              Wrap(
                spacing: AppTheme.spacingSM,
                runSpacing: AppTheme.spacingSM,
                children: _quickAmounts.map((amount) {
                  return InkWell(
                    onTap: () => _selectQuickAmount(amount),
                    borderRadius: BorderRadius.circular(AppTheme.radiusSM),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppTheme.spacingMD,
                        vertical: AppTheme.spacingSM,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(AppTheme.radiusSM),
                        border: Border.all(
                          color: AppTheme.primaryColor.withOpacity(0.3),
                        ),
                      ),
                      child: Text(
                        '\$${amount.toStringAsFixed(0)}',
                        style: AppTheme.bodyMedium.copyWith(
                          color: AppTheme.primaryColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: AppTheme.spacingLG),
              // Payment Method
              Text(
                'Payment Method',
                style: AppTheme.bodyMedium.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: AppTheme.spacingSM),
              ..._paymentMethods.map((method) {
                return Card(
                  margin: const EdgeInsets.only(bottom: AppTheme.spacingSM),
                  child: RadioListTile<String>(
                    title: Text(method),
                    value: method,
                    groupValue: _selectedMethod,
                    onChanged: (value) {
                      setState(() => _selectedMethod = value);
                    },
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: AppTheme.spacingMD,
                    ),
                  ),
                );
              }),
              const SizedBox(height: AppTheme.spacingXL),
              // Top Up Button
              CustomButton(
                text: 'Top Up Wallet',
                onPressed: _processTopUp,
                isLoading: _isLoading,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

