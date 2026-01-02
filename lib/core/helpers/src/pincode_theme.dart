import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:wi_cash/core/constants/app_colors.dart';
import 'package:wi_cash/core/constants/app_text_styles.dart';

final defaultPinTheme = PinTheme(
  width: 56,
  height: 56,
  textStyle: regularStyle.copyWith(color: AppColors.black, fontSize: 14),
  decoration: BoxDecoration(
    shape: BoxShape.circle,
    color: AppColors.white,
    border: Border.all(color: AppColors.lavenderBlue),
  ),
);
