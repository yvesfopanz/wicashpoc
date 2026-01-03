import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/card_management/providers/src/selected_card.dart'; // Import provider
import 'package:wi_cash/features/transactions/transactions.dart';

class CardSpecificTransactions extends ConsumerStatefulWidget {
  const CardSpecificTransactions({super.key});

  @override
  ConsumerState<CardSpecificTransactions> createState() => _CardSpecificTransactionsState();
}

class _CardSpecificTransactionsState extends ConsumerState<CardSpecificTransactions> {
  bool _isLoading = false;
  List<TransactionActivityItem> _transactions = [];
  int? _currentAccountId;

  @override
  Widget build(BuildContext context) {
    // Watch selected card ID from the generated provider
    final selectedAccountId = ref.watch(selectedCardProvider);

    // Fetch data when ID changes
    ref.listen(selectedCardProvider, (previous, next) {
      if (next != null && next != _currentAccountId) {
        _fetchTransactions(next);
      }
    });

    // Initial Fetch Check
    if (selectedAccountId != null && _currentAccountId == null) {
      Future.microtask(() => _fetchTransactions(selectedAccountId));
    }

    if (_isLoading) {
      return const Padding(
        padding: EdgeInsets.all(20.0),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (_transactions.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(20),
        alignment: Alignment.center,
        child: Text(
          selectedAccountId == null ? "Select a card to view transactions" : "No transactions found for this card.",
          style: mediumStyle.copyWith(
            color: Colors.grey,
          ),
        ),
      );
    }

    return ListView.separated(
      itemCount: _transactions.length,
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      separatorBuilder: (context, index) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final item = _transactions[index];
        final isCredit = (item.totalAmount ?? 0) > 0;

        return TransactionDataCard(
          onTap: () {
            if (item.transactionId != null) {
              NavigationHelper.push(TransactionDetailsScreen(transactionId: item.transactionId!));
            }
          },
          title: item.transactionDesc ?? 'Unknown Transaction',
          date: item.transactionDate ?? '',
          time: item.transactionTime ?? '',
          amount: item.totalAmount ?? 0.0,
          isTransfer: isCredit,
        );
      },
    );
  }

  Future<void> _fetchTransactions(int accountId) async {
    if (!mounted) return;

    setState(() {
      _isLoading = true;
      _currentAccountId = accountId;
    });

    final now = DateTime.now();
    final thirtyDaysAgo = now.subtract(const Duration(days: 30));
    final DateFormat formatter = DateFormat('dd-MM-yyyy');
    final String startDate = formatter.format(thirtyDaysAgo);
    final String endDate = formatter.format(now);

    try {
      final response = await ref
          .read(transactionActivityServiceProvider.notifier)
          .getTransactionHistory(
            accountId: accountId,
            startDate: startDate,
            endDate: endDate,
          );

      if (mounted) {
        setState(() {
          _transactions = response?.transactionActivities ?? [];
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _transactions = [];
          _isLoading = false;
        });
      }
    }
  }
}
