import 'package:flutter/material.dart';
import '../../config/theme.dart';
import '../../widgets/custom_button.dart';

class ConfirmWalletConnectionScreen extends StatefulWidget {
  final String walletName;

  const ConfirmWalletConnectionScreen({
    super.key,
    required this.walletName,
  });

  @override
  State<ConfirmWalletConnectionScreen> createState() =>
      _ConfirmWalletConnectionScreenState();
}

class _ConfirmWalletConnectionScreenState
    extends State<ConfirmWalletConnectionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _accountController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _accountController.dispose();
    super.dispose();
  }

  Future<void> _confirmConnection() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      setState(() => _isLoading = false);
      Navigator.of(context).popUntil((route) => route.isFirst);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${widget.walletName} connected successfully'),
          backgroundColor: AppTheme.successColor,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Confirm Connection'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppTheme.spacingMD),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: AppTheme.spacingXL),
              // Wallet Icon
              Center(
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(AppTheme.radiusLG),
                  ),
                  child: const Icon(
                    Icons.account_balance_wallet,
                    size: 50,
                    color: AppTheme.primaryColor,
                  ),
                ),
              ),
              const SizedBox(height: AppTheme.spacingLG),
              // Wallet Name
              Text(
                'Connect ${widget.walletName}',
                style: AppTheme.heading2,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppTheme.spacingSM),
              Text(
                'Enter your ${widget.walletName} account details to connect',
                style: AppTheme.bodyMedium.copyWith(
                  color: AppTheme.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppTheme.spacingXL),
              // Account Field
              TextFormField(
                controller: _accountController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: '${widget.walletName} Account',
                  prefixIcon: const Icon(Icons.email),
                  hintText: 'Enter your account email or ID',
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your account details';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppTheme.spacingMD),
              // Security Note
              Card(
                color: AppTheme.primaryColor.withOpacity(0.05),
                child: Padding(
                  padding: const EdgeInsets.all(AppTheme.spacingMD),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.lock_outline,
                        color: AppTheme.primaryColor,
                        size: 20,
                      ),
                      const SizedBox(width: AppTheme.spacingSM),
                      Expanded(
                        child: Text(
                          'Your account information is encrypted and secure',
                          style: AppTheme.bodySmall.copyWith(
                            color: AppTheme.primaryColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppTheme.spacingXL),
              // Confirm Button
              CustomButton(
                text: 'Confirm Connection',
                onPressed: _confirmConnection,
                isLoading: _isLoading,
              ),
              const SizedBox(height: AppTheme.spacingMD),
              // Cancel Button
              CustomButton(
                text: 'Cancel',
                onPressed: () => Navigator.of(context).pop(),
                isPrimary: false,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

