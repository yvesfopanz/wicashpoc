import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/profile/profile.dart';

class SupportPage extends StatelessWidget with AppContextMixin {
  const SupportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CBackgroundWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CAppbarBackBtn(title: AppStrings.support),
          SizedBox(height: c.sizes.height(context) * 0.03),

          ///
          Expanded(
            child: CMainContainer(
              child: Padding(
                padding: c.paddings.horizontal16,
                child: Column(
                  children: [
                    ///
                    SizedBox(height: c.sizes.spacing20),
                    Container(
                      height: c.sizes.height(context) * 0.13,
                      width: c.sizes.height(context) * 0.13,
                      decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.almostWhite),
                      child: Center(child: SvgPicture.asset(AppIcons.support, height: c.sizes.iconSize72)),
                    ),
                    SizedBox(height: c.sizes.spacing20),
                    Text(
                      AppStrings.helpGreeting,
                      textAlign: TextAlign.center,
                      style: outfitSemiBoldStyle.copyWith(color: AppColors.primary, fontSize: c.sizes.fontSize20),
                    ),

                    ///
                    SizedBox(height: c.sizes.height(context) * 0.05),
                    ProfileBtn(
                      onTap: () {},
                      icon: AppAssets.supportSvg,
                      text: AppStrings.contactLiveChat,
                      isArrowNext: true,
                    ),
                    ProfileBtn(
                      onTap: () {},
                      icon: AppAssets.whatsappSvg,
                      text: AppStrings.sendWhatsAppMessage,
                      isArrowNext: true,
                    ),
                    ProfileBtn(onTap: () {}, icon: AppAssets.faqsSvg, text: AppStrings.faqs, isArrowNext: true),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
