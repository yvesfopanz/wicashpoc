import 'package:flutter/material.dart';
import 'package:wi_cash/core/core.dart';

class CardFrontSide extends StatelessWidget with AppContextMixin {
  const CardFrontSide({
    super.key,
    required this.cardFront,
  });

  final CardFront cardFront;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          constraints: BoxConstraints(
            minHeight: 210,
          ),
          decoration: BoxDecoration(
            color: AppColors.blackOne,
            borderRadius: BorderRadius.circular(c.sizes.radius20),
            image: DecorationImage(
              image: AssetImage('assets/images/dots.png'),
              fit: BoxFit.fill,
            ),
          ),
          padding: c.paddings.all18,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 16,
            children: [
              Row(
                children: [
                  Expanded(
                    child: RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'Wi',
                            style: mediumStyle.copyWith(
                              color: AppColors.white,
                              fontSize: c.sizes.fontSize16,
                            ),
                          ),
                          TextSpan(
                            text: 'Cash',
                            style: boldStyle.copyWith(
                              color: AppColors.white,
                              fontSize: c.sizes.fontSize16,
                            ),
                          ),
                          WidgetSpan(
                            child: Container(
                              height: 16,
                              width: 2,
                              margin: c.paddings.horizontal8,
                              color: AppColors.white.withValues(alpha: 0.4),
                            ),
                          ),
                          TextSpan(
                            text: cardFront.bankName,
                            style: mediumStyle.copyWith(
                              color: AppColors.white,
                              fontSize: c.sizes.fontSize16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  AppAssets.wifiSvg,
                ],
              ),
              Row(
                spacing: 16,
                children: [
                  SizedBox(
                    height: 38,
                    width: 52,
                    child: AppAssets.chipPng,
                  ),
                  Text(
                    cardFront.cardNumber,
                    style: mediumStyle.copyWith(
                      color: AppColors.white,
                      fontSize: c.sizes.fontSize18,
                    ),
                  ),
                ],
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'CARD HOLDER',
                          style: mediumStyle.copyWith(
                            color: AppColors.white,
                            fontSize: c.sizes.fontSize10,
                          ),
                        ),
                        Text(
                          cardFront.cardHolderName,
                          style: mediumStyle.copyWith(
                            color: AppColors.white,
                            fontSize: c.sizes.fontSize14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 50),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'EXPIRY',
                        style: mediumStyle.copyWith(
                          color: AppColors.white,
                          fontSize: c.sizes.fontSize10,
                        ),
                      ),
                      Text(
                        cardFront.expiryDate,
                        style: mediumStyle.copyWith(
                          color: AppColors.white,
                          fontSize: c.sizes.fontSize14,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Row(
                spacing: 20,
                children: [
                  Expanded(
                    child: Wrap(
                      spacing: 5,
                      runSpacing: 5,
                      children: List.generate(cardFront.cardTypes.length, (index) {
                        final text = cardFront.cardTypes[index];
                        return Container(
                          constraints: BoxConstraints(minHeight: 30),
                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            color: AppColors.almostWhite.withValues(alpha: 0.2),
                            border: Border.all(
                              color: AppColors.white,
                            ),
                          ),
                          child: Text(
                            text,
                            style: mediumStyle.copyWith(
                              color: AppColors.white,
                              fontSize: c.sizes.fontSize12,
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                  Text(
                    'CVV • ${cardFront.cvv}',
                    style: mediumStyle.copyWith(
                      color: AppColors.white,
                      fontSize: c.sizes.fontSize14,
                    ),
                  ),

                  AppAssets.masterSvg,
                ],
              ),
            ],
          ),
        ),
        // SizedBox(height: 26),
        // Text(
        //   'Card Front',
        //   style: mediumStyle.copyWith(
        //     color: AppColors.subtitle,
        //     fontSize: c.sizes.fontSize14,
        //   ),
        // ),
      ],
    );
  }
}

class CardFront {
  final String bankName;
  final String cardNumber;
  final String cardHolderName;
  final String expiryDate;
  final String cvv;
  final List<String> cardTypes;

  CardFront({
    required this.bankName,
    required this.cardNumber,
    required this.cardHolderName,
    required this.expiryDate,
    required this.cvv,
    required this.cardTypes,
  });
}
