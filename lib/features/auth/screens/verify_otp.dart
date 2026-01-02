import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/auth/auth.dart';

class VerifyOtpPage extends StatefulWidget {
  const VerifyOtpPage({super.key});

  @override
  State<VerifyOtpPage> createState() => _VerifyOtpPageState();
}

class _VerifyOtpPageState extends State<VerifyOtpPage> with AppContextMixin {
  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (_, ref, _) {
        final authNotifier = ref.read(authProvider.notifier);
        final auth = ref.watch(authProvider);
        return CAuthBaseView(
          title: AppStrings.verifyOTPCode,
          subtitle: AppStrings.enterVerificationCodeWeSentYou,
          onBackTap: () {
            NavigationHelper.pop();
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PinFieldWidget(onChanged: (value) => authNotifier.verifyOTP(value)),

              ///
              SizedBox(height: c.sizes.height(context) * 0.02),
              CButton(
                isActive: auth.isOTPVerified,
                btnText: AppStrings.verify,
                onTap: () {
                  NavigationHelper.push(AddPinCodePage());
                },
              ),

              ///
              SizedBox(height: c.sizes.height(context) * 0.015),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    AppStrings.didNotGetCode,
                    style: regularStyle.copyWith(color: AppColors.subtitle, fontSize: c.sizes.fontSize14),
                  ),
                  Padding(
                    padding: c.paddings.horizontal8,
                    child: Text(
                      AppStrings.sendAgain,
                      style: mediumStyle.copyWith(color: AppColors.primary, fontSize: c.sizes.fontSize14),
                    ),
                  ),
                ],
              ),

              ///
              SizedBox(height: c.sizes.height(context) * 0.01),
              Center(
                child: Material(
                  color: AppColors.transparent,
                  child: InkWell(
                    onTap: () {},
                    child: Padding(
                      padding: c.paddings.all4,
                      child: Text(
                        AppStrings.changeNumber,
                        style: mediumStyle.copyWith(color: AppColors.primary, fontSize: c.sizes.fontSize14),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
