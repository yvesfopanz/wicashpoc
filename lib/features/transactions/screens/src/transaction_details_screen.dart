import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/card_management/card_management.dart';
import 'package:wi_cash/features/transactions/transactions.dart';

class TransactionDetailsScreen extends ConsumerStatefulWidget {
  const TransactionDetailsScreen({
    super.key,
    required this.transactionId,
  });

  final int transactionId;

  @override
  ConsumerState<TransactionDetailsScreen> createState() => _TransactionDetailsScreenState();
}

class _TransactionDetailsScreenState extends ConsumerState<TransactionDetailsScreen> with AppContextMixin {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      fetchTransactionDetails();
    });
  }

  Future<void> fetchTransactionDetails() async {
    final cardState = ref.read(cardRequestServiceProvider);

    if (cardState.value?.registrationAccountId != null) {
      ref
          .read(transactionDetailServiceProvider.notifier)
          .getTransactionDetail(
            accountId: cardState.value!.registrationAccountId!,
            transactionId: widget.transactionId.toString(),
          );
    } else {
      debugPrint("Error: Account ID not found.");
    }
  }

  @override
  Widget build(BuildContext context) {
    final detailAsync = ref.watch(transactionDetailServiceProvider);

    return CBackgroundWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CAppbarBackBtn(title: 'Transaction Details'),
          SizedBox(height: c.sizes.height(context) * 0.03),

          Expanded(
            child: CMainContainer(
              child: detailAsync.when(
                data: (data) {
                  if (data == null) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  return SingleChildScrollView(
                    padding: c.paddings.h16V20,
                    child: TransactionDetailContent(
                      transactionDesc: data.transDescription,
                      transactionDate: data.transDate,
                      transactionTime: data.transTime,
                      totalAmount: data.fees,
                      baseAmount: data.baseAmount,
                      runningBalance: data.runningBalance,
                      referenceInfo: data.referenceInfo.toString(),
                    ),
                  );
                },
                error: (error, stack) {
                  return Center(child: Text("Error: ${error.toString()}"));
                },
                loading: () {
                  return const SizedBox(
                    height: 200,
                    child: Center(
                      child: CircularProgressIndicator(
                        color: AppColors.black,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
