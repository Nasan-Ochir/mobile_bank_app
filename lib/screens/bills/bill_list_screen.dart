import 'package:flutter/material.dart';
import '../../config/theme.dart';
import '../../widgets/bill_card.dart';
import '../../models/bill_model.dart';
import 'bill_details_screen.dart';

class BillListScreen extends StatefulWidget {
  const BillListScreen({super.key});

  @override
  State<BillListScreen> createState() => _BillListScreenState();
}

class _BillListScreenState extends State<BillListScreen> {
  String _selectedFilter = 'All';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bills'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              // Navigate to add bill screen (not implemented in requirements)
            },
          ),
        ],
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
                    label: 'Pending',
                    isSelected: _selectedFilter == 'Pending',
                    onTap: () => setState(() => _selectedFilter = 'Pending'),
                  ),
                  const SizedBox(width: AppTheme.spacingSM),
                  _FilterChip(
                    label: 'Paid',
                    isSelected: _selectedFilter == 'Paid',
                    onTap: () => setState(() => _selectedFilter = 'Paid'),
                  ),
                  const SizedBox(width: AppTheme.spacingSM),
                  _FilterChip(
                    label: 'Overdue',
                    isSelected: _selectedFilter == 'Overdue',
                    onTap: () => setState(() => _selectedFilter = 'Overdue'),
                  ),
                ],
              ),
            ),
          ),
          const Divider(height: 1),
          // Bill List
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(AppTheme.spacingMD),
              children: [
                // Empty state - replace with actual bills from Firebase
                _EmptyState(
                  icon: Icons.receipt_long_outlined,
                  message: 'No bills yet',
                  subtitle: 'Your bills will appear here',
                ),
                // Example bill cards (commented out - will be populated from Firebase)
                /*
                BillCard(
                  bill: BillModel(
                    id: '1',
                    userId: 'user1',
                    title: 'Electricity Bill',
                    description: 'Monthly electricity bill for December',
                    amount: 150.0,
                    dueDate: DateTime.now().add(const Duration(days: 5)),
                    status: BillStatus.pending,
                    category: 'Utilities',
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => BillDetailsScreen(
                          bill: bill,
                        ),
                      ),
                    );
                  },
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

