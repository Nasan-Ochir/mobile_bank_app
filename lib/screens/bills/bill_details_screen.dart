import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../config/theme.dart';
import '../../widgets/custom_button.dart';
import '../../models/bill_model.dart';
import 'bill_payment_screen.dart';

class BillDetailsScreen extends StatelessWidget {
  final BillModel bill;

  const BillDetailsScreen({
    super.key,
    required this.bill,
  });

  Color get statusColor {
    switch (bill.status) {
      case BillStatus.pending:
        return AppTheme.warningColor;
      case BillStatus.paid:
        return AppTheme.successColor;
      case BillStatus.overdue:
        return AppTheme.errorColor;
    }
  }

  String get statusText {
    switch (bill.status) {
      case BillStatus.pending:
        return 'Pending';
      case BillStatus.paid:
        return 'Paid';
      case BillStatus.overdue:
        return 'Overdue';
    }
  }

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('MMMM dd, yyyy');
    final isOverdue = bill.status == BillStatus.overdue ||
        (bill.status == BillStatus.pending && bill.dueDate.isBefore(DateTime.now()));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bill Details'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppTheme.spacingMD),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Bill Header Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppTheme.spacingLG),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            bill.title,
                            style: AppTheme.heading2,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppTheme.spacingMD,
                            vertical: AppTheme.spacingSM,
                          ),
                          decoration: BoxDecoration(
                            color: statusColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(AppTheme.radiusSM),
                          ),
                          child: Text(
                            statusText,
                            style: AppTheme.bodyMedium.copyWith(
                              color: statusColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppTheme.spacingLG),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Amount Due',
                              style: AppTheme.bodySmall,
                            ),
                            const SizedBox(height: AppTheme.spacingXS),
                            Text(
                              '\$${bill.amount.toStringAsFixed(2)}',
                              style: const TextStyle(
                                fontSize: 36,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppTheme.spacingMD),
            // Bill Information
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppTheme.spacingMD),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Bill Information',
                      style: AppTheme.heading3,
                    ),
                    const SizedBox(height: AppTheme.spacingMD),
                    _InfoRow(
                      label: 'Description',
                      value: bill.description,
                    ),
                    const Divider(height: AppTheme.spacingLG),
                    _InfoRow(
                      label: 'Due Date',
                      value: dateFormat.format(bill.dueDate),
                      valueColor: isOverdue ? AppTheme.errorColor : null,
                    ),
                    if (bill.category != null) ...[
                      const Divider(height: AppTheme.spacingLG),
                      _InfoRow(
                        label: 'Category',
                        value: bill.category!,
                      ),
                    ],
                    if (bill.paidDate != null) ...[
                      const Divider(height: AppTheme.spacingLG),
                      _InfoRow(
                        label: 'Paid Date',
                        value: dateFormat.format(bill.paidDate!),
                      ),
                    ],
                    if (bill.paymentMethod != null) ...[
                      const Divider(height: AppTheme.spacingLG),
                      _InfoRow(
                        label: 'Payment Method',
                        value: bill.paymentMethod!,
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppTheme.spacingXL),
            // Action Button
            if (bill.status != BillStatus.paid)
              CustomButton(
                text: 'Pay Bill',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => BillPaymentScreen(bill: bill),
                    ),
                  );
                },
              )
            else
              Card(
                color: AppTheme.successColor.withOpacity(0.1),
                child: Padding(
                  padding: const EdgeInsets.all(AppTheme.spacingMD),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.check_circle,
                        color: AppTheme.successColor,
                      ),
                      const SizedBox(width: AppTheme.spacingSM),
                      Text(
                        'This bill has been paid',
                        style: AppTheme.bodyMedium.copyWith(
                          color: AppTheme.successColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const _InfoRow({
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 120,
          child: Text(
            label,
            style: AppTheme.bodySmall.copyWith(
              color: AppTheme.textSecondary,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: AppTheme.bodyMedium.copyWith(
              color: valueColor ?? AppTheme.textPrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}

