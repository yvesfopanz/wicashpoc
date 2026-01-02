import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/card_management/card_management.dart';
import 'package:wi_cash/features/transactions/transactions.dart';

class TransactionsPlaceholder extends ConsumerStatefulWidget {
  const TransactionsPlaceholder({super.key});

  @override
  ConsumerState<TransactionsPlaceholder> createState() => _TransactionsPlaceholderState();
}

class _TransactionsPlaceholderState extends ConsumerState<TransactionsPlaceholder> {
  bool _hasFetched = false;

  @override
  Widget build(BuildContext context) {
    // Get the Account ID from the Card Service
    final cardState = ref.watch(cardRequestServiceProvider);
    final transactionsActivityAsync = ref.watch(transactionActivityServiceProvider);

    //  Trigger Data Fetch
    ref.listen(cardRequestServiceProvider, (previous, next) {
      if (next.value?.registrationAccountId != null && !_hasFetched) {
        _fetchTransactions(next.value!.registrationAccountId!);
      }
    });

    // Also check immediately in case card data is already loaded
    if (cardState.value?.registrationAccountId != null && !_hasFetched && transactionsActivityAsync.value == null) {
      Future.microtask(() => _fetchTransactions(cardState.value!.registrationAccountId!));
    }

    return transactionsActivityAsync.when(
      data: (data) {
        if (data == null || data.transactionActivities == null || data.transactionActivities!.isEmpty) {
          return const SizedBox(height: 100, child: Center(child: Text('No Transactions Found')));
        }

        return ListView.separated(
          itemCount: data.transactionActivities!.length,
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          physics: const NeverScrollableScrollPhysics(),
          separatorBuilder: (context, index) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            final item = data.transactionActivities![index];

            final isCredit = (item.totalAmount ?? 0) > 0;

            return TransactionDataCard(
              onTap: () {
                NavigationHelper.push(TransactionDetailsScreen(transactionId: item.transactionId!));
              },
              title: item.transactionDesc ?? 'Unknown Transaction',
              date: item.transactionDate ?? '',
              time: item.transactionTime ?? '',
              amount: item.totalAmount ?? 0.0,
              isTransfer: isCredit,
            );
          },
        );
      },
      error: (e, stack) => Center(child: Text('Error loading history: $e')),
      loading: () => const Center(child: CircularProgressIndicator()),
    );
  }

  void _fetchTransactions(int accountId) {
    setState(() {
      _hasFetched = true;
    });

    final now = DateTime.now();
    final thirtyDaysAgo = now.subtract(const Duration(days: 30));

    // Format: DD-MM-YYYY
    final DateFormat formatter = DateFormat('dd-MM-yyyy');
    final String startDate = formatter.format(thirtyDaysAgo);
    final String endDate = formatter.format(now);

    ref
        .read(transactionActivityServiceProvider.notifier)
        .getTransactionHistory(
          accountId: accountId,
          startDate: startDate,
          endDate: endDate,
        );
  }
}
