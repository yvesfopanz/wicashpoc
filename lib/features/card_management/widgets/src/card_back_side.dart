import 'package:flutter/material.dart';
import 'package:wi_cash/core/core.dart';

class CardBackSide extends StatelessWidget with AppContextMixin {
  const CardBackSide({
    super.key,
    required this.cardBack,
  });

  final CardBack cardBack;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          constraints: BoxConstraints(
            minHeight: 210,
          ),
          decoration: BoxDecoration(
            color: Color(0xff192335),
            borderRadius: BorderRadius.circular(c.sizes.radius20),
          ),
          padding: c.paddings.vertical24,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 19,
            children: [
              Container(
                height: 52,
                width: c.sizes.width(context),
                color: Color(0xff0F172A),
              ),

              Container(
                constraints: BoxConstraints(
                  minHeight: 42,
                ),
                padding: c.paddings.horizontal16,
                child: Row(
                  spacing: 6,
                  children: [
                    Expanded(
                      child: Container(
                        height: 42,
                        width: c.sizes.width(context),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(c.sizes.radius6),
                        ),
                        child: Center(
                          child: Text(
                            cardBack.cardHolderName,
                            style: mediumStyle.copyWith(
                              color: Color(0xff0F172A),
                              fontSize: c.sizes.fontSize14,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Container(
                      height: 42,
                      width: 100,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(c.sizes.radius6),
                      ),
                      child: Center(
                        child: Text(
                          'CVV • ${cardBack.cvv}',
                          style: mediumStyle.copyWith(
                            color: Color(0xff0F172A),
                            fontSize: c.sizes.fontSize14,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: c.paddings.horizontal24,
                child: Text(
                  cardBack.description ??
                      'This card is property of WiCash Financial Services. '
                          'Use of this card is subject to the cardholder '
                          'agreement. If found, please',
                  style: mediumStyle.copyWith(
                    color: AppColors.subtitle,
                    fontSize: c.sizes.fontSize10,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 26),
        Text(
          'Back Front',
          style: mediumStyle.copyWith(
            color: AppColors.subtitle,
            fontSize: c.sizes.fontSize14,
          ),
        ),
      ],
    );
  }
}

class CardBack {
  final String cardHolderName;
  final int cvv;
  final String? description;

  CardBack({
    required this.cardHolderName,
    required this.cvv,
    this.description,
  });
}
