import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:wi_cash/core/constants/constants.dart';
import 'package:wi_cash/core/helpers/src/pincode_theme.dart';

class PinFieldWidget extends StatelessWidget {
  final void Function(String)? onChanged;

  const PinFieldWidget({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Pinput(
      defaultPinTheme: defaultPinTheme,
      focusedPinTheme: defaultPinTheme.copyBorderWith(border: Border.all(color: AppColors.primary)),
      submittedPinTheme: defaultPinTheme.copyBorderWith(border: Border.all(color: AppColors.primary)),
      onChanged: onChanged,
      validator: (s) {
        return null;
      },
      length: 5,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      onCompleted: (pin) => debugPrint(pin),
    );
  }
}
