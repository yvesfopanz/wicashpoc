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
  bool _isLoading = true;
  List<TransactionActivityItem> _allTransactions = [];
  bool _hasFetched = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkAndFetch();
    });
  }

  void _checkAndFetch() {
    if (_hasFetched) return;

    final cardState = ref.read(cardRequestServiceProvider);
    final physicalCardsState = ref.read(physicalCardsProvider);

    if (cardState.hasValue || physicalCardsState.hasValue) {
      _fetchAllTransactions();
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(cardRequestServiceProvider, (previous, next) {
      if (next.value?.registrationAccountId != null && !_hasFetched) {
        _fetchAllTransactions();
      }
    });

    ref.listen(physicalCardsProvider, (previous, next) {
      if (next.hasValue && !_hasFetched) {
        _fetchAllTransactions();
      }
    });

    if (_isLoading) {
      return const SizedBox(height: 100, child: Center(child: CircularProgressIndicator()));
    }

    if (_allTransactions.isEmpty) {
      return const SizedBox(height: 100, child: Center(child: Text('No Transactions Found')));
    }

    return ListView.separated(
      itemCount: _allTransactions.length,
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      separatorBuilder: (context, index) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final item = _allTransactions[index];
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

  Future<void> _fetchAllTransactions() async {
    if (!mounted) return;
    setState(() {
      _isLoading = true;
      _hasFetched = true;
    });

    final List<int> accountIdsToFetch = [];

    final virtualCard = ref.read(cardRequestServiceProvider).value;
    if (virtualCard?.registrationAccountId != null) {
      accountIdsToFetch.add(virtualCard!.registrationAccountId!);
    }

    final physicalCards = ref.read(physicalCardsProvider).value ?? [];
    for (var card in physicalCards) {
      if (card.accountId.isNotEmpty) {
        final parsedId = int.tryParse(card.accountId);
        if (parsedId != null) {
          accountIdsToFetch.add(parsedId);
        }
      }
    }

    final now = DateTime.now();
    final thirtyDaysAgo = now.subtract(const Duration(days: 30));
    final DateFormat formatter = DateFormat('dd-MM-yyyy');
    final String startDate = formatter.format(thirtyDaysAgo);
    final String endDate = formatter.format(now);

    final transactionService = ref.read(transactionActivityServiceProvider.notifier);

    List<TransactionActivityItem> tempAllTransactions = [];

    final futures = accountIdsToFetch.map((accountId) {
      return transactionService.getTransactionHistory(
        accountId: accountId,
        startDate: startDate,
        endDate: endDate,
      );
    }).toList();

    final results = await Future.wait(futures);

    for (var response in results) {
      if (response != null && response.transactionActivities != null) {
        tempAllTransactions.addAll(response.transactionActivities!);
      }
    }

    tempAllTransactions.sort((a, b) {
      try {
        DateTime parseDateTime(String? dateStr, String? timeStr) {
          if (dateStr == null) return DateTime(1970);
          final parts = dateStr.split('-');
          if (parts.length != 3) return DateTime(1970);

          final day = int.parse(parts[0]);
          final month = int.parse(parts[1]);
          final year = int.parse(parts[2]);

          final timeParts = (timeStr ?? "00:00:00").split(':');
          final hour = timeParts.isNotEmpty ? int.parse(timeParts[0]) : 0;
          final minute = timeParts.length > 1 ? int.parse(timeParts[1]) : 0;
          final second = timeParts.length > 2 ? int.parse(timeParts[2]) : 0;

          return DateTime(year, month, day, hour, minute, second);
        }

        final dateA = parseDateTime(a.transactionDate, a.transactionTime);
        final dateB = parseDateTime(b.transactionDate, b.transactionTime);

        return dateB.compareTo(dateA);
      } catch (e) {
        return 0;
      }
    });

    if (mounted) {
      setState(() {
        _allTransactions = tempAllTransactions;
        _isLoading = false;
      });
    }
  }
}
