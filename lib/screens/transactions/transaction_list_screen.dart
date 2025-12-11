import 'package:flutter/material.dart';
import '../../config/theme.dart';
import '../../widgets/transaction_card.dart';
import '../../models/transaction_model.dart';

class TransactionListScreen extends StatefulWidget {
  const TransactionListScreen({super.key});

  @override
  State<TransactionListScreen> createState() => _TransactionListScreenState();
}

class _TransactionListScreenState extends State<TransactionListScreen> {
  String _selectedFilter = 'All';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Transactions'),
      ),
      body: Column(
        children: [
          // Filter Chips
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppTheme.spacingMD,
              vertical: AppTheme.spacingSM,
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _FilterChip(
                    label: 'All',
                    isSelected: _selectedFilter == 'All',
                    onTap: () => setState(() => _selectedFilter = 'All'),
                  ),
                  const SizedBox(width: AppTheme.spacingSM),
                  _FilterChip(
                    label: 'Income',
                    isSelected: _selectedFilter == 'Income',
                    onTap: () => setState(() => _selectedFilter = 'Income'),
                  ),
                  const SizedBox(width: AppTheme.spacingSM),
                  _FilterChip(
                    label: 'Expense',
                    isSelected: _selectedFilter == 'Expense',
                    onTap: () => setState(() => _selectedFilter = 'Expense'),
                  ),
                  const SizedBox(width: AppTheme.spacingSM),
                  _FilterChip(
                    label: 'Top Up',
                    isSelected: _selectedFilter == 'Top Up',
                    onTap: () => setState(() => _selectedFilter = 'Top Up'),
                  ),
                ],
              ),
            ),
          ),
          const Divider(height: 1),
          // Transaction List
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(AppTheme.spacingMD),
              children: [
                // Empty state - replace with actual transactions from Firebase
                _EmptyState(
                  icon: Icons.receipt_long_outlined,
                  message: 'No transactions yet',
                  subtitle: 'Your transaction history will appear here',
                ),
                // Example transaction cards (commented out - will be populated from Firebase)
                /*
                TransactionCard(
                  transaction: TransactionModel(
                    id: '1',
                    userId: 'user1',
                    type: TransactionType.income,
                    amount: 5000.0,
                    title: 'Salary',
                    category: 'Work',
                    date: DateTime.now(),
                  ),
                ),
                TransactionCard(
                  transaction: TransactionModel(
                    id: '2',
                    userId: 'user1',
                    type: TransactionType.expense,
                    amount: 50.0,
                    title: 'Groceries',
                    category: 'Food',
                    date: DateTime.now().subtract(const Duration(days: 1)),
                  ),
                ),
                */
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppTheme.radiusXL),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppTheme.spacingMD,
          vertical: AppTheme.spacingSM,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? AppTheme.primaryColor
              : AppTheme.surfaceColor,
          borderRadius: BorderRadius.circular(AppTheme.radiusXL),
          border: Border.all(
            color: isSelected
                ? AppTheme.primaryColor
                : AppTheme.borderColor,
          ),
        ),
        child: Text(
          label,
          style: AppTheme.bodyMedium.copyWith(
            color: isSelected ? Colors.white : AppTheme.textPrimary,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final IconData icon;
  final String message;
  final String? subtitle;

  const _EmptyState({
    required this.icon,
    required this.message,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppTheme.spacingXL * 2),
      child: Column(
        children: [
          Icon(
            icon,
            size: 80,
            color: AppTheme.textTertiary,
          ),
          const SizedBox(height: AppTheme.spacingMD),
          Text(
            message,
            style: AppTheme.bodyLarge.copyWith(
              color: AppTheme.textSecondary,
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: AppTheme.spacingXS),
            Text(
              subtitle!,
              style: AppTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }
}

