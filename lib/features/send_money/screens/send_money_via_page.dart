import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/send_money/models/models.dart';
import 'package:wi_cash/features/send_money/providers/providers.dart';
import 'package:wi_cash/features/send_money/widgets/widgets.dart';

class SendMoneyViaPage extends StatelessWidget with AppContextMixin {
  final ContactsModel contact;

  const SendMoneyViaPage({super.key, required this.contact});

  @override
  Widget build(BuildContext context) {
    return CBackgroundWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CAppbarBackBtn(title: AppStrings.send),
          SizedBox(height: c.sizes.height(context) * 0.03),

          ///
          Expanded(
            child: CMainContainer(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ///
                  SizedBox(height: c.sizes.spacing20),
                  Padding(
                    padding: c.paddings.horizontal16,
                    child: SizedBox(
                      height: c.sizes.height(context) * 0.13,
                      width: c.sizes.width(context),
                      child: Stack(
                        children: [
                          Container(
                            height: c.sizes.height(context) * 0.13,
                            width: c.sizes.width(context),
                            padding: c.paddings.h16V20,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(c.sizes.radius24),
                            ),
                          ),
                          Positioned(
                            right: -220,
                            top: -100,
                            child: Container(
                              height: 300,
                              width: 300,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: AppColors.darkPurple, width: 2.0),
                              ),
                            ),
                          ),
                          Positioned(
                            right: -180,
                            top: -130,
                            child: Container(
                              height: 300,
                              width: 300,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: AppColors.darkPurple, width: 2.0),
                              ),
                            ),
                          ),
                          Padding(
                            padding: c.paddings.horizontal16,
                            child: Row(
                              children: [
                                Container(
                                  height: 54,
                                  width: 54,
                                  decoration: BoxDecoration(
                                    color: AppColors.white.withAlpha(50),
                                    borderRadius: BorderRadius.circular(c.sizes.radius16),
                                    image: DecorationImage(image: AssetImage(contact.imageUrl), fit: BoxFit.cover),
                                  ),
                                ),
                                SizedBox(width: c.sizes.spacing12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        AppStrings.scanQRCode,
                                        style: semiBoldStyle.copyWith(color: AppColors.white, fontSize: c.sizes.fontSize20),
                                      ),
                                      SizedBox(height: 4),
                                      Text(
                                        contact.phone,
                                        style: mediumStyle.copyWith(color: AppColors.white, fontSize: c.sizes.fontSize12),
                                      ),
                                      SizedBox(height: 4),
                                      Row(
                                        children: [
                                          SvgPicture.asset(AppIcons.france, height: c.sizes.iconSize14),
                                          SizedBox(width: c.sizes.spacing6),
                                          Text(
                                            'France',
                                            style: mediumStyle.copyWith(
                                              color: AppColors.white,
                                              fontSize: c.sizes.fontSize12,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: c.sizes.spacing20),

                  /// tabs
                  Consumer(
                    builder: (_, ref, _) {
                      final state = ref.watch(sendMoneyProvider);
                      final notifier = ref.read(sendMoneyProvider.notifier);
                      final List<TabItem> sendMoneyTabs = [
                        TabItem(title: AppStrings.yooMee, value: 'YooMee'),
                        TabItem(title: AppStrings.gimacpay, value: 'Gimacpay'),
                        TabItem(title: AppStrings.visaMaster, value: 'Visa/Master'),
                      ];
                      return CustomTabBar(
                        borderColor: AppColors.lavenderBlue,
                        tabs: sendMoneyTabs,
                        selectedIndex: state.currentTabIndex,
                        onTabChanged: (index, value) {
                          notifier.onTabSelected(index);
                        },
                      );
                    },
                  ),

                  ///
                  Consumer(
                    builder: (_, ref, _) {
                      final state = ref.watch(sendMoneyProvider);
                      return _buildTabContent(state.currentTabIndex);
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabContent(int tabIndex) {
    switch (tabIndex) {
      case 0:
        return YoomeeView();
      case 1:
        return GimacpayView();
      case 2:
        return VisaMasterView();
      default:
        return YoomeeView();
    }
  }
}
