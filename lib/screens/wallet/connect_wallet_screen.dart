import 'package:flutter/material.dart';
import '../../config/theme.dart';
import '../../widgets/custom_button.dart';
import 'confirm_wallet_connection_screen.dart';

class ConnectWalletScreen extends StatefulWidget {
  const ConnectWalletScreen({super.key});

  @override
  State<ConnectWalletScreen> createState() => _ConnectWalletScreenState();
}

class _ConnectWalletScreenState extends State<ConnectWalletScreen> {
  String? _selectedWallet;

  final List<Map<String, dynamic>> _wallets = [
    {
      'name': 'PayPal',
      'icon': Icons.account_balance_wallet,
      'color': AppTheme.primaryColor,
    },
    {
      'name': 'Stripe',
      'icon': Icons.payment,
      'color': AppTheme.secondaryColor,
    },
    {
      'name': 'Apple Pay',
      'icon': Icons.apple,
      'color': AppTheme.textPrimary,
    },
    {
      'name': 'Google Pay',
      'icon': Icons.account_balance,
      'color': AppTheme.successColor,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Connect Wallet'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppTheme.spacingMD),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Select a wallet to connect',
              style: AppTheme.bodyLarge.copyWith(
                color: AppTheme.textSecondary,
              ),
            ),
            const SizedBox(height: AppTheme.spacingLG),
            // Wallet Options
            ..._wallets.map((wallet) {
              final isSelected = _selectedWallet == wallet['name'];
              return Card(
                margin: const EdgeInsets.only(bottom: AppTheme.spacingSM),
                child: InkWell(
                  onTap: () {
                    setState(() => _selectedWallet = wallet['name']);
                  },
                  borderRadius: BorderRadius.circular(AppTheme.radiusMD),
                  child: Container(
                    padding: const EdgeInsets.all(AppTheme.spacingMD),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: isSelected
                            ? AppTheme.primaryColor
                            : AppTheme.borderColor,
                        width: isSelected ? 2 : 1,
                      ),
                      borderRadius: BorderRadius.circular(AppTheme.radiusMD),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: (wallet['color'] as Color).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(AppTheme.radiusSM),
                          ),
                          child: Icon(
                            wallet['icon'] as IconData,
                            color: wallet['color'] as Color,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: AppTheme.spacingMD),
                        Expanded(
                          child: Text(
                            wallet['name'] as String,
                            style: AppTheme.bodyLarge.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        if (isSelected)
                          const Icon(
                            Icons.check_circle,
                            color: AppTheme.primaryColor,
                          ),
                      ],
                    ),
                  ),
                ),
              );
            }),
            const SizedBox(height: AppTheme.spacingXL),
            // Connect Button
            CustomButton(
              text: 'Continue',
              onPressed: _selectedWallet == null
                  ? null
                  : () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ConfirmWalletConnectionScreen(
                            walletName: _selectedWallet!,
                          ),
                        ),
                      );
                    },
            ),
          ],
        ),
      ),
    );
  }
}

