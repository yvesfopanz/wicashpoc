import 'package:flutter/material.dart';
import 'package:wi_cash/core/constants/constants.dart';
import 'package:wi_cash/core/mixins/src/app_context.dart';

class CFieldTitleText extends StatelessWidget with AppContextMixin {
  final String title;

  const CFieldTitleText({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: regularStyle.copyWith(color: AppColors.black, fontSize: c.sizes.fontSize14),
    );
  }
}
