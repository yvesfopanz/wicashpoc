import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/auth/auth.dart';
import 'package:wi_cash/features/get_started/get_started.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> with AppContextMixin {
  late final TextEditingController phoneLoginController;

  @override
  void initState() {
    phoneLoginController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    phoneLoginController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (_, ref, _) {
        final authNotifier = ref.read(authProvider.notifier);
        final auth = ref.watch(authProvider);
        return CAuthBaseView(
          title: AppStrings.loginToWiCash,
          subtitle: AppStrings.enterYourPhoneNumberAndPin,
          isFace: true,
          onFaceTap: () {
            showCupertinoDialog(context: context, barrierDismissible: true, builder: (context) => AllowFaceDialog());
          },
          onBackTap: () {
            NavigationHelper.pop();
          },
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PhoneNumberFieldWidget(
                  onCountryCodeTap: () {},
                  selectedCountryCode: 33,
                  controller: phoneLoginController,
                  onChanged: (value) => authNotifier.validateLoginPhoneNumber(value),
                ),
                SizedBox(height: c.sizes.height(context) * 0.012),
                PinFieldWidget(onChanged: (value) => authNotifier.verifyLoginPin(value)),

                ///
                SizedBox(height: c.sizes.height(context) * 0.02),
                CButton(
                  isActive: auth.isLoginPhoneValid && auth.isLoginPin,
                  btnText: AppStrings.login,
                  onTap: () {
                    NavigationHelper.push(IdSelectionPage());
                  },
                ),

                ///
                SizedBox(height: c.sizes.height(context) * 0.016),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      AppStrings.dontHaveAnAccount,
                      style: regularStyle.copyWith(color: AppColors.subtitle, fontSize: c.sizes.fontSize14),
                    ),
                    Padding(
                      padding: c.paddings.horizontal8,
                      child: Text(
                        AppStrings.signUp,
                        style: mediumStyle.copyWith(color: AppColors.primary, fontSize: c.sizes.fontSize14),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: c.sizes.height(context) * 0.016),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      AppStrings.forgotMyPin,
                      style: regularStyle.copyWith(color: AppColors.subtitle, fontSize: c.sizes.fontSize14),
                    ),
                    Padding(
                      padding: c.paddings.horizontal8,
                      child: Text(
                        AppStrings.reset,
                        style: mediumStyle.copyWith(color: AppColors.primary, fontSize: c.sizes.fontSize14),
                      ),
                    ),
                  ],
                ),

                ///
                SizedBox(height: c.sizes.height(context) * 0.1),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 10,
                  children: [AppAssets.face2Svg, AppAssets.fingerSvg],
                ),
                SizedBox(height: c.sizes.height(context) * 0.05),
                Row(
                  spacing: 10,
                  children: [
                    Expanded(child: Divider(thickness: 1.0, height: 1.0, color: AppColors.lightLavender)),
                    Text(
                      AppStrings.or,
                      style: mediumStyle.copyWith(color: AppColors.silverBlue, fontSize: c.sizes.fontSize12),
                    ),
                    Expanded(child: Divider(thickness: 1.0, height: 1.0, color: AppColors.lightLavender)),
                  ],
                ),

                ///
                SizedBox(height: c.sizes.height(context) * 0.02),
                CButton(isActive: false, btnText: AppStrings.loginAsMerchant, onTap: () {}),
              ],
            ),
          ),
        );
      },
    );
  }
}
