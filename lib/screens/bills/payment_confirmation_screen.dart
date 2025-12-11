import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:intl/intl.dart';
import 'dart:convert';
import '../../config/theme.dart';
import '../../widgets/custom_button.dart';
import '../../models/bill_model.dart';
import '../../models/transaction_model.dart';
import '../home/dashboard_screen.dart';

class PaymentConfirmationScreen extends StatelessWidget {
  final BillModel bill;
  final TransactionModel transaction;
  final Map<String, dynamic> receiptData;

  const PaymentConfirmationScreen({
    super.key,
    required this.bill,
    required this.transaction,
    required this.receiptData,
  });

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('MMMM dd, yyyy • hh:mm a');
    final qrData = jsonEncode(receiptData);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment Confirmation'),
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppTheme.spacingMD),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Success Icon
            Center(
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppTheme.successColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_circle,
                  size: 50,
                  color: AppTheme.successColor,
                ),
              ),
            ),
            const SizedBox(height: AppTheme.spacingLG),
            // Success Message
            Text(
              'Payment Successful!',
              style: AppTheme.heading2,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppTheme.spacingSM),
            Text(
              'Your payment has been processed successfully',
              style: AppTheme.bodyMedium.copyWith(
                color: AppTheme.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppTheme.spacingXL),
            // Receipt Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppTheme.spacingMD),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Receipt',
                      style: AppTheme.heading3,
                    ),
                    const Divider(height: AppTheme.spacingLG),
                    _ReceiptRow(
                      label: 'Transaction ID',
                      value: transaction.id.substring(0, 8).toUpperCase(),
                    ),
                    const SizedBox(height: AppTheme.spacingSM),
                    _ReceiptRow(
                      label: 'Bill',
                      value: bill.title,
                    ),
                    const SizedBox(height: AppTheme.spacingSM),
                    _ReceiptRow(
                      label: 'Amount',
                      value: '\$${bill.amount.toStringAsFixed(2)}',
                      valueStyle: AppTheme.heading3.copyWith(
                        color: AppTheme.primaryColor,
                      ),
                    ),
                    const SizedBox(height: AppTheme.spacingSM),
                    _ReceiptRow(
                      label: 'Date',
                      value: dateFormat.format(DateTime.now()),
                    ),
                    const SizedBox(height: AppTheme.spacingSM),
                    _ReceiptRow(
                      label: 'Status',
                      value: 'Paid',
                      valueStyle: AppTheme.bodyMedium.copyWith(
                        color: AppTheme.successColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppTheme.spacingLG),
            // QR Code Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppTheme.spacingLG),
                child: Column(
                  children: [
                    Text(
                      'Receipt QR Code',
                      style: AppTheme.heading3,
                    ),
                    const SizedBox(height: AppTheme.spacingMD),
                    Text(
                      'Scan to view receipt details',
                      style: AppTheme.bodySmall,
                    ),
                    const SizedBox(height: AppTheme.spacingLG),
                    Container(
                      padding: const EdgeInsets.all(AppTheme.spacingMD),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(AppTheme.radiusMD),
                        border: Border.all(color: AppTheme.borderColor),
                      ),
                      child: QrImageView(
                        data: qrData,
                        version: QrVersions.auto,
                        size: 200.0,
                        backgroundColor: Colors.white,
                      ),
                    ),
                    const SizedBox(height: AppTheme.spacingMD),
                    Text(
                      'Transaction ID: ${transaction.id.substring(0, 8).toUpperCase()}',
                      style: AppTheme.bodySmall.copyWith(
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppTheme.spacingXL),
            // Action Buttons
            CustomButton(
              text: 'Download Receipt',
              onPressed: () {
                // Implement receipt download functionality
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Receipt download feature coming soon')),
                );
              },
            ),
            const SizedBox(height: AppTheme.spacingMD),
            CustomButton(
              text: 'Back to Dashboard',
              onPressed: () {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => const DashboardScreen()),
                  (route) => false,
                );
              },
              isPrimary: false,
            ),
          ],
        ),
      ),
    );
  }
}

class _ReceiptRow extends StatelessWidget {
  final String label;
  final String value;
  final TextStyle? valueStyle;

  const _ReceiptRow({
    required this.label,
    required this.value,
    this.valueStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTheme.bodyMedium.copyWith(
            color: AppTheme.textSecondary,
          ),
        ),
        Text(
          value,
          style: valueStyle ?? AppTheme.bodyMedium.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

