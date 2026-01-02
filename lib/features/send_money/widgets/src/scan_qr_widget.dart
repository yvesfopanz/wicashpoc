import 'package:flutter/material.dart';
import 'package:wi_cash/core/constants/constants.dart';
import 'package:wi_cash/core/mixins/src/app_context.dart';

class ScanQrWidget extends StatelessWidget with AppContextMixin {
  const ScanQrWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: c.paddings.horizontal16,
      child: SizedBox(
        height: c.sizes.height(context) * 0.12,
        width: c.sizes.width(context),
        child: Stack(
          children: [
            Container(
              height: c.sizes.height(context) * 0.12,
              width: c.sizes.width(context),
              padding: c.paddings.h16V20,
              decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(c.sizes.radius24)),
            ),
            Positioned(
              right: -220,
              top: -100,
              child: Container(
                height: 300,
                width: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.darkPurple, width: 2.0),
                ),
              ),
            ),
            Positioned(
              right: -180,
              top: -130,
              child: Container(
                height: 300,
                width: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.darkPurple, width: 2.0),
                ),
              ),
            ),
            Padding(
              padding: c.paddings.horizontal16,
              child: Row(
                children: [
                  Container(
                    height: 54,
                    width: 54,
                    decoration: BoxDecoration(
                      color: AppColors.white.withAlpha(50),
                      borderRadius: BorderRadius.circular(c.sizes.radius16),
                    ),
                    child: Center(child: AppAssets.qrCodeSvg),
                  ),
                  SizedBox(width: c.sizes.spacing12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          AppStrings.scanQRCode,
                          style: semiBoldStyle.copyWith(color: AppColors.white, fontSize: c.sizes.fontSize20),
                        ),
                        SizedBox(height: c.sizes.spacing10),
                        Text(
                          AppStrings.quickSendWithQRScanner,
                          style: mediumStyle.copyWith(color: AppColors.white, fontSize: c.sizes.fontSize14),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
