import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/send_money/send_money.dart';

class SendMoneyPage extends StatelessWidget with AppContextMixin {
  const SendMoneyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CBackgroundWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CAppbarBackBtn(title: AppStrings.send),
          SizedBox(height: c.sizes.height(context) * 0.03),

          ///
          Container(
            height: 52,
            width: c.sizes.width(context),
            margin: c.paddings.horizontal16,
            padding: c.paddings.horizontal14,
            decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(c.sizes.radius50)),
            child: Row(
              children: [
                AppAssets.searchSvg,
                SizedBox(width: c.sizes.spacing8),
                Expanded(
                  child: TextFormField(
                    style: mediumStyle.copyWith(color: AppColors.primary, fontSize: c.sizes.fontSize14),
                    onTapOutside: (val) {
                      FocusScope.of(context).unfocus();
                    },
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: AppStrings.searchBeneficiary,
                      hintStyle: mediumStyle.copyWith(color: AppColors.subtitle, fontSize: c.sizes.fontSize14),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: c.sizes.height(context) * 0.03),

          ///
          Expanded(
            child: CMainContainer(
              padding: c.paddings.vertical16,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ScanQrWidget(),
                  SizedBox(height: c.sizes.height(context) * 0.024),
                  Padding(
                    padding: c.paddings.horizontal16,
                    child: Text(
                      AppStrings.contacts,
                      style: semiBoldStyle.copyWith(color: AppColors.darkSlateGray, fontSize: c.sizes.fontSize20),
                    ),
                  ),
                  Expanded(
                    child: Consumer(
                      builder: (_, ref, _) {
                        final state = ref.watch(sendMoneyProvider);
                        final notifier = ref.read(sendMoneyProvider.notifier);
                        List<ContactsModel> contacts = [
                          ContactsModel(
                            imageUrl: AppImages.person,
                            name: 'Angel Carder',
                            phone: '+123456789',
                            isWiCashFav: true,
                          ),
                          ContactsModel(
                            imageUrl: AppImages.person,
                            name: 'Kaiya Donin',
                            phone: '+123456789',
                            isWiCashFav: false,
                          ),
                          ContactsModel(
                            imageUrl: AppImages.person,
                            name: 'Giana Lipshutz',
                            phone: '+123456789',
                            isWiCashFav: true,
                          ),
                          ContactsModel(
                            imageUrl: AppImages.person,
                            name: 'Tiana Philips',
                            phone: '+123456789',
                            isWiCashFav: true,
                          ),
                          ContactsModel(
                            imageUrl: AppImages.person,
                            name: 'Leo Botosh',
                            phone: '+123456789',
                            isWiCashFav: false,
                          ),
                        ];
                        return ContactsWidget(
                          contacts: contacts,
                          selectedIndex: state.selectedIndex,
                          onTap: (index) {
                            notifier.selectedItem(index);
                          },
                          onDoubleTap: (contact) {
                            NavigationHelper.push(SendMoneyViaPage(contact: contact));
                          },
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: c.paddings.horizontal16,
                    child: CButton(
                      isActive: true,
                      btnText: AppStrings.addNewBeneficiary,
                      onTap: () {
                        NavigationHelper.push(AddNewBeneficiary());
                      },
                    ),
                  ),
                  SizedBox(height: c.sizes.height(context) * 0.032),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
