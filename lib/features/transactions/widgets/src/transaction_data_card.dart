import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wi_cash/core/core.dart';

class TransactionDataCard extends StatelessWidget with AppContextMixin {
  const TransactionDataCard({
    super.key,
    this.onTap,
    required this.title,
    required this.date,
    required this.time,
    required this.amount,
    required this.isTransfer,
  });

  final VoidCallback? onTap;
  final String title;
  final String date;
  final String time;
  final double amount;
  final bool isTransfer;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: c.paddings.horizontal16,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: c.sizes.width(context),
          padding: c.paddings.all8,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(c.sizes.radius20),
            boxShadow: [
              BoxShadow(
                color: AppColors.black.withAlpha(20),
                blurRadius: 40,
                offset: const Offset(0, 20),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                height: 56,
                width: 56,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(c.sizes.radius14),
                  color: AppColors.primary,
                ),
                child: Center(
                  child: SvgPicture.asset(
                    AppIcons.cart,
                    fit: BoxFit.scaleDown,
                    height: 24,
                    colorFilter: ColorFilter.mode(AppColors.white, BlendMode.srcIn),
                  ),
                ),
              ),
              SizedBox(width: c.sizes.spacing12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      style: semiBoldStyle.copyWith(
                        color: AppColors.black,
                        fontSize: c.sizes.fontSize14,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(height: c.sizes.spacing6),
                    Text(
                      date,
                      style: mediumStyle.copyWith(
                        color: AppColors.subtitle,
                        fontSize: c.sizes.fontSize10,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isTransfer ? "+${amount.toString()}" : amount.toString(),
                    style: semiBoldStyle.copyWith(
                      color: isTransfer ? AppColors.parrot : AppColors.darkRed,
                      fontSize: c.sizes.fontSize14,
                    ),
                  ),
                  SizedBox(height: c.sizes.spacing6),
                  Text(
                    isTransfer ? 'payment' : 'transfer',
                    style: mediumStyle.copyWith(
                      color: AppColors.subtitle,
                      fontSize: c.sizes.fontSize10,
                    ),
                  ),
                ],
              ),
              SizedBox(width: c.sizes.spacing6),
            ],
          ),
        ),
      ),
    );
  }
}
