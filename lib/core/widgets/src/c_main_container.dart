import 'package:flutter/material.dart';
import 'package:wi_cash/core/constants/constants.dart';
import 'package:wi_cash/core/mixins/src/app_context.dart';

class CMainContainer extends StatelessWidget with AppContextMixin {
  final EdgeInsetsGeometry? padding;
  final Widget child;

  const CMainContainer({super.key, required this.child, this.padding});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: c.sizes.height(context),
      width: c.sizes.width(context),
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(c.sizes.radius24)),
      ),
      child: child,
    );
  }
}
