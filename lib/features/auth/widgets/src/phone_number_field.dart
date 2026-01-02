import 'package:flutter/material.dart';
import 'package:wi_cash/core/constants/constants.dart';
import 'package:wi_cash/core/mixins/src/app_context.dart';

class PhoneNumberFieldWidget extends StatelessWidget with AppContextMixin {
  final VoidCallback onCountryCodeTap;
  final int selectedCountryCode;
  final TextEditingController controller;
  final void Function(String)? onChanged;

  const PhoneNumberFieldWidget({
    super.key,
    required this.onCountryCodeTap,
    required this.selectedCountryCode,
    required this.controller,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.phoneNumber,
          style: regularStyle.copyWith(fontSize: c.sizes.fontSize14, color: AppColors.black),
        ),

        ///
        SizedBox(height: c.sizes.height(context) * 0.01),
        Container(
          width: c.sizes.width(context),
          padding: c.paddings.h20V12,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(c.sizes.radius40),
            border: Border.all(color: AppColors.lavenderBlue),
          ),
          child: Row(
            children: [
              ///
              SizedBox(
                height: 26,
                width: 90,
                child: Padding(
                  padding: c.paddings.vertical2,
                  child: Material(
                    color: AppColors.transparent,
                    child: InkWell(
                      onTap: onCountryCodeTap,
                      child: Row(
                        spacing: 6.0,
                        children: [
                          AppAssets.france,
                          Text(
                            '(+$selectedCountryCode)',
                            style: regularStyle.copyWith(color: AppColors.subtitle, fontSize: c.sizes.fontSize14),
                          ),
                          AppAssets.arrowDownSvg,
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 8.0),
              SizedBox(height: 26, child: VerticalDivider(width: 1.0, thickness: 1.0, color: AppColors.lightGray)),
              SizedBox(width: 12.0),
              Expanded(
                child: TextFormField(
                  controller: controller,
                  keyboardType: TextInputType.number,
                  onChanged: onChanged,
                  validator: (val) => null,
                  style: regularStyle.copyWith(color: AppColors.black, fontSize: c.sizes.fontSize14),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    constraints: BoxConstraints(maxHeight: 26, minHeight: 26),
                    hintText: '0000000000',
                    hintStyle: regularStyle.copyWith(color: AppColors.subtitle, fontSize: c.sizes.fontSize14),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
