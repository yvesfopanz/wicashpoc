import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/auth/auth.dart';

class PhoneNumberPage extends StatefulWidget {
  const PhoneNumberPage({super.key});

  @override
  State<PhoneNumberPage> createState() => _PhoneNumberPageState();
}

class _PhoneNumberPageState extends State<PhoneNumberPage> with AppContextMixin {
  late TextEditingController phoneSignupController;

  @override
  void initState() {
    phoneSignupController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    phoneSignupController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (_, ref, _) {
        final authNotifier = ref.read(authProvider.notifier);
        final auth = ref.watch(authProvider);

        return CAuthBaseView(
          title: AppStrings.phoneNumber,
          subtitle: AppStrings.letsGetStartedEnterPhone,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PhoneNumberFieldWidget(
                onCountryCodeTap: () {},
                selectedCountryCode: 33,
                controller: phoneSignupController,
                onChanged: (value) => authNotifier.validatePhoneNumber(value),
              ),

              ///
              SizedBox(height: c.sizes.height(context) * 0.02),
              CButton(
                isActive: auth.isPhoneValid,
                btnText: AppStrings.sendOTPCode,
                onTap: () {
                  NavigationHelper.push(VerifyOtpPage());
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
