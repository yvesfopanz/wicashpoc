import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wi_cash/core/constants/constants.dart';
import 'package:wi_cash/core/mixins/src/app_context.dart';

class PaySelectTypeData extends StatelessWidget with AppContextMixin {
  final String iconUrl;
  final String title;
  final String subtitle;

  const PaySelectTypeData({super.key, required this.iconUrl, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          height: 48,
          width: 48,
          decoration: BoxDecoration(color: AppColors.lightSilver, borderRadius: BorderRadius.circular(c.sizes.radius14)),
          child: Center(
            child: SvgPicture.asset(iconUrl, colorFilter: ColorFilter.mode(AppColors.subtitle, BlendMode.srcIn)),
          ),
        ),
        SizedBox(width: c.sizes.spacing12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: semiBoldStyle.copyWith(color: AppColors.black, fontSize: c.sizes.fontSize14),
            ),
            SizedBox(height: c.sizes.spacing6),
            Text(
              subtitle,
              style: mediumStyle.copyWith(color: AppColors.subtitle, fontSize: c.sizes.fontSize10),
            ),
          ],
        ),
      ],
    );
  }
}
