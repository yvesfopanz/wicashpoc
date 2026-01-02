import 'package:flutter/material.dart';
import 'package:wi_cash/core/constants/constants.dart';
import 'package:wi_cash/core/helpers/src/navigation_helper.dart';
import 'package:wi_cash/core/mixins/src/app_context.dart';

class CAppbarBackBtn extends StatelessWidget with AppContextMixin {
  final String title;

  const CAppbarBackBtn({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: c.paddings.horizontal16,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () {
              NavigationHelper.pop();
            },
            child: AppAssets.backSvg,
          ),
          Text(
            title,
            style: boldStyle.copyWith(color: AppColors.white, fontSize: c.sizes.fontSize18),
          ),
          SizedBox(height: 44, width: 44),
        ],
      ),
    );
  }
}
