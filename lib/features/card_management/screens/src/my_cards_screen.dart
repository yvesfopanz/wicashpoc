import 'package:flutter/material.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/card_management/card_management.dart';

class MyCardsScreen extends StatelessWidget with AppContextMixin {
  const MyCardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CBackgroundWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CAppbarBackBtn(title: 'My Cards'),
          SizedBox(height: c.sizes.height(context) * 0.03),

          Expanded(
            child: CMainContainer(
              padding: EdgeInsets.zero,
              child: SingleChildScrollView(
                padding: c.paddings.h16V10,
                child: Column(
                  spacing: 20,
                  children: [
                    FrontSideContent(),
                    // CardBackSide(
                    //   cardBack: CardBack(
                    //     cardHolderName: 'Sabir Khan',
                    //     cvv: 874,
                    //   ),
                    // ),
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
