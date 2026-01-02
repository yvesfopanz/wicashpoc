import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/get_started/get_started.dart';

class IdSelectionPage extends StatelessWidget with AppContextMixin {
  const IdSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<IDSelectModel> items = [
      IDSelectModel(
        iconUrl: AppIcons.idCard,
        title: AppStrings.nationalIDCard,
        description: AppStrings.selectAndScanNationalIDCard,
      ),
      IDSelectModel(
        iconUrl: AppIcons.idCard,
        title: AppStrings.nationalIDCard,
        description: AppStrings.selectAndScanNationalIDCard,
      ),
      IDSelectModel(
        iconUrl: AppIcons.idCard,
        title: AppStrings.nationalIDCard,
        description: AppStrings.selectAndScanNationalIDCard,
      ),
      IDSelectModel(
        iconUrl: AppIcons.idCard,
        title: AppStrings.nationalIDCard,
        description: AppStrings.selectAndScanNationalIDCard,
      ),
    ];

    return Consumer(
      builder: (_, ref, _) {
        final state = ref.watch(getStartedProvider);
        final notifier = ref.read(getStartedProvider.notifier);

        return CAuthBaseView(
          onBackTap: () {
            NavigationHelper.pop();
          },
          title: AppStrings.scanYourId,
          subtitle: AppStrings.pleaseSelectOptionForScanID,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: items.length,
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  itemBuilder: (context, index) {
                    final item = items[index];

                    final bool isSelected = state.selectedItemIndex == index;

                    return Padding(
                      padding: c.paddings.bottom10,
                      child: GestureDetector(
                        onTap: () {
                          notifier.itemSelect(index, items.length);
                        },
                        child: Container(
                          width: c.sizes.width(context),
                          padding: c.paddings.h16V13,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(c.sizes.radius20),
                            border: Border.all(
                              color: isSelected ? AppColors.primary : AppColors.lavenderBlue,
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                height: 40,
                                width: 40,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: isSelected ? AppColors.primary : AppColors.primary.withAlpha(25),
                                ),
                                child: Center(
                                  child: SvgPicture.asset(
                                    item.iconUrl,
                                    colorFilter: ColorFilter.mode(
                                      isSelected ? AppColors.white : AppColors.primary,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8.0),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.title,
                                      style: semiBoldStyle.copyWith(color: AppColors.primary, fontSize: c.sizes.fontSize14),
                                    ),
                                    const SizedBox(height: 2.0),
                                    Text(
                                      item.description,
                                      style: regularStyle.copyWith(fontSize: c.sizes.fontSize12, color: AppColors.subtitle),
                                    ),
                                  ],
                                ),
                              ),

                              isSelected
                                  ? AppAssets.selectedSvg
                                  : Container(
                                      height: 20,
                                      width: 20,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: AppColors.white,
                                        border: Border.all(color: AppColors.lightSteelBlue, width: 2.0),
                                      ),
                                    ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              /// Continue Button
              Padding(
                padding: c.paddings.horizontal16,
                child: CButton(
                  isActive: state.selectedItemIndex != -1,
                  btnText: AppStrings.continueToScan,
                  onTap: () {
                    if (state.selectedItemIndex != -1) {
                      NavigationHelper.push(const CameraScanPage());
                    }
                  },
                ),
              ),
              SizedBox(height: c.sizes.height(context) * 0.02),
            ],
          ),
        );
      },
    );
  }
}
