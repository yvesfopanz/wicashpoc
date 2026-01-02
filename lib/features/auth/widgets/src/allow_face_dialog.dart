import 'package:flutter/material.dart';
import 'package:wi_cash/core/constants/constants.dart';
import 'package:wi_cash/core/mixins/src/app_context.dart';

class AllowFaceDialog extends StatelessWidget with AppContextMixin {
  const AllowFaceDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Material(
        color: AppColors.transparent,
        child: Container(
          padding: c.paddings.top4,
          width: 300,
          decoration: BoxDecoration(
            color: AppColors.silver,
            borderRadius: BorderRadius.circular(c.sizes.radius14),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              ///
              Padding(
                padding: c.paddings.h16V13,
                child: Column(
                  children: [
                    AppAssets.dialogFace,
                    SizedBox(height: c.sizes.height(context) * 0.01),
                    Text(
                      AppStrings.faceID,
                      style: boldStyle.copyWith(
                        color: AppColors.black,
                        fontSize: c.sizes.fontSize17,
                      ),
                    ),
                    SizedBox(height: c.sizes.height(context) * 0.01),
                    Text(
                      AppStrings.doYouWantToAllowWiCashForFace,
                      textAlign: TextAlign.center,
                      style: regularStyle.copyWith(
                        color: AppColors.black,
                        fontSize: c.sizes.fontSize13,
                      ),
                    ),
                  ],
                ),
              ),
              Divider(color: AppColors.black.withAlpha(62), height: 0.6, thickness: 0.6),

              ///
              SizedBox(
                height: 44,
                width: c.sizes.width(context),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(c.sizes.radius14),
                        ),
                        child: Material(
                          color: AppColors.transparent,
                          child: InkWell(
                            onTap: () {},
                            child: Center(
                              child: Text(
                                AppStrings.dontAllow,
                                style: regularStyle.copyWith(
                                  color: AppColors.systemBlue,
                                  fontSize: c.sizes.fontSize17,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    VerticalDivider(
                      thickness: 0.6,
                      width: 0.6,
                      color: AppColors.black.withAlpha(62),
                    ),

                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.only(
                          bottomRight: Radius.circular(c.sizes.radius14),
                        ),
                        child: Material(
                          color: AppColors.transparent,
                          child: InkWell(
                            onTap: () {},
                            child: Center(
                              child: Text(
                                AppStrings.allow,
                                style: regularStyle.copyWith(
                                  color: AppColors.systemBlue,
                                  fontSize: c.sizes.fontSize17,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
