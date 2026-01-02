import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/transactions/transactions.dart';

class CardsWidget extends StatelessWidget with AppContextMixin {
  final List<CardsModel> cards;
  final Function(int index) onCardTap;

  const CardsWidget({
    super.key,
    required this.cards,
    required this.onCardTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: c.paddings.left16,
          child: Text(
            AppStrings.cards,
            style: semiBoldStyle.copyWith(color: AppColors.darkSlateGray, fontSize: c.sizes.fontSize16),
          ),
        ),
        SizedBox(height: c.sizes.spacing10),

        /// Horizontal List
        SizedBox(
          height: c.sizes.height(context) * 0.18,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: c.paddings.horizontal16,
            itemCount: cards.length,
            separatorBuilder: (context, index) => SizedBox(width: 10),
            itemBuilder: (context, index) {
              final item = cards[index];
              final bool isPhysical = item.cardType == 'Physical';

              return GestureDetector(
                onTap: () => onCardTap(index),
                child: Container(
                  width: 140,
                  padding: c.paddings.all14,
                  decoration: BoxDecoration(
                    color: item.cardType == CardType.gold
                        ? null
                        : item.cardType == CardType.platinum
                        ? Color(0xFF363C42)
                        : AppColors.black,
                    gradient: isPhysical || item.cardType == CardType.gold
                        ? RadialGradient(
                            focalRadius: 2,
                            radius: 0.4,
                            colors: [
                              Color(0xffFFE000).withValues(alpha: 0.99),
                              Color(0xffEFB000),
                            ],
                          )
                        : null,
                    borderRadius: BorderRadius.circular(c.sizes.radius20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Logo
                      SvgPicture.asset(
                        AppIcons.master,
                        height: 24,
                        width: 24,
                      ),

                      Expanded(child: SizedBox()),

                      // Card Type Label
                      Text(
                        item.cardType,
                        style: mediumStyle.copyWith(color: AppColors.white, fontSize: c.sizes.fontSize12),
                      ),
                      SizedBox(height: c.sizes.spacing6),

                      // Amount
                      Text(
                        '\$${item.amount}',
                        style: boldStyle.copyWith(color: AppColors.white, fontSize: c.sizes.fontSize15),
                      ),

                      Expanded(child: SizedBox()),

                      // Card Number (Bottom)
                      Align(
                        alignment: Alignment.bottomLeft,
                        child: Text(
                          item.cardNumber,
                          style: mediumStyle.copyWith(color: AppColors.white, fontSize: c.sizes.fontSize10),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
