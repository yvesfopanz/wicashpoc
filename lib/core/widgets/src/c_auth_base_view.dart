import 'package:flutter/material.dart';
import 'package:wi_cash/core/core.dart';

class CAuthBaseView extends StatelessWidget with AppContextMixin {
  final VoidCallback? onBackTap;
  final VoidCallback? onFaceTap;
  final String title;
  final String subtitle;
  final Widget child;
  final bool isFace;
  final bool isContentPadding;

  const CAuthBaseView({
    super.key,
    this.onBackTap,
    this.onFaceTap,
    required this.title,
    required this.subtitle,
    required this.child,
    this.isFace = false,
    this.isContentPadding = true,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SizedBox(
        height: c.sizes.height(context),
        width: c.sizes.width(context),
        child: Stack(
          children: [
            Positioned(top: 0, right: 0, child: AppAssets.authSignSvg),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// title and subtitle
                SizedBox(height: c.sizes.height(context) * 0.07),
                Padding(
                  padding: c.paddings.horizontal16,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(onTap: onBackTap, child: AppAssets.backSvg),
                          if (isFace) GestureDetector(onTap: onFaceTap, child: AppAssets.face1Svg),
                        ],
                      ),
                      SizedBox(height: c.sizes.height(context) * 0.03),
                      Text(
                        title,
                        style: boldStyle.copyWith(fontSize: c.sizes.fontSize34, color: AppColors.white),
                      ),
                      SizedBox(height: c.sizes.height(context) * 0.01),
                      Text(
                        subtitle,
                        style: regularStyle.copyWith(color: AppColors.white, fontSize: c.sizes.fontSize14),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: c.sizes.height(context) * 0.03),

                ///
                Expanded(
                  child: CMainContainer(padding: isContentPadding ? c.paddings.h16V20 : EdgeInsets.zero, child: child),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
