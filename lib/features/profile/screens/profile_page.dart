import 'package:flutter/material.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/profile/profile.dart';

class ProfilePage extends StatelessWidget with AppContextMixin {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return CBackgroundWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CAppbarBackBtn(title: AppStrings.profile),
          SizedBox(height: c.sizes.height(context) * 0.03),
          Expanded(
            child: CMainContainer(
              padding: c.paddings.horizontal16,
              child: Column(
                children: [
                  SizedBox(height: c.sizes.spacing20),
                  Stack(
                    children: [
                      Container(
                        height: c.sizes.height(context) * 0.13,
                        width: c.sizes.height(context) * 0.13,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(image: AssetImage(AppImages.person), fit: BoxFit.cover),
                          border: Border.all(color: AppColors.primary, width: 3.0),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          height: 28,
                          width: 28,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.primary,
                            border: Border.all(color: AppColors.white, width: 2.0),
                          ),
                          child: Center(child: AppAssets.cameraSvg),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: c.sizes.spacing20),
                  Text(
                    'Yves Fopa',
                    style: outfitSemiBoldStyle.copyWith(color: AppColors.primary, fontSize: c.sizes.fontSize24),
                  ),

                  ///
                  SizedBox(height: c.sizes.height(context) * 0.05),
                  ProfileBtn(onTap: () {}, icon: AppAssets.fieldUserSvg, text: 'Yves Fopa'),
                  ProfileBtn(onTap: () {}, icon: AppAssets.callSvg, text: '(+33) 612 34 5678'),
                  ProfileBtn(onTap: () {}, icon: AppAssets.passwordSvg, text: '************'),
                  ProfileBtn(
                    onTap: () {
                      NavigationHelper.push(SupportPage());
                    },
                    icon: AppAssets.supportSvg,
                    text: AppStrings.support,
                    isArrowNext: true,
                  ),

                  ///
                  Expanded(child: SizedBox()),
                  Material(
                    color: AppColors.transparent,
                    child: InkWell(
                      onTap: () {},
                      borderRadius: BorderRadius.circular(c.sizes.radius50),
                      child: Container(
                        height: 52,
                        width: c.sizes.width(context),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(c.sizes.radius50),
                          border: Border.all(color: AppColors.darkRed, width: 2.0),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            AppAssets.logoutSvg,
                            SizedBox(width: c.sizes.spacing10),
                            Text(
                              AppStrings.logout,
                              style: semiBoldStyle.copyWith(color: AppColors.darkRed, fontSize: c.sizes.fontSize16),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: c.sizes.height(context) * 0.036),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
