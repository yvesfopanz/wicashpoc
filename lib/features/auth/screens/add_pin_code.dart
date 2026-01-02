import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/auth/auth.dart';

class AddPinCodePage extends StatelessWidget with AppContextMixin {
  const AddPinCodePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (_, ref, _) {
        final authNotifier = ref.read(authProvider.notifier);
        final auth = ref.watch(authProvider);
        return CAuthBaseView(
          title: AppStrings.addPinCode,
          subtitle: AppStrings.enter5DigitsCode,
          onBackTap: () {
            NavigationHelper.pop();
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PinFieldWidget(onChanged: (value) => authNotifier.verifyAddPin(value)),

              ///
              SizedBox(height: c.sizes.height(context) * 0.02),
              CButton(
                isActive: auth.isAddPinCode,
                btnText: AppStrings.addPin,
                onTap: () {
                  NavigationHelper.push(ConfirmPinCodePage());
                },
              ),

              ///
              SizedBox(height: c.sizes.height(context) * 0.015),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '+33 0677889799?',
                    style: regularStyle.copyWith(
                      color: AppColors.subtitle,
                      fontSize: c.sizes.fontSize14,
                    ),
                  ),
                  Padding(
                    padding: c.paddings.horizontal8,
                    child: Text(
                      AppStrings.changeNumber,
                      style: mediumStyle.copyWith(
                        color: AppColors.primary,
                        fontSize: c.sizes.fontSize14,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
