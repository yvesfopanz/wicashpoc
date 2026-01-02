import 'package:flutter/material.dart';
import 'package:wi_cash/core/constants/constants.dart';
import 'package:wi_cash/core/mixins/src/app_context.dart';

class PImageWidget extends StatelessWidget {
  final double height;
  final double width;
  final bool? isBorder;

  const PImageWidget({super.key, this.height = 34, this.width = 34, this.isBorder = true});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: isBorder == true ? Border.all(color: AppColors.white) : null,
        image: DecorationImage(image: AssetImage(AppImages.person), fit: BoxFit.cover),
      ),
    );
  }
}

class StackedAvatars extends StatelessWidget with AppContextMixin {
  final int avatarCount;
  final int overflowCount;

  const StackedAvatars({super.key, required this.avatarCount, required this.overflowCount});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: c.sizes.height(context) * 0.12,
      child: Stack(
        children: [
          if (avatarCount >= 1) PImageWidget(),
          if (avatarCount >= 2) Positioned(left: 18, child: PImageWidget()),
          if (avatarCount >= 3) Positioned(left: 36, child: PImageWidget()),
          if (avatarCount >= 4) Positioned(left: 54, child: PImageWidget()),
          if (overflowCount > 0)
            Positioned(
              left: 72,
              child: Container(
                height: 35,
                width: 35,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.pinkLight,
                  border: Border.all(color: AppColors.white),
                ),
                child: Center(
                  child: Text(
                    '+$overflowCount',
                    style: mediumStyle.copyWith(
                      color: AppColors.primary,
                      fontSize: c.sizes.fontSize10,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
