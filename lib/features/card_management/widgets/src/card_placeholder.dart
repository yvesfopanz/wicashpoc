import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/transactions/transactions.dart';

class CardPlaceholder extends StatelessWidget with AppContextMixin {
  const CardPlaceholder({
    super.key,
    required this.cardType,
    required this.cardAmount,
    required this.last4Digit,
    this.isBalanceLoading = false,
    this.statusLabel,
    this.isRedAlert = false,
    this.type,
  });

  final String cardType;
  final double cardAmount;
  final int last4Digit;
  final bool isBalanceLoading;
  final String? statusLabel;
  final bool isRedAlert;
  final CardType? type;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        /// Main Card Container
        Container(
          height: c.sizes.height(context) * 0.25,
          width: 350,
          padding: c.paddings.all20,
          decoration: BoxDecoration(
            color: type == CardType.gold
                ? null
                : type == CardType.platinum
                ? Color(0xFF363C42)
                : AppColors.black,
            gradient: type == CardType.gold
                ? RadialGradient(
                    focalRadius: 100,
                    radius: 0.8,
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
              Text(
                cardType,
                style: mediumStyle.copyWith(color: AppColors.white, fontSize: c.sizes.fontSize18),
              ),
              SizedBox(height: c.sizes.spacing10),
              if (isBalanceLoading)
                const SizedBox(
                  height: 40,
                  width: 40,
                  child: Center(
                    child: CircularProgressIndicator(
                      strokeWidth: 3,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  ),
                )
              else
                Text(
                  '\$$cardAmount',
                  style: semiBoldStyle.copyWith(color: AppColors.white, fontSize: c.sizes.fontSize40),
                ),
              const Expanded(child: SizedBox()),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '**** $last4Digit',
                    style: mediumStyle.copyWith(color: AppColors.white, fontSize: c.sizes.fontSize16),
                  ),
                  SvgPicture.asset(AppIcons.master, height: 20),
                ],
              ),
            ],
          ),
        ),

        /// Status Overlay Logic
        if (statusLabel != null)
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(c.sizes.radius20),
              ),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    border: Border.all(color: isRedAlert ? Colors.redAccent : Colors.amber, width: 2),
                    borderRadius: BorderRadius.circular(10),
                    color: (isRedAlert ? Colors.redAccent : Colors.amber).withValues(alpha: 0.2),
                  ),
                  child: Transform.rotate(
                    angle: -0.1,
                    child: Text(
                      statusLabel!,
                      style: boldStyle.copyWith(
                        color: isRedAlert ? Colors.redAccent : Colors.amber,
                        fontSize: 28,
                        letterSpacing: 2,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
