import 'package:flutter/material.dart';
import 'package:wi_cash/core/constants/constants.dart';
import 'package:wi_cash/core/mixins/src/app_context.dart';

class ProfileBtn extends StatelessWidget with AppContextMixin {
  final VoidCallback onTap;
  final Widget icon;
  final String text;
  final bool? isArrowNext;

  const ProfileBtn({super.key, required this.onTap, required this.icon, required this.text, this.isArrowNext = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: c.paddings.bottom10,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: c.sizes.height(context) * 0.075,
          width: c.sizes.width(context),
          padding: c.paddings.horizontal12,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(c.sizes.radius20),
            border: Border.all(color: AppColors.lavenderBlue),
          ),
          child: Row(
            children: [
              Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.primary.withAlpha(25)),
                child: Center(child: icon),
              ),
              SizedBox(width: c.sizes.spacing8),
              Expanded(
                child: Text(
                  text,
                  style: semiBoldStyle.copyWith(color: AppColors.primary, fontSize: c.sizes.fontSize14),
                ),
              ),
              isArrowNext == true ? AppAssets.arrowNextSvg : AppAssets.editSvg,
            ],
          ),
        ),
      ),
    );
  }
}
