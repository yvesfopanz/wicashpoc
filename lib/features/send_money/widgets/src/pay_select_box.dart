import 'package:flutter/material.dart';
import 'package:wi_cash/core/constants/constants.dart';
import 'package:wi_cash/core/mixins/src/app_context.dart';

class PaySelectBox extends StatelessWidget with AppContextMixin {
  final Widget child;
  final EdgeInsetsGeometry? padding;

  const PaySelectBox({super.key, required this.child, this.padding});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: c.sizes.width(context),
      padding: padding ?? c.paddings.all12,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(c.sizes.radius20),
        border: Border.all(color: AppColors.lavenderBlue),
      ),
      child: child,
    );
  }
}
