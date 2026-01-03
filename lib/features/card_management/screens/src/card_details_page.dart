import 'package:flutter/material.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/card_management/card_management.dart';

class CardDetailsPage extends StatelessWidget with AppContextMixin {
  const CardDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CBackgroundWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Header Section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              BackButton(
                color: AppColors.white,
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
              Text(
                AppStrings.cards,
                style: boldStyle.copyWith(color: AppColors.white, fontSize: c.sizes.fontSize18),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: AddCardButton(),
              ),
            ],
          ),
          SizedBox(height: c.sizes.height(context) * 0.03),

          /// Main Body
          Expanded(
            child: CMainContainer(
              child: SingleChildScrollView(
                padding: c.paddings.vertical16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Card Visual
                    CardContent(),
                    SizedBox(height: c.sizes.height(context) * 0.03),
                    ActionButtonsContent(),

                    /// Card Transactions History
                    SizedBox(height: c.sizes.height(context) * 0.03),
                    const CardSpecificTransactions(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
