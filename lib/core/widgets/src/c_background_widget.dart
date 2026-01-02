import 'package:flutter/material.dart';
import 'package:wi_cash/core/constants/constants.dart';
import 'package:wi_cash/core/mixins/src/app_context.dart';

class CBackgroundWidget extends StatelessWidget with AppContextMixin {
  final Widget child;

  const CBackgroundWidget({super.key, required this.child});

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
                SizedBox(height: c.sizes.height(context) * 0.07),
                Expanded(child: child),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
