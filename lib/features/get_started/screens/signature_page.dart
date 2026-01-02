import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_signaturepad/signaturepad.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/main_menu/main_menu.dart';

class SignaturePage extends StatefulWidget {
  const SignaturePage({super.key});

  @override
  State<SignaturePage> createState() => _SignaturePageState();
}

class _SignaturePageState extends State<SignaturePage> with AppContextMixin {
  final GlobalKey<SfSignaturePadState> _signatureGlobalKey = GlobalKey();

  void _handleClearButtonPressed() {
    _signatureGlobalKey.currentState?.clear();
  }

  Future<void> _handleSubmit() async {
    NavigationHelper.push(const MainMenuPage());
  }

  @override
  Widget build(BuildContext context) {
    return CAuthBaseView(
      onBackTap: () {
        NavigationHelper.pop();
      },
      title: AppStrings.signature,
      subtitle: AppStrings.pleaseSignInTheAreaAndConfirmAccount,
      child: Column(
        children: [
          Expanded(
            child: Container(
              height: c.sizes.height(context),
              width: c.sizes.width(context),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.lavenderBlue),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: SfSignaturePad(
                  key: _signatureGlobalKey,
                  minimumStrokeWidth: 2,
                  maximumStrokeWidth: 3,
                  strokeColor: AppColors.primary,
                  backgroundColor: AppColors.white,
                ),
              ),
            ),
          ),
          SizedBox(height: c.sizes.height(context) * 0.024),

          ///
          Row(
            spacing: c.sizes.spacing10,
            children: [
              Expanded(
                child: CButton(
                  isActive: true,
                  btnText: AppStrings.clearAll,
                  onTap: _handleClearButtonPressed,
                  btnColor: AppColors.lightLavender,
                  btnTextColor: AppColors.subtitle,
                ),
              ),
              Expanded(
                child: CButton(
                  isActive: true,
                  btnText: AppStrings.submit,
                  onTap: _handleSubmit,
                ),
              ),
            ],
          ),
          SizedBox(height: c.sizes.height(context) * 0.016),

          ///
          Center(
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {},
                child: Text(
                  AppStrings.termsAndConditions,
                  style: mediumStyle.copyWith(color: AppColors.primary, fontSize: c.sizes.fontSize14),
                ),
              ),
            ),
          ),
          SizedBox(height: c.sizes.height(context) * 0.01),
        ],
      ),
    );
  }
}
