import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:wi_cash/core/constants/constants.dart';
import 'package:wi_cash/core/mixins/src/app_context.dart';

class CButton extends StatelessWidget with AppContextMixin {
  final bool isActive;
  final String btnText;
  final VoidCallback? onTap;
  final double height;
  final double? width;
  final Color? btnColor;
  final Color? btnTextColor;
  final bool isLoading;

  const CButton({
    super.key,
    required this.isActive,
    required this.btnText,
    this.onTap,
    this.height = 52,
    this.width,
    this.btnColor = AppColors.primary,
    this.btnTextColor = AppColors.white,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: isActive ? onTap : null,
      style: ElevatedButton.styleFrom(
        fixedSize: Size(width ?? c.sizes.width(context), height),
        backgroundColor: btnColor,
        disabledBackgroundColor: AppColors.lightLavender,
        elevation: 0,
      ),
      child: isLoading
          ? loadingIndicator()
          : Text(
              btnText,
              style: semiBoldStyle.copyWith(
                color: isActive ? btnTextColor : AppColors.subtitle,
                fontSize: c.sizes.fontSize16,
              ),
            ),
    );
  }

  Widget loadingIndicator() {
    if (Platform.isIOS) {
      return CupertinoActivityIndicator(
        color: AppColors.primary,
      );
    }
    return CircularProgressIndicator(
      color: AppColors.primary,
    );
  }
}
